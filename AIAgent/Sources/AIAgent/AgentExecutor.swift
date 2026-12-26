//
//  File.swift
//
//
//  Created by bsorrentino on 12/03/24.
//

import Foundation
import OSLog
import FoundationModels
import FoundationModelsUtilities
import LangGraph
import LangGraphFoundationModels

fileprivate let _log = Logger(subsystem: "org.bsc.langgraph", category: "agentexecutor")

public enum DiagramImageValue {
    case data( Data )
    case url( String )
}

struct AgentExecutorState : AgentState {
    
    var data: [String : Any]
    
    init() {
        data = [:]
    }
    
    init(_ initState: [String : Any]) {
        data = initState
    }
    
    var diagramImageUrlOrData:DiagramImageValue? {
        data["diagram_image_url_or_data"] as? DiagramImageValue
    }
    
    var diagramCode:String? {
        data["diagram_code"] as? String
    }
    
    public var diagram:DiagramDescription? {
        data["diagram"] as? DiagramDescription
    }
}


func diagramDescriptionOutputParse( _ content: String ) throws -> DiagramDescription {
    
    _log.info( "Diagram Description\n\(content)\n")
    
    let regex = #/```(json\n)?({)(?<code>.*)(}\n(```)?)/#.dotMatchesNewlines()
    
    if let match = try regex.firstMatch(in: content) {
        
        let decoder = JSONDecoder()
        
        let code = "{\(match.code)}"
        
        if let data = code.data(using: .utf8) {
            
            return try decoder.decode(DiagramDescription.self, from: data )
        }
        else {
            throw _EX( "error converting data!")
        }
    }
    else {
        throw _EX( "content doesn't match schema!")
    }
}

func describeDiagramImage<T:AgentExecutorDelegate>( state: AgentExecutorState,
                                                    withVisionModel model: AIModel,
                                                    delegate:T ) async throws -> PartialAgentState {
    // check if diagram already processed
    guard state.diagram == nil else {
        return [:]
    }
    
    guard let imageUrlValue = state.diagramImageUrlOrData else {
        throw _EX("diagramImageUrlOrData not initialized!")
    }
    
    await delegate.progress("starting analyze\ndiagram 👀")

    let agent = DiagramDescriptorAgent( model )
    
    let result = try await agent.generate(image: imageUrlValue)
    
    await delegate.progress( "diagram processed ✅")
    
    switch( result ) {
    case .diagram(let diagram):
        
        await delegate.progress( "diagram type\n '\(diagram.type)'")
        
        return [ "diagram": diagram ]
        
    }
        
}


func translateSequenceDiagramDescriptionToPlantUML<T:AgentExecutorDelegate>( state: AgentExecutorState,
                                                                             withModel model: AIModel,
                                                                             delegate:T ) async throws -> PartialAgentState {
                             
    guard let diagram = state.diagram else {
        throw _EX("diagram not initialized!")
    }

    await delegate.progress("""
     translating diagram to
     Sequence Diagram
     """)

    let agent = DiagramTranslatorAgent(model)

    let result = try await agent.generate(diagramDescription: diagram)

    guard case .text(let content) = result else  {
        throw _EX( "invalid result!" )
    }

    return [ "diagram_code": content ]

}

func translateGenericDiagramDescriptionToPlantUML<T:AgentExecutorDelegate>( state: AgentExecutorState,
                                                                     withModel model: AIModel,
                                                                     delegate:T ) async throws -> PartialAgentState {

    guard let diagram = state.diagram else {
        throw _EX("diagram not initialized!")
    }

    await delegate.progress("""
     translating diagram to
         \(diagram.type) Diagram
     """)

    let agent = DiagramTranslatorAgent(model)

    let result = try await agent.generate(diagramDescription: diagram)

    guard case .text(let content) = result else  {
        throw _EX( "invalid result!" )
    }

    return [ "diagram_code": content ]

}

func routeDiagramTranslation( state: AgentExecutorState ) async throws -> String {
    
    guard let diagram = state.diagram else {
        throw CompiledGraphError.executionError("diagram is nil!")
    }
    return switch diagram.type {
        case .sequence: "sequence"
        case .usecase: "usecase"
        case .generic: "generic"
    }
}

@MainActor /* @objc */ public protocol AgentExecutorDelegate {
    
    /* @objc optional */ func progress(_ message: String) -> Void
}

public func translateDrawingToPlantUML<T:AgentExecutorDelegate>(
    imageValue: DiagramImageValue,
    withVisionModel visionModel: AIModel,
                                                                 withModel model: AIModel,
                                                                 delegate:T ) async throws -> String? {
    
    let workflow = StateGraph { AgentExecutorState($0) }
    

    try workflow.addNode("agent_describer", action: { state in
        try await describeDiagramImage(state: state,
                                       withVisionModel: visionModel,
                                       delegate: delegate)
    })
    try workflow.addNode("agent_sequence_plantuml", action: { state in
        try await translateSequenceDiagramDescriptionToPlantUML( state: state,
                                                                withModel: model,
                                                                delegate:delegate )
    })
    try workflow.addNode("agent_usecase_plantuml", action: { state in
        try await translateGenericDiagramDescriptionToPlantUML( state: state,
                                                               withModel: model,
                                                               delegate:delegate )
    })
    try workflow.addNode("agent_generic_plantuml", action: { state in
        try await translateGenericDiagramDescriptionToPlantUML( state: state,
                                                               withModel: model,
                                                               delegate:delegate )
    })
    
    try workflow.addEdge(sourceId: "agent_sequence_plantuml", targetId: END)
    try workflow.addEdge(sourceId: "agent_usecase_plantuml", targetId: END)
    try workflow.addEdge(sourceId: "agent_generic_plantuml", targetId: END)
    
    try workflow.addConditionalEdge(
        sourceId: "agent_describer",
        condition: routeDiagramTranslation,
        edgeMapping: [
            "sequence": "agent_sequence_plantuml",
            "usecase": "agent_usecase_plantuml",
            "generic": "agent_generic_plantuml",
        ]
    )
    try workflow.addEdge( sourceId: START, targetId: "agent_describer")
    
    let app = try workflow.compile()
    
    let inputs:[String : Any] = [
         "diagram_image_url_or_data": imageValue
     ]
    
    let response = try await app.invoke( GraphInput.args(inputs) )
    
    return response.diagramCode
}


@MainActor
public func updateDiagram(withModel model: AIModel,
                          input: String,
                          withInstruction instruction: String) async throws -> String? {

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
                You are a PantUML assistant and expert of its syntax.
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
        \(input)
        
        ## Requested changes:
        \(instruction)
        """
    }
    return sanitize(response.content)

    
}
