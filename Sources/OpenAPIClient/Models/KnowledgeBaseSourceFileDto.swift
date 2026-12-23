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

/** A file of the source room and whether a knowledge base made from the room would take it. */
public struct KnowledgeBaseSourceFileDto: Sendable, Codable, Hashable {

    /** The ID of the file in the room. */
    public var id: Int
    /** The title of the file, with its extension. */
    public var title: String?
    /** `None` when the knowledge base would take the file; otherwise the one reason it would leave the file out,  the first that applies in this order: `NoAccess` (the calling account may read it but may not copy or download  files of the room), `UnsupportedFormat` (a knowledge base does not index the format), `TooLarge` (over the size  limit of a knowledge base). */
    public var reason: KnowledgeBaseSkipReason

    public init(id: Int, title: String?, reason: KnowledgeBaseSkipReason) {
        self.id = id
        self.title = title
        self.reason = reason
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case title
        case reason
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(title, forKey: .title)
        try container.encode(reason, forKey: .reason)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension KnowledgeBaseSourceFileDto: Identifiable {}
