package platform

import sdl "vendor:sdl3"
import "core:fmt"

Platform :: struct {
	window : ^sdl.Window,
	gpu : ^sdl.GPUDevice,
	running : bool,
	windowWidth, windowHeight : i32,
	input_state : InputState,
}

init :: proc(_p : ^Platform) {
	ok := sdl.Init({.VIDEO, .EVENTS}); assert(ok)

	flags := sdl.WindowFlags {
		.RESIZABLE,
	}

	_p.window = sdl.CreateWindow("Himinnsky", 1920, 1080, flags); assert(_p.window != nil)

	_p.gpu = sdl.CreateGPUDevice({.SPIRV}, true, nil); assert(_p.gpu != nil)
	ok = sdl.ClaimWindowForGPUDevice(_p.gpu, _p.window); assert(ok)

	_p.running = true
	_p.windowWidth = 1920
	_p.windowHeight = 1080 

	fmt.printfln("--- Platform & Window Initialized Successfully.")
}

shutdown :: proc(_platformO : ^Platform) {
	if _platformO.window != nil {
		sdl.DestroyWindow(_platformO.window)
		_platformO.window = nil
	}
	sdl.Quit()
}