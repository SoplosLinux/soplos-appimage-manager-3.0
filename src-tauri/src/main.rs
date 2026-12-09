// Prevents additional console window on Windows in release, DO NOT REMOVE!!
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() {
    // WebKitGTK's DMA-BUF renderer can leave the window blank on virtual GPUs, and
    // turning it off makes WebKitGTK 2.54 draw only the parts that change, so the
    // window shows in pieces. The renderer stays on and uses shared memory instead
    // of the GPU. Must be set before the webview initializes, so it happens here.
    if soplos_appimage_manager_lib::is_running_in_vm()
        && std::env::var_os("WEBKIT_DISABLE_DMABUF_RENDERER").is_none()
        && std::env::var_os("WEBKIT_DMABUF_RENDERER_FORCE_SHM").is_none()
    {
        std::env::set_var("WEBKIT_DMABUF_RENDERER_FORCE_SHM", "1");
    }

    soplos_appimage_manager_lib::run()
}
