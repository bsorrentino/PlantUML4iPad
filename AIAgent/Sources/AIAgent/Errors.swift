//
//  Errors.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//

import LangGraph

@inline(__always) func _EX( _ msg: String ) -> CompiledGraphError {
    CompiledGraphError.executionError(msg)
}

