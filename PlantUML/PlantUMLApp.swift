//
//  PlantUMLApp.swift
//  PlantUML
//
//  Created by Bartolomeo Sorrentino on 01/08/22.
//

import SwiftUI

/// [How to let the app know if it's running Unit tests in a pure Swift project](https://stackoverflow.com/a/63447524/521197))
var isRunningTests: Bool {
    ProcessInfo.processInfo.environment["NO_TEST_RUNNING"] == nil
}


func getFileName( _ file: FileDocumentConfiguration<PlantUMLDocument>, default def: String ) -> String {
    file.fileURL?.deletingPathExtension().lastPathComponent ?? def
}

func versionString() -> AttributedString {
    let info = Bundle.main.infoDictionary
    let version = info?["CFBundleShortVersionString"] as? String ?? "?"
    let build   = info?["CFBundleVersion"] as? String ?? "?"
    var str = AttributedString("v\(version) (\(build))")
    str.foregroundColor = .gray
    str.font = .footnote.italic()
    return str
}

@main
struct PlantUMLApp: App {
   
    init() {
        URLCache.shared.memoryCapacity = 10_000_000 // ~10 MB memory space
        URLCache.shared.diskCapacity = 100_000_000 // ~1GB disk cache space
        
        // Config Settings
        print( "DEMO_MODE: \(DEMO_MODE)" )
        print( "SAVE_DRAWING_IMAGE: \(SAVE_DRAWING_IMAGE)" )
        let documentDir = try? FileManager.default.url(for: .documentDirectory,
                                                  in: .userDomainMask,
                                                  appropriateFor: nil,
                                                  create: false)
        print( "DOCUMENT DIRECTORY\n\(documentDir?.absoluteString ?? "undefined")")
    }
    
    var body: some Scene {
        DocumentGroup(newDocument: PlantUMLDocument()) { file in                
            
            let fileName = getFileName(file, default: "Untitled" )
            ZStack {
                PlantUMLDocumentView( document: PlantUMLObservableDocument( document: file.$document,
                                                                            fileName: fileName),
                                      fileName: fileName )
            }
            .overlay(
                Text(versionString()),
                alignment: .bottom
            )
        }
        
    }
}
