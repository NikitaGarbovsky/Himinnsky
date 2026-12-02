#+vet explicit-allocators

package app

import "core:log"
import "../renderer"
import "../platform"
import "core:fmt"

init :: proc() -> bool {
	platform.init(&platformObject)
	renderer.init(&rendererObject, &platformObject)

	return true
}

run :: proc() {
	for platformObject.running {
		update(&platformObject)
		render(&rendererObject)

    	free_all(context.temp_allocator)
	}
}


update :: proc(_p : ^platform.Platform)
{
	platform.process_sdl_events(_p)

	tick_input : platform.InputState = platform.consume_input_actions(&_p.input_state)

	// Loop through any pending inputs that have occured this frame,
	for button, ia in tick_input.pending {
		if button.pressed { // if pressed output it to the console.
			button_name := fmt.tprint(ia)
			fmt.printfln("Button Pressed: %s", button_name) 
			platform.execute_input_action(ia, _p)
		}
	}

    platform.reset_input_state(&_p.input_state)
}

render :: proc(_r : ^renderer.Renderer) {
	ok := renderer.begin_frame(_r, _r.viewport_size) 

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