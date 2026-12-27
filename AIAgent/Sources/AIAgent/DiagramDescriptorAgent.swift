//
//  DiagramDescriptorAgent.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//
import Foundation
import CoreGraphics
import FoundationModels
import FoundationModelsUtilities
import Foundation
import ImageIO
import LangGraphFoundationModels

private func makeCGImage(from data: Data) -> CGImage? {
    guard let source = CGImageSourceCreateWithData(data as CFData, nil),
          let img = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        return  nil
    }
    return img
}

/// Selects the model used for a single, independent generation request.
struct DiagramDescriptorAgent {

    
    /// A response is either ordinary text or a structured diagram.
    enum Response {
        case diagram(DiagramDescription)
    }

    var model: AIModel
    
    init( _ model: AIModel ) {
        self.model = model
    }
    
    /// Sends a prompt and optional image to a new session for the selected model.
    ///
    /// An image requests a structured diagram; without one, the prompt is sent as text.
    /// - Parameters:
    ///   - image: The decoded, oriented image to analyze, or nil for a text request.
    /// - Returns: The model's text or a diagram converted to the app's domain model.
    /// - Throws: Availability, configuration, or model generation errors.
    @MainActor
    func generate( image: DiagramImageValue, streaming: Bool = false) async throws -> Response {
        
        // Create a session per request so each submission has an independent transcript.
        let session = LanguageModelSession(model: try model.asLanguageModel())

        // Images use the diagram schema; text-only requests retain their original response.
        
        let attachment = switch( image ) {
            case .data(let data): Attachment( makeCGImage(from:data)! )
            case .url( let url ): Attachment( imageURL: URL(string: url)! )
            }

        if( streaming ) {
            
            let options = GenerationOptions( toolCallingMode: .allowed )
            

            let stream = try session.streamResponse( generating: GeneratedDiagram.self,
                                                     options: options ){
                
                try loadPromptFromBundle(fileName: "describe_diagram_prompt")
                attachment
                
            }
            
            let clock = ContinuousClock()
            let startTime = clock.now
            print( "DiagramDescriptor.start" )

            for try await partialResponse in stream {
                
                // UI live update
                print(partialResponse.rawContent)
                                
            }
            
            let response = try await stream.collect().content
            
            let elapsed = startTime.duration(to: clock.now)
            print("DiagramDescriptor.end (elapsed: \(elapsed))")

            return .diagram(response.diagram)

        }
        else {
            let response = try await session.respond(generating: GeneratedDiagram.self) {
                try loadPromptFromBundle(fileName: "describe_diagram_prompt")
                attachment
            }
            
            return .diagram(response.content.diagram)
        }
        
    }
}

/// Constrains model output before conversion to the diagram domain model.
@Generable
private struct GeneratedDiagram {
    @Guide(description: "The type of diagram")
    var type: DiagramType
    @Guide(description: "The diagram title")
    var title: String
    @Guide(description: "Named elements and their shapes")
    var participants: [DiagramParticipant]
    @Guide(description: "Connections between named elements")
    var relations: [DiagramRelation]
    @Guide(description: "Groups and the names of their children")
    var containers: [DiagramContainer]
    @Guide(description: "A step-by-step description of the diagram")
    var description: [String]

    /// Converts the constrained response into the existing diagram model.
    var diagram: DiagramDescription {
        DiagramDescription(type: type,
                           title: title,
                           participants: participants,
                           relations: relations,
                           containers: containers,
                           description: .array(description))
    }
    
}

