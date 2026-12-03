//
//  Copyright (c) Ascensio System SIA 2026
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
import Foundation

public struct AiEditorToolsList200Response: Sendable, Codable, Hashable {

    /** The tools the editor may offer, flattened across every server. */
    public var tools: [AiEditorToolsList200ResponseToolsInner]
    /** The system-prompt fragment the DocSpace tools ship for this catalog - the one the DocSpace chat appends to its own system prompt, such as the knowledge search's instructions. Empty when the tools have none or it could not be read. */
    public var prompt: String

    public init(tools: [AiEditorToolsList200ResponseToolsInner], prompt: String) {
        self.tools = tools
        self.prompt = prompt
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case tools
        case prompt
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(tools, forKey: .tools)
        try container.encode(prompt, forKey: .prompt)
    }
}

