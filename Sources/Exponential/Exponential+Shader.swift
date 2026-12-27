#if SHADER
    @_extern(wasm, module: "shader", name: "exp")
    @_extern(c, "shader_exp")
    @usableFromInline
    internal func shaderExp(_ x: Float) -> Float
#endif
