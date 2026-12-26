// Lume Windows 7 compatibility shim.
//
// Windows 7 (NT 6.1) lacks a number of per-monitor DPI, packaging, WinRT and
// composition entry points that Lume 1.1.6 links against directly. Under the
// LUME_TARGET_WIN7 target this header force-includes replacements that resolve
// the real API at runtime (so Windows 10/11 still gets the native behaviour)
// and fall back to a Windows 7 compatible implementation when the export is
// missing.
#pragma once
#ifndef LUME_WIN7_COMPAT_H
#define LUME_WIN7_COMPAT_H

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <objbase.h>
#include <unknwn.h>

#ifdef LUME_TARGET_WIN7

// Headers that declare the wrapped APIs must be pulled in *before* the macros
// below so their own declarations are not renamed.
#include <shellscalingapi.h>
#include <shellapi.h>
#include <mfapi.h>
#include <mftransform.h>
#include <appmodel.h>
#include <shlwapi.h>
#include <roapi.h>
#include <winstring.h>

// DirectComposition, DXGI 1.2, DesktopWallpaper, bcrypt ECC and Win10 interop
// declarations are gated on a newer NTDDI in the SDK headers. Pull the
// declarations in under a temporary NTDDI raise so the types compile for the
// Windows 7 target; every call is dispatched at runtime through the shims below.
#ifdef NTDDI_VERSION
#pragma push_macro("NTDDI_VERSION")
#undef NTDDI_VERSION
#define NTDDI_VERSION NTDDI_WIN10
#include <shobjidl.h>
#include <bcrypt.h>
#include <dxgi1_2.h>
#include <d3d11_1.h>
#include <dcomp.h>
#include <windowsstoragecom.h>
#include <systemmediatransportcontrolsinterop.h>
#pragma pop_macro("NTDDI_VERSION")
#endif

// rpcndr.h still defines the legacy 16-bit 'small' type macro below Windows 8.
#ifdef small
#undef small
#endif

#ifndef WS_EX_NOREDIRECTIONBITMAP
#define WS_EX_NOREDIRECTIONBITMAP 0x00200000L
#endif
#ifndef APPMODEL_ERROR_NO_PACKAGE
#define APPMODEL_ERROR_NO_PACKAGE 15700L
#endif
#ifndef EVENT_OBJECT_CLOAKED
#define EVENT_OBJECT_CLOAKED 0x8017
#endif
#ifndef EVENT_OBJECT_UNCLOAKED
#define EVENT_OBJECT_UNCLOAKED 0x8018
#endif
#ifndef QUNS_APP
#define QUNS_APP (7)
#endif
#ifndef PROC_THREAD_ATTRIBUTE_JOB_LIST
#define PROC_THREAD_ATTRIBUTE_JOB_LIST ProcThreadAttributeValue(13, FALSE, TRUE, FALSE)
#endif
#ifndef BCRYPT_SHA256_ALG_HANDLE
#define BCRYPT_SHA256_ALG_HANDLE ((BCRYPT_ALG_HANDLE)0x00000041)
#endif
#ifndef BSOS_DEFAULT
#define BSOS_DEFAULT 0
#endif

#ifndef DPI_AWARENESS_CONTEXT_UNAWARE
#define DPI_AWARENESS_CONTEXT_UNAWARE ((DPI_AWARENESS_CONTEXT)-1)
#define DPI_AWARENESS_CONTEXT_SYSTEM_AWARE ((DPI_AWARENESS_CONTEXT)-2)
#define DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE ((DPI_AWARENESS_CONTEXT)-3)
#define DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2 ((DPI_AWARENESS_CONTEXT)-4)
#define DPI_AWARENESS_CONTEXT_UNAWARE_GDISCALED ((DPI_AWARENESS_CONTEXT)-5)
#endif

// MF_MT_VIDEO_ROTATION was introduced with Windows 8; Windows 7 Media
// Foundation never reports it, so reading it simply returns the default.
inline const GUID LumeCompatMF_MT_VIDEO_ROTATION = {
    0xC380465D, 0x2271, 0x428C, {0x9B, 0x83, 0xEC, 0xEA, 0x3B, 0x4A, 0x85, 0xC1}};
#ifndef MF_MT_VIDEO_ROTATION
#define MF_MT_VIDEO_ROTATION LumeCompatMF_MT_VIDEO_ROTATION
#endif

#ifdef __cplusplus
extern "C" {
#endif
UINT WINAPI LumeCompatGetDpiForWindow(HWND hwnd);
UINT WINAPI LumeCompatGetDpiForSystem(VOID);
HRESULT WINAPI LumeCompatGetDpiForMonitor(HMONITOR monitor, int dpiType, UINT* dpiX, UINT* dpiY);
int WINAPI LumeCompatGetSystemMetricsForDpi(int nIndex, UINT dpi);
BOOL WINAPI LumeCompatSetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT value);
DPI_AWARENESS_CONTEXT WINAPI LumeCompatSetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT value);
LONG WINAPI LumeCompatGetCurrentPackageFullName(UINT32* packageFullNameLength, PWSTR packageFullName);
HRESULT WINAPI LumeCompatDCompositionCreateDevice(IUnknown* dxgiDevice, REFIID iid, void** dcompositionDevice);
NTSTATUS WINAPI LumeCompatBCryptHash(BCRYPT_ALG_HANDLE hAlgorithm, PUCHAR pbSecret, ULONG cbSecret,
                                     PUCHAR pbInput, ULONG cbInput, PUCHAR pbOutput, ULONG cbOutput);
HRESULT WINAPI LumeCompatCreateRandomAccessStreamOverStream(IStream* stream, int options, REFIID iid, void** object);
HRESULT WINAPI LumeCompatRoInitialize(RO_INIT_TYPE initType);
void WINAPI LumeCompatRoUninitialize(void);
HRESULT WINAPI LumeCompatRoGetActivationFactory(HSTRING activatableClassId, REFIID iid, void** factory);
HRESULT WINAPI LumeCompatRoOriginateLanguageException(HRESULT error, HSTRING message, void* exception);
void WINAPI LumeCompatGetSystemTimePreciseAsFileTime(LPFILETIME fileTime);
int WINAPI LumeCompatGetUserDefaultGeoName(LPWSTR geoName, int geoNameCount);
HRESULT WINAPI LumeCompatRoActivateInstance(HSTRING activatableClassId, IInspectable** instance);
HRESULT WINAPI LumeCompatWindowsCreateString(PCNZWCH sourceString, UINT32 length, HSTRING* string);
HRESULT WINAPI LumeCompatWindowsCreateStringReference(PCWSTR sourceString, UINT32 length,
                                                      HSTRING_HEADER* hstringHeader, HSTRING* string);
HRESULT WINAPI LumeCompatWindowsDeleteString(HSTRING string);
PCWSTR WINAPI LumeCompatWindowsGetStringRawBuffer(HSTRING string, UINT32* length);
HRESULT WINAPI LumeCompatWindowsDeleteStringBuffer(HSTRING_BUFFER bufferHandle);
HRESULT WINAPI LumeCompatWindowsPreallocateStringBuffer(UINT32 length, WCHAR** charBuffer,
                                                        HSTRING_BUFFER* bufferHandle);
HRESULT WINAPI LumeCompatWindowsPromoteStringBuffer(HSTRING_BUFFER bufferHandle, HSTRING* string);
#ifdef __cplusplus
}
#endif

#undef GetDpiForWindow
#undef GetDpiForSystem
#undef GetDpiForMonitor
#undef GetSystemMetricsForDpi
#undef SetProcessDpiAwarenessContext
#undef SetThreadDpiAwarenessContext
#undef GetCurrentPackageFullName
#undef DCompositionCreateDevice
#undef BCryptHash
#undef CreateRandomAccessStreamOverStream
#undef RoInitialize
#undef RoUninitialize
#undef RoGetActivationFactory
#undef RoActivateInstance
#undef WindowsCreateString
#undef WindowsCreateStringReference
#undef WindowsDeleteString
#undef WindowsGetStringRawBuffer
#undef WindowsDeleteStringBuffer
#undef WindowsPreallocateStringBuffer
#undef WindowsPromoteStringBuffer

#define GetDpiForWindow LumeCompatGetDpiForWindow
#define GetDpiForSystem LumeCompatGetDpiForSystem
#define GetDpiForMonitor LumeCompatGetDpiForMonitor
#define GetSystemMetricsForDpi LumeCompatGetSystemMetricsForDpi
#define SetProcessDpiAwarenessContext LumeCompatSetProcessDpiAwarenessContext
#define SetThreadDpiAwarenessContext LumeCompatSetThreadDpiAwarenessContext
#define GetCurrentPackageFullName LumeCompatGetCurrentPackageFullName
#define DCompositionCreateDevice LumeCompatDCompositionCreateDevice
#define BCryptHash LumeCompatBCryptHash
#define CreateRandomAccessStreamOverStream LumeCompatCreateRandomAccessStreamOverStream
#define RoInitialize LumeCompatRoInitialize
#define RoUninitialize LumeCompatRoUninitialize
#define RoGetActivationFactory LumeCompatRoGetActivationFactory
#define RoActivateInstance LumeCompatRoActivateInstance
#define WindowsCreateString LumeCompatWindowsCreateString
#define WindowsCreateStringReference LumeCompatWindowsCreateStringReference
#define WindowsDeleteString LumeCompatWindowsDeleteString
#define WindowsGetStringRawBuffer LumeCompatWindowsGetStringRawBuffer
#define WindowsDeleteStringBuffer LumeCompatWindowsDeleteStringBuffer
#define WindowsPreallocateStringBuffer LumeCompatWindowsPreallocateStringBuffer
#define WindowsPromoteStringBuffer LumeCompatWindowsPromoteStringBuffer

#endif  // LUME_TARGET_WIN7
#endif  // LUME_WIN7_COMPAT_H