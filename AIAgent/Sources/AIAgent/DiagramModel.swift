//
//  DiagramModel.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//

import FoundationModels

@Generable
struct DiagramParticipant : Codable {
    var name: String
    var shape: String
    var description: String
}

@Generable
struct DiagramRelation: Codable {
    var source: String // source
    var target: String // destination
    var description: String
}
@Generable
struct DiagramContainer: Codable {
    var name: String // source
    var children: [String] // destination
    var description: String
}

enum DiagramNLPDescription : Codable {
    case string(String)
    case array([String])
    
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let string = try? container.decode(String.self) {
            self = .string(string)
        } else if let array = try? container.decode([String].self) {
            self = .array(array)
        } else {
            throw _EX("Expected string or array of strings")
        }
    }

    /// Encodes the description as the same single JSON value accepted by the decoder.
    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let value): try container.encode(value)
        case .array(let value): try container.encode(value)
        }
    }
}

@Generable
public enum DiagramType : Codable {
    case sequence
    case usecase
    case generic
}

public struct DiagramDescription : Codable {
    var type: DiagramType
    var title: String
    var participants: [DiagramParticipant]
    var relations: [DiagramRelation]
    var containers: [DiagramContainer]
    var description: DiagramNLPDescription // NLP description
}


