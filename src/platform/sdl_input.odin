package platform 

import sdl "vendor:sdl3"

///
/// Manages all the polling input. Detection, consumption in the main loop, and execution.
///
/// How it works:
/// 1. Input actions are declared, they each have their own button state, this is held in InputState.
/// 2. KEY_BINDINGS maps the input actions to the sdl3 hardware scancodes.
/// 3. At the start of the update loop, sdl input events are detected, and InputState is updated.
/// 4. Any input that was detected is stored seperated then consumed.
/// 5. Finally the stored input is used to execute application functionality.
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

	for ia in InputAction {
		out.actions[ia].pressed = _is.pending[ia].pressed
		out.actions[ia].released = _is.pending[ia].released
		_is.pending[ia] = {}
	}
	return out
}

// Executes whatever the input action is suppose to do in the application.
execute_input_action :: proc(_ia : InputAction, _p : ^Platform) {

	// Stop the application if escape is hit.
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