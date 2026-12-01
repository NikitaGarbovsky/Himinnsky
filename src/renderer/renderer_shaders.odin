package renderer

PROJECT_ROOT :: #config(PROJECT_ROOT, ".")

// Contains all of the shaders used in the renderer, loaded at compile time.

InfiniteGridVert := #load(PROJECT_ROOT + "/Resources/Shaders/InfiniteGrid.vert")
InfiniteGridFrag := #load(PROJECT_ROOT + "/Resources/Shaders/InfiniteGrid.frag")
RenderObjProgramVert := #load(PROJECT_ROOT + "/Resources/Shaders/ClipSpace.vert")
RenderObjProgramFrag := #load(PROJECT_ROOT + "/Resources/Shaders/Texture.frag")
SkyboxProgramVert := #load(PROJECT_ROOT + "/Resources/Shaders/Skybox.vert")
SkyboxProgramFrag := #load(PROJECT_ROOT + "/Resources/Shaders/Skybox.frag")