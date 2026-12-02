package renderer

import sdl "vendor:sdl3"
import "core:log"

// Begin 
begin_frame :: proc(_r : ^Renderer, _viewportSize : [2]int) -> bool {

    _r.viewport_size = _viewportSize

    // Init command buffer 
    _r.cmd_buf = sdl.AcquireGPUCommandBuffer(_r.gpu)
    if _r.cmd_buf == nil {
        log.errorf("Failed to acquire a GPU command buffer: {}", sdl.GetError())
        return false
    }

    w, h : u32
    ok := sdl.WaitAndAcquireGPUSwapchainTexture(
        _r.cmd_buf,
        _r.window,
        &_r.swapchain_tex,
        &w,
        &h)
    if !ok {
        log.errorf("WaitAndAcquireGPUSwapchainTexture Failed: {}", sdl.GetError())
        return false
    }

    // Needed here incase of minimizing the application.
    if _r.swapchain_tex == nil do return false  

    return true
}

// Render 
begin_render_pass :: proc(_r : ^Renderer)
{
    color_target := sdl.GPUColorTargetInfo{
        texture = _r.swapchain_tex,
        load_op = .CLEAR,
        clear_color = sdl.FColor(_r.clear_color),
        store_op = .STORE,
    }

    _r.render_pass = sdl.BeginGPURenderPass(_r.cmd_buf, &color_target, 1, nil)
    if _r.render_pass == nil {
        log.errorf("BeginGPURenderPass Failed: {}", sdl.GetError())
    }
}

// End Frame 
end_frame :: proc(_r : ^Renderer) {
    end_render_pass(_r)

    if _r.cmd_buf != nil {
        ok := sdl.SubmitGPUCommandBuffer(_r.cmd_buf)
        if !ok {
            log.errorf("SubmitGPUCommandBuffer failed: {}", sdl.GetError())
        }
        _r.cmd_buf = nil
    }
    _r.swapchain_tex = nil
}

// Helper to end any existing render passes before starting a new one.
end_render_pass :: proc(_r : ^Renderer) {
    if _r.render_pass != nil { 
        sdl.EndGPURenderPass(_r.render_pass)
        _r.render_pass = nil
    }
}