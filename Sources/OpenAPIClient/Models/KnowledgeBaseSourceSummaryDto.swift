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

/** What a knowledge base made from a room would take from it and what it would leave out. */
public struct KnowledgeBaseSourceSummaryDto: Sendable, Codable, Hashable {

    /** The number of files the knowledge base would take, at any depth of the room. Zero with `complete` true means  that the knowledge base cannot be made from this room. */
    public var eligibleCount: Int
    /** The total size of the files the knowledge base would take, in bytes. */
    public var eligibleSize: Int64
    /** The files the knowledge base would leave out, counted by the reason. A file with several reasons is counted  once. */
    public var skipped: KnowledgeBaseSkippedFilesDto
    /** Whether the room protects its content with a watermark, a download restriction or the Virtual Data Room type.  The knowledge base keeps none of them, so `POST api/2.0/files/rooms/{id}/knowledgebase` asks for  `confirmProtected` when this is true. */
    public var protected: Bool
    /** The counted files, at any depth of the room, each with the decision for it. It holds at most 1000 of them, those  with the lowest IDs. */
    public var files: [KnowledgeBaseSourceFileDto]?
    /** Whether the counts cover every file of the room. False when the call stopped before the last file. */
    public var complete: Bool

    public init(eligibleCount: Int, eligibleSize: Int64, skipped: KnowledgeBaseSkippedFilesDto, protected: Bool, files: [KnowledgeBaseSourceFileDto]?, complete: Bool) {
        self.eligibleCount = eligibleCount
        self.eligibleSize = eligibleSize
        self.skipped = skipped
        self.protected = protected
        self.files = files
        self.complete = complete
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case eligibleCount
        case eligibleSize
        case skipped
        case protected
        case files
        case complete
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(eligibleCount, forKey: .eligibleCount)
        try container.encode(eligibleSize, forKey: .eligibleSize)
        try container.encode(skipped, forKey: .skipped)
        try container.encode(protected, forKey: .protected)
        try container.encode(files, forKey: .files)
        try container.encode(complete, forKey: .complete)
    }
}

