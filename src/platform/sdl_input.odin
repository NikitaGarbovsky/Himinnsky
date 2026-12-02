package platform 

import sdl "vendor:sdl3"

///
/// Manages all the input. Detection, consumption in the main loop, and execution.
///

// The specified input actions of the application.
InputAction :: enum u8 {
	move_forward,  
	move_left,     
	move_backward, 
	move_right,	   

	escape,
}

// The state of a button press
Button :: struct {
	down :     bool,
	pressed :  bool,
	released : bool,
}

// All button action states.
InputState :: struct {
	actions : [InputAction]Button,
	pending : [InputAction]Button,
}

// Manually mapped keybindings -> input actions.
KEY_BINDINGS := [?]struct { sc : sdl.Scancode, action : InputAction } {
	{.W, .move_forward},
	{.A, .move_left},
	{.S, .move_backward},
	{.D, .move_right},
	{.ESCAPE, .escape},
}

// Update inputstate based off the state of the passed in input action.
@private 
set_action :: proc(_inputState : ^InputState, _inputAction : InputAction, _down : bool) {
	button := _inputState.actions[_inputAction]
	if _down && !button.down {
		button.pressed = true
		_inputState.pending[_inputAction].pressed = true
	}
	if !_down && button.down {
		button.released = true
		_inputState.pending[_inputAction].released = true
	}

	button.down = _down
}

// Polls sdl events for any input, updates InputState when one is detected.
process_sdl_events :: proc(
	_p : ^Platform
) {
	ev : sdl.Event
	for sdl.PollEvent(&ev) {
		#partial switch ev.type {
			case.QUIT:
				_p.running = false

			case.KEY_DOWN:
			for bind in KEY_BINDINGS { // Tell input state this InputAction has been pressed.
				if ev.key.scancode == bind.sc do set_action(&_p.input_state, bind.action, true)
			}

			case.KEY_UP:
			for bind in KEY_BINDINGS { // Tell input state this InputAction is no longer being pressed.
				if ev.key.scancode == bind.sc do set_action(&_p.input_state, bind.action, false)
			}
		}
	}
}

// Consumes pressed and released input states, clears pending so input only occurs once per 
// update loop.
consume_input_actions :: proc(_is : ^InputState) -> InputState {
	out := _is^

	for a in InputAction {
		out.actions[a].pressed = _is.pending[a].pressed
		out.actions[a].released = _is.pending[a].released
		_is.pending[a] = {}
	}
	return out
}

// Executes whatever the input action is suppose to do in the application.
execute_input_action :: proc(_ia : InputAction, _p : ^Platform) {
	if _ia == .escape {
		_p.running = false
	}
}

// Resets frame dependent input state.
reset_input_state :: proc(_is : ^InputState) {
	for &b in _is.actions {
		b.pressed = false
		b.released = false
	}
}