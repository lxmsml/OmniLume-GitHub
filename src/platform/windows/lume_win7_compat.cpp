// Runtime-dispatch implementations for the Windows 7 compatibility shim.
// Every replacement first tries the real Windows 8/10/11 export; only when the
// export is missing (i.e. running on Windows 7) does it use the fallback.
#include "lume_win7_compat.h"

#ifdef LUME_TARGET_WIN7

#include <shellapi.h>
#include <string.h>

namespace {

template <typename Fn>
Fn ResolveExport(HMODULE module, const char* name) {
    if (!module) return nullptr;
    return reinterpret_cast<Fn>(reinterpret_cast<void*>(GetProcAddress(module, name)));
}

HMODULE User32Module() {
    static HMODULE module = GetModuleHandleW(L"user32.dll");
    return module;
}

HMODULE ShcoreModule() {
    static HMODULE module = nullptr;
    static bool tried = false;
    if (!tried) {
        tried = true;
        module = LoadLibraryW(L"shcore.dll");
    }
    return module;
}

HMODULE DcompModule() {
    static HMODULE module = nullptr;
    static bool tried = false;
    if (!tried) {
        tried = true;
        module = LoadLibraryW(L"dcomp.dll");
    }
    return module;
}

UINT SystemDpiFallback() {
    static UINT cached = 0;
    if (cached != 0) return cached;
    UINT dpi = 96;
    HDC dc = GetDC(nullptr);
    if (dc) {
        int value = GetDeviceCaps(dc, LOGPIXELSX);
        if (value > 0) dpi = static_cast<UINT>(value);
        ReleaseDC(nullptr, dc);
    }
    cached = dpi;
    return cached;
}

}  // namespace

extern "C" {

UINT WINAPI LumeCompatGetDpiForWindow(HWND hwnd) {
    using Fn = UINT(WINAPI*)(HWND);
    static Fn fn = ResolveExport<Fn>(User32Module(), "GetDpiForWindow");
    if (fn) return fn(hwnd);
    (void)hwnd;
    return SystemDpiFallback();
}

UINT WINAPI LumeCompatGetDpiForSystem(VOID) {
    using Fn = UINT(WINAPI*)(VOID);
    static Fn fn = ResolveExport<Fn>(User32Module(), "GetDpiForSystem");
    if (fn) return fn();
    return SystemDpiFallback();
}

HRESULT WINAPI LumeCompatGetDpiForMonitor(HMONITOR monitor, int dpiType, UINT* dpiX, UINT* dpiY) {
    using Fn = HRESULT(WINAPI*)(HMONITOR, int, UINT*, UINT*);
    static Fn fn = ResolveExport<Fn>(ShcoreModule(), "GetDpiForMonitor");
    if (fn) return fn(monitor, dpiType, dpiX, dpiY);
    (void)monitor;
    (void)dpiType;
    if (!dpiX || !dpiY) return E_INVALIDARG;
    *dpiX = SystemDpiFallback();
    *dpiY = SystemDpiFallback();
    return S_OK;
}

int WINAPI LumeCompatGetSystemMetricsForDpi(int nIndex, UINT dpi) {
    using Fn = int(WINAPI*)(int, UINT);
    static Fn fn = ResolveExport<Fn>(User32Module(), "GetSystemMetricsForDpi");
    if (fn) return fn(nIndex, dpi);
    if (dpi == 0) dpi = 96;
    return MulDiv(GetSystemMetrics(nIndex), static_cast<int>(dpi), 96);
}

BOOL WINAPI LumeCompatSetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT value) {
    using Fn = BOOL(WINAPI*)(DPI_AWARENESS_CONTEXT);
    static Fn fn = ResolveExport<Fn>(User32Module(), "SetProcessDpiAwarenessContext");
    if (fn) return fn(value);
    // Windows 7 only supports system DPI awareness.
    return SetProcessDPIAware();
}

DPI_AWARENESS_CONTEXT WINAPI LumeCompatSetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT value) {
    using Fn = DPI_AWARENESS_CONTEXT(WINAPI*)(DPI_AWARENESS_CONTEXT);
    static Fn fn = ResolveExport<Fn>(User32Module(), "SetThreadDpiAwarenessContext");
    if (fn) return fn(value);
    (void)value;
    return nullptr;
}

LONG WINAPI LumeCompatGetCurrentPackageFullName(UINT32* packageFullNameLength, PWSTR packageFullName) {
    using Fn = LONG(WINAPI*)(UINT32*, PWSTR);
    static Fn fn = ResolveExport<Fn>(GetModuleHandleW(L"kernel32.dll"), "GetCurrentPackageFullName");
    if (fn) return fn(packageFullNameLength, packageFullName);
    if (packageFullNameLength) *packageFullNameLength = 0;
    return APPMODEL_ERROR_NO_PACKAGE;
}

HRESULT WINAPI LumeCompatDCompositionCreateDevice(IUnknown* dxgiDevice, REFIID iid, void** dcompositionDevice) {
    using Fn = HRESULT(WINAPI*)(IUnknown*, REFIID, void**);
    static Fn fn = ResolveExport<Fn>(DcompModule(), "DCompositionCreateDevice");
    if (fn) return fn(dxgiDevice, iid, dcompositionDevice);
    if (dcompositionDevice) *dcompositionDevice = nullptr;
    (void)dxgiDevice;
    (void)iid;
    return E_NOTIMPL;
}


NTSTATUS WINAPI LumeCompatBCryptHash(BCRYPT_ALG_HANDLE hAlgorithm, PUCHAR pbSecret, ULONG cbSecret,
                                     PUCHAR pbInput, ULONG cbInput, PUCHAR pbOutput, ULONG cbOutput) {
    using Fn = NTSTATUS(WINAPI*)(BCRYPT_ALG_HANDLE, PUCHAR, ULONG, PUCHAR, ULONG, PUCHAR, ULONG);
    static Fn fn = ResolveExport<Fn>(GetModuleHandleW(L"bcrypt.dll"), "BCryptHash");
    if (fn) return fn(hAlgorithm, pbSecret, cbSecret, pbInput, cbInput, pbOutput, cbOutput);
    // Windows 7: compose the same one-shot hash manually.
    BCRYPT_HASH_HANDLE hash = nullptr;
    NTSTATUS status = BCryptCreateHash(hAlgorithm, &hash, nullptr, 0, pbSecret, cbSecret, 0);
    if (status < 0) return status;
    status = BCryptHashData(hash, pbInput, cbInput, 0);
    if (status >= 0) status = BCryptFinishHash(hash, pbOutput, cbOutput, 0);
    BCryptDestroyHash(hash);
    return status;
}

HRESULT WINAPI LumeCompatCreateRandomAccessStreamOverStream(IStream* stream, int options, REFIID iid, void** object) {
    using Fn = HRESULT(WINAPI*)(IStream*, int, REFIID, void**);
    static HMODULE module = LoadLibraryW(L"shlwapi.dll");
    static Fn fn = ResolveExport<Fn>(module, "CreateRandomAccessStreamOverStream");
    if (fn) return fn(stream, options, iid, object);
    (void)stream;
    (void)options;
    (void)iid;
    if (object) *object = nullptr;
    return E_NOTIMPL;
}

// The Windows Runtime (WinRT) does not exist on Windows 7. These entry points
// are resolved from combase.dll at runtime and report "not implemented" there
// so callers fall back to their non-WinRT paths instead of failing to load.
namespace {
HMODULE CombaseModule() {
    static HMODULE module = nullptr;
    static bool tried = false;
    if (!tried) {
        tried = true;
        module = LoadLibraryW(L"combase.dll");
    }
    return module;
}
}  // namespace

HRESULT WINAPI LumeCompatRoInitialize(RO_INIT_TYPE initType) {
    using Fn = HRESULT(WINAPI*)(RO_INIT_TYPE);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "RoInitialize");
    if (fn) return fn(initType);
    (void)initType;
    return E_NOTIMPL;
}

void WINAPI LumeCompatRoUninitialize(void) {
    using Fn = void(WINAPI*)(void);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "RoUninitialize");
    if (fn) fn();
}

HRESULT WINAPI LumeCompatRoGetActivationFactory(HSTRING activatableClassId, REFIID iid, void** factory) {
    using Fn = HRESULT(WINAPI*)(HSTRING, REFIID, void**);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "RoGetActivationFactory");
    if (fn) return fn(activatableClassId, iid, factory);
    (void)activatableClassId;
    (void)iid;
    if (factory) *factory = nullptr;
    return E_NOTIMPL;
}

HRESULT WINAPI LumeCompatRoActivateInstance(HSTRING activatableClassId, IInspectable** instance) {
    using Fn = HRESULT(WINAPI*)(HSTRING, IInspectable**);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "RoActivateInstance");
    if (fn) return fn(activatableClassId, instance);
    (void)activatableClassId;
    if (instance) *instance = nullptr;
    return E_NOTIMPL;
}

HRESULT WINAPI LumeCompatWindowsCreateString(PCNZWCH sourceString, UINT32 length, HSTRING* string) {
    using Fn = HRESULT(WINAPI*)(PCNZWCH, UINT32, HSTRING*);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "WindowsCreateString");
    if (fn) return fn(sourceString, length, string);
    (void)sourceString;
    (void)length;
    if (string) *string = nullptr;
    return E_NOTIMPL;
}

HRESULT WINAPI LumeCompatWindowsCreateStringReference(PCWSTR sourceString, UINT32 length,
                                                      HSTRING_HEADER* hstringHeader, HSTRING* string) {
    using Fn = HRESULT(WINAPI*)(PCWSTR, UINT32, HSTRING_HEADER*, HSTRING*);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "WindowsCreateStringReference");
    if (fn) return fn(sourceString, length, hstringHeader, string);
    (void)sourceString;
    (void)length;
    (void)hstringHeader;
    if (string) *string = nullptr;
    return E_NOTIMPL;
}

HRESULT WINAPI LumeCompatWindowsDeleteString(HSTRING string) {
    using Fn = HRESULT(WINAPI*)(HSTRING);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "WindowsDeleteString");
    if (fn) return fn(string);
    (void)string;
    return S_OK;
}

PCWSTR WINAPI LumeCompatWindowsGetStringRawBuffer(HSTRING string, UINT32* length) {
    using Fn = PCWSTR(WINAPI*)(HSTRING, UINT32*);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "WindowsGetStringRawBuffer");
    if (fn) return fn(string, length);
    (void)string;
    if (length) *length = 0;
    return nullptr;
}

HRESULT WINAPI LumeCompatWindowsDeleteStringBuffer(HSTRING_BUFFER bufferHandle) {
    using Fn = HRESULT(WINAPI*)(HSTRING_BUFFER);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "WindowsDeleteStringBuffer");
    if (fn) return fn(bufferHandle);
    (void)bufferHandle;
    return E_NOTIMPL;
}

HRESULT WINAPI LumeCompatWindowsPreallocateStringBuffer(UINT32 length, WCHAR** charBuffer,
                                                        HSTRING_BUFFER* bufferHandle) {
    using Fn = HRESULT(WINAPI*)(UINT32, WCHAR**, HSTRING_BUFFER*);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "WindowsPreallocateStringBuffer");
    if (fn) return fn(length, charBuffer, bufferHandle);
    (void)length;
    if (charBuffer) *charBuffer = nullptr;
    if (bufferHandle) *bufferHandle = nullptr;
    return E_NOTIMPL;
}

HRESULT WINAPI LumeCompatWindowsPromoteStringBuffer(HSTRING_BUFFER bufferHandle, HSTRING* string) {
    using Fn = HRESULT(WINAPI*)(HSTRING_BUFFER, HSTRING*);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "WindowsPromoteStringBuffer");
    if (fn) return fn(bufferHandle, string);
    (void)bufferHandle;
    if (string) *string = nullptr;
    return E_NOTIMPL;
}

HRESULT WINAPI LumeCompatRoOriginateLanguageException(HRESULT error, HSTRING message, void* exception) {
    using Fn = HRESULT(WINAPI*)(HRESULT, HSTRING, void*);
    static Fn fn = ResolveExport<Fn>(CombaseModule(), "RoOriginateLanguageException");
    if (fn) return fn(error, message, exception);
    (void)message;
    (void)exception;
    return error;
}

void WINAPI LumeCompatGetSystemTimePreciseAsFileTime(LPFILETIME fileTime) {
    using Fn = void(WINAPI*)(LPFILETIME);
    static Fn fn = ResolveExport<Fn>(GetModuleHandleW(L"kernel32.dll"), "GetSystemTimePreciseAsFileTime");
    if (fn) { fn(fileTime); return; }
    GetSystemTimeAsFileTime(fileTime);
}

int WINAPI LumeCompatGetUserDefaultGeoName(LPWSTR geoName, int geoNameCount) {
    using Fn = int(WINAPI*)(LPWSTR, int);
    static Fn fn = ResolveExport<Fn>(GetModuleHandleW(L"kernel32.dll"), "GetUserDefaultGeoName");
    if (fn) return fn(geoName, geoNameCount);
    if (geoName && geoNameCount > 0) geoName[0] = 0;
    return 0;
}

}  // extern "C"

#endif  // LUME_TARGET_WIN7