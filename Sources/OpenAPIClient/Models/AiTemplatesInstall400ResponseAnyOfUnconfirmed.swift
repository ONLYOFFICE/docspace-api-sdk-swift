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

/** The room whose creation got an answer that does not say whether it was made (a timeout, a dropped connection, a 5xx, a 2xx that names no room). It may exist in the portal under this title; its id is not known. */
public struct AiTemplatesInstall400ResponseAnyOfUnconfirmed: Sendable, Codable, Hashable {

    /** The template the room was asked for. */
    public var templateId: String
    /** The title the room was asked with. */
    public var title: String

    public init(templateId: String, title: String) {
        self.templateId = templateId
        self.title = title
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case templateId
        case title
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(templateId, forKey: .templateId)
        try container.encode(title, forKey: .title)
    }
}

