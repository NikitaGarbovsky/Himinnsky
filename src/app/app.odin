package app

import "core:log"
import "vendor:sdl3"
import "../renderer"
import "../platform"

init :: proc() -> bool {
	platform.init(&platformObject)
	renderer.init(&rendererObject, &platformObject)

	return true
}

run :: proc() {
	for platformObject.running {
		update(&platformObject)
		render(&rendererObject)

		// Clears the temp allocator at the end of the frame.
    	free_all(context.temp_allocator)
	}
}

update :: proc(_platformO : ^platform.Platform)
{
	ev : sdl3.Event
	for sdl3.PollEvent(&ev) 	{
		#partial switch ev.type {
			case .QUIT:
				_platformO.running = false
		}
	}
    // // Update time values that are used throughout the application
    // TimeSinceAppStart = f32(glfw.GetTime())
    // deltaTime = TimeSinceAppStart - lastFrameTime
    // lastFrameTime = TimeSinceAppStart

    // // Update each render objects model matrix
    // for &renderedObject, i in currentlyRenderedObjects
    // {
    //     renderedObject.objScale = lm.vec3(100)
    //     T := lm.mat4Translate(renderedObject.objPosition)
    //     R := lm.mat4Rotate({0,1,0}, lm.radians(renderedObject.objRotation.y))
    //     S := lm.mat4Scale(renderedObject.objScale)

    //     renderedObject.modelMat = T * R * S * renderedObject.localMat
    // }

    // glfw.PollEvents()

    // updateCamera()
}

render :: proc(_r : ^renderer.Renderer) {
	ok := renderer.begin_frame(_r, _r.viewport_size) // TODO: handle failed begin frame
	if !ok {
		log.error("Begin frame failed")
		renderer.end_frame(_r)
		return
	}
	renderer.begin_render_pass(_r)
	renderer.end_frame(_r)
}

shutdown :: proc() {
	renderer.shutdown()
	platform.shutdown(&platformObject)
}