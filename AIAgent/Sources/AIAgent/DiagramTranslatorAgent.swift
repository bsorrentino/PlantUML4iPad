//
//  DiagramTranslator.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//

import Foundation
import CoreGraphics
import FoundationModels
import FoundationModelsUtilities


/// Selects the model used for a single, independent generation request.
struct DiagramTranslatorAgent {
    
    /// A response is either ordinary text or a structured diagram.
    enum Response {
        case text(String)
    }
    
    var model: AIModel
    init( _ model: AIModel ) {
        self.model = model
    }

    private func loadPrompt( diagramDescription: DiagramDescription ) throws -> String {
        
        
        let encoder = JSONEncoder()
        encoder.outputFormatting = .withoutEscapingSlashes
        let diagramDescriptionAsJson = String(decoding: try encoder.encode(diagramDescription), as: UTF8.self)

        let filename = switch(diagramDescription.type) {
        case .sequence: "sequence_diagram_prompt"
        case .usecase: "usecase_diagram_prompt"
        case .generic: "generic_diagram_prompt"
        } 
        
        let prompt = try loadPromptFromBundle(fileName: filename)
        
        return prompt.replacingOccurrences(of: "{diagram_description}", with: diagramDescriptionAsJson)
    }


    /// Generates a Mermaid response in an independent session and removes enclosing Markdown fences.
    /// - Parameters:
    ///   - diagramDescription: The diagram to translate.
    ///   - streaming: Whether to collect the response from a stream.
    /// - Returns: The generated Mermaid text.
    /// - Throws: Session, encoding, or model availability errors.
    @MainActor
    func generate( diagramDescription: DiagramDescription, streaming: Bool = false ) async throws -> Response {
        
        struct TranslateDiagramProfile: LanguageModelSession.DynamicProfile {
            
            let remoteModel: any LanguageModel
            init( remoteModel: any LanguageModel ) throws {
                self.remoteModel = remoteModel
            }
            
            var body: some DynamicProfile {
                
            Profile {
                Instructions("""
                You are a PlantUML assistant and expert of its syntax.
                You must answer only with diagram syntax no markdown allowed.
                """)
                
            }
            .model(remoteModel)
            //.summarizeHistory(entryThreshold: 10, model: status.summarizerModel)
            //.rollingWindow(entries: 10)
            //.droppingCompletedToolCalls()
            
          }
        }

        // Create a session per request so each submission has an independent transcript.
        let session = LanguageModelSession( profile: try TranslateDiagramProfile( remoteModel: model.asLanguageModel() ) )
        
        let prompt = try loadPrompt(diagramDescription: diagramDescription)

        if( streaming ) {
            
            let options = GenerationOptions( /*samplingMode: .greedy , temperature: 0.0*/)
            let stream = session.streamResponse(options: options) {
                prompt
            }
            
            let clock = ContinuousClock()
            let startTime = clock.now
            print( "DiagramTranslator.start" )
            for try await partialResponse in stream {
                print(partialResponse.rawContent)
            }
            
            let response = try await stream.collect().content
            let elapsed = startTime.duration(to: clock.now)
            print("DiagramTranslator.end (elapsed: \(elapsed))")

            
            return .text(sanitize(response))
        }
        else {
            let response = try await session.respond {
                prompt
            }
            return .text(sanitize(response.content))
        }
        
    }
    
}


