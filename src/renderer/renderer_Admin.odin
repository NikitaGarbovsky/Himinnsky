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
}

// Shutdown
shutdown :: proc() {
	
}