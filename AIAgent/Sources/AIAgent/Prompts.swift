//
//  Prompts.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//

import Foundation

func loadPromptFromBundle( fileName: String ) throws -> String {
    guard let filepath = Bundle.module.path(forResource: fileName, ofType: "txt") else {
        throw _EX("prompt file \(fileName) not found!")
    }
    
    return try String(contentsOfFile: filepath, encoding: .utf8)
}

func loadPromptFromBundle( fileName: String, orElse defalutValue: String ) -> String {
    guard let filepath = Bundle.module.path(forResource: fileName, ofType: "txt") else {
        return defalutValue
    }
    
    guard let result = try? String(contentsOfFile: filepath, encoding: .utf8) else {
        return defalutValue
    }
    
    return result;
}



