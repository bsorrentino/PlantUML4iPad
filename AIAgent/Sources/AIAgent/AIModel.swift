//
//  AIModel.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//
import Foundation
import FoundationModels
import FoundationModelsUtilities
import LangGraphFoundationModels

@Observable
class Assistant {
  var activations = SkillActivations()
}


public enum AIModel: Equatable {
    /// Apple's on-device system model.
    case system
    /// The local Ollama server and its configured model.
    case openAIcompliant( url:String, model:String, headers:[String:String] )
}

extension AIModel: CustomStringConvertible {
    public var description: String {
        switch self {
        case .system:
            return "system"
        case let .openAIcompliant(url, _, _):
            return url
        }
    }
}

extension AIModel {

    @MainActor
    func asLanguageModel() throws -> any LanguageModel {
        switch self {
        case .system:
            guard SystemLanguageModel.default.isAvailable else {
                throw _EX("System model unavailable")
            }
            return SystemLanguageModel.default
        case let .openAIcompliant(endpoint, name, headers):
            guard let url = URL(string: endpoint) else { throw _EX("Invalid provider URL") }
            return ChatCompletionsLanguageModel(name: name, url: url, additionalHeaders: headers)
        }

    }

}

/// Removes an enclosing Markdown fence while preserving unfenced responses.
/// - Parameter response: The complete model response, optionally fenced with a language tag.
/// - Returns: The contents of a complete fenced block, or the original response if no enclosing fence exists.
func sanitize(_ response: String) -> String {
    let trimmed = response.trimmingCharacters(in: .whitespacesAndNewlines)
    // Require both fence lines so incomplete responses remain unchanged.
    guard let openingEnd = trimmed.firstIndex(of: "\n"),
          trimmed[..<openingEnd].hasPrefix("```"),
          let closingStart = trimmed.range(of: "\n```", options: .backwards),
          closingStart.lowerBound >= openingEnd,
          trimmed[closingStart.upperBound...].trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
        return response
    }
    return String(trimmed[trimmed.index(after: openingEnd)..<closingStart.lowerBound])
}

public func ollama( model:String ) -> AIModel {
    AIModel.openAIcompliant(url:"http://127.0.0.1:11434/v1", model:model, headers:[:])
}

public func openAI( model:String, apiKey: String ) -> AIModel {
    AIModel.openAIcompliant( url:"https://api.openai.com/v1", model:model, headers: [
            "Content-Type": "application/json",
            "Authorization": "Bearer \(apiKey)"])
}



