//
//  SaveData.swift
//  MdEditor
//
//  Created by Zack Williams on 17-11-2026.
//

import Foundation

func loadContent(url: URL) throws -> String {
    guard url.startAccessingSecurityScopedResource() else {
        throw EditorError.fileReadError(filename: url.path())
    }
    
    guard let filedata = try? Data(contentsOf: url) else {
        throw EditorError.fileReadError(filename: url.path())
    }
    
    url.stopAccessingSecurityScopedResource()
    
    guard let content = String(data: filedata, encoding: .utf8) else {
        throw EditorError.fileEncodingError(filename: url.path())
    }
    
    return content
}

extension MarkdownDocument {
    func save() throws {
        guard let fileUrl = location else {
            fatalError("Attempting to save file without a specified location")
        }

        do {
            try content.write(to: fileUrl, atomically: true, encoding: .utf8)
        } catch {
            throw EditorError.fileWriteError(filename: fileUrl.path())
        }
    }
    
    static func load(url: URL) throws -> MarkdownDocument {
        let content = try loadContent(url: url)

        let newDocument: MarkdownDocument = .init(content: content)
        
        newDocument.location = url
        
        return newDocument
    }
}
