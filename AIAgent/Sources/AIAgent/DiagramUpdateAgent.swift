//
//  DiagramUpdateAgent.swift
//  AIAgent
//
//  Created by bsorrentino on 26/12/2026.
//

import Foundation
import CoreGraphics
import FoundationModels
import FoundationModelsUtilities
import LangGraphFoundationModels

struct DiagramUpdateAgent {
    
    var model: AIModel

    @MainActor
    func generate( currentDiagram: String, instruction: String) async throws -> String? {

        struct UpdateDiagramProfile: LanguageModelSession.DynamicProfile {
            
            let assistant: Assistant
            let remoteModel: any LanguageModel
            let mermaidSyntaxSkillDef:SkillDefinition
            
            init( assistant: Assistant, remoteModel: any LanguageModel ) throws {
                self.assistant = assistant
                self.remoteModel = remoteModel
                self.mermaidSyntaxSkillDef = try loadSkillDefinition( resource: "SKILL", bundle: .module, subdirectory: "plantuml-syntax")
            }
            
            var body: some DynamicProfile {
                
            Profile {
                Instructions("""
                    The goal is to update a PlantUML diagram accordingly with the user requests:
                    Evaluate the requested updates identifing the PlantUML diagram type using the skill 'plantuml-syntax'
                    You must answer only with diagram syntax no markdown allowed.
                    """)
                ReadSkillReferenceTool()
                
                Skills(activations: assistant.activations) {
                  
                    mermaidSyntaxSkillDef.toSkill()
                }
                
            }
            .model(remoteModel)
            //.summarizeHistory(entryThreshold: 10, model: status.summarizerModel)
            //.rollingWindow(entries: 10)
            //.droppingCompletedToolCalls()
            
          }
        }

        let assistant = Assistant()
        
        assistant.activations.activate("plantuml-syntax")
        
        let languageModel = try model.asLanguageModel()
        
        let session = LanguageModelSession(profile: try UpdateDiagramProfile( assistant: assistant, remoteModel: languageModel ))
        
        let response = try await session.respond { """
            Update current diagram accordingly with the requested changes:
            
            ## Current diagram:
            \(currentDiagram)
            
            ## Requested changes:
            \(instruction)
            """
        }
        return sanitize(response.content)

        
    }

}
