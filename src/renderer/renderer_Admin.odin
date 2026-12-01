#+vet explicit-allocators

package renderer

import "../platform"

///
/// Handles initialization and shutdown of resources for the renderer.
///

// Init
init :: proc(_r : ^Renderer, _p : ^platform.Platform)
{
    _r.window = _p.window
    _r.gpu = _p.gpu

    // // Create window and assign to global
    // window = glfw.CreateWindow(WindowWidth, WindowHeight, "Himinnsky Renderer", nil, nil)
    // glfw.MakeContextCurrent(window)
    // gl.load_up_to(4,6,glfw.gl_set_proc_address) // This is a replacement for GLEW, odin has it built in.
    // gl.ClearColor(0.2,0.3,0.3,1) // Sets it to blackz
    // gl.Viewport(0,0, WindowWidth, WindowHeight) // Sets the viewport
    
    // glfw.SetKeyCallback(window, keyInput)
    // setCameraProjection(cameraType.Free)

    // ------------ IMGUI INIT ------------
    // imgui.CreateContext()
    // io := imgui.GetIO()

    // imgui_impl_glfw.InitForOpenGL(window, true)
    // imgui_impl_opengl3.Init("#version 460") 

    // imgui.StyleColorsDark()
    // ------------------------------------
}

// Shutdown

shutdown :: proc() {
	
}