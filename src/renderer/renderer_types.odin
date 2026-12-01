package renderer

import lm "core:math/linalg/glsl"
import sdl "vendor:sdl3"

//
// Type definitions for the renderer.
//

Renderer :: struct {
    gpu : ^sdl.GPUDevice,
    window : ^sdl.Window,

    cmd_buf : ^sdl.GPUCommandBuffer,
    swapchain_tex : ^sdl.GPUTexture,
    render_pass : ^sdl.GPURenderPass,

    clear_color :[4]f32,
    viewport_size : [2]int,
    
    wireframe_enabled : bool 
}

TimeSinceAppStart : f32 = 0.0
lastFrameTime: f32 = 0.0
deltaTime : f32 = 0.0

EditorMode :: enum {
	Edit,
	FreeCam
}

CurrentEditorMode : EditorMode = .FreeCam

transitioningToFreeCam : bool

// A dynamic array holding all currently rendered objects 
currentlyRenderedObjects : #soa[dynamic]renderableObject

renderableObject :: struct {
    vbo, vao, ebo : u32,
    objVertices : []f32,
    objIndices : []u32,
    textures: []u32, 

    localMat : lm.mat4, // from glTF, configured from model loading.

    objPosition : lm.vec3, 
    objRotation : lm.vec3,
    objScale : lm.vec3,

    modelMat : lm.mat4, // computed each fram
}
