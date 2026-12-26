// Link-time shims for Windows 8+ imports that cannot be redirected by a
// preprocessor macro:
//   * C++/WinRT declares RoGetActivationFactory / RoOriginateLanguageException
//     through WINRT_IMPL_LINK, which uses /alternatename to bind the internal
//     WINRT_IMPL_* symbols to the real Win8+ API names.
//   * The compiler may reference GetSystemTimePreciseAsFileTime (via C++/WinRT
//     clock) and GetUserDefaultGeoName through their __imp_ slots.
// This translation unit is compiled with LUME_WIN7_COMPAT_H defined so the
// force-included compatibility header (and windows.h's dllimport declarations)
// is skipped; the plain functions and __imp_ pointer symbols below call the
// runtime-dispatch wrappers in lume_win7_compat.cpp. /include directives make
// the linker pick these definitions instead of the Windows 8+ import stubs.
#pragma comment(linker, "/include:RoGetActivationFactory")
#pragma comment(linker, "/include:RoOriginateLanguageException")
#pragma comment(linker, "/include:GetSystemTimePreciseAsFileTime")
#pragma comment(linker, "/include:__imp_GetSystemTimePreciseAsFileTime")

#ifdef _WIN64
extern "C" {

typedef long HRESULT;
typedef unsigned short WCHAR_T;

void __stdcall LumeCompatGetSystemTimePreciseAsFileTime(void* fileTime);
HRESULT __stdcall LumeCompatRoGetActivationFactory(void* classId, const void* iid, void** factory);
HRESULT __stdcall LumeCompatRoOriginateLanguageException(HRESULT error, void* message, void* exception);

HRESULT __stdcall RoGetActivationFactory(void* classId, const void* iid, void** factory) {
    return LumeCompatRoGetActivationFactory(classId, iid, factory);
}

HRESULT __stdcall RoOriginateLanguageException(HRESULT error, void* message, void* exception) {
    return LumeCompatRoOriginateLanguageException(error, message, exception);
}

void __stdcall GetSystemTimePreciseAsFileTime(void* fileTime) {
    LumeCompatGetSystemTimePreciseAsFileTime(fileTime);
}

void* __imp_RoGetActivationFactory = reinterpret_cast<void*>(&RoGetActivationFactory);
void* __imp_RoOriginateLanguageException = reinterpret_cast<void*>(&RoOriginateLanguageException);
void* __imp_GetSystemTimePreciseAsFileTime = reinterpret_cast<void*>(&GetSystemTimePreciseAsFileTime);

}  // extern "C"
#endif  // _WIN64