// Windows 7 fallback for LumeGlass.dll.
//
// The real material engine depends on WinRT Windows.Graphics.Capture,
// DirectComposition and DXGI composition swap chains, none of which exist on
// Windows 7. This stub keeps the versioned C ABI and reports that the glass
// cannot be attached, which makes WidgetMaterialRuntime fall back to the
// supported transparent / solid rendering path.
#include "material_api.h"

extern "C" {

__declspec(dllexport) LumeMaterialHandle __cdecl LumeMaterialAttach(const LumeMaterialParameters*) {
    return 0;
}

__declspec(dllexport) int __cdecl LumeMaterialUpdate(LumeMaterialHandle, const LumeMaterialParameters*) {
    return 0;
}

__declspec(dllexport) void __cdecl LumeMaterialDetach(LumeMaterialHandle) {}

__declspec(dllexport) int __cdecl LumeMaterialInspect(LumeMaterialHandle, LumeMaterialStatus* status) {
    if (status && status->size >= sizeof(LumeMaterialStatus)) {
        *status = {};
        status->size = sizeof(LumeMaterialStatus);
    }
    return 0;
}

__declspec(dllexport) int __cdecl LumeMaterialSetStudioSettings(uint32_t, const LumeStudioSettings*) {
    return 0;
}

}  // extern "C"