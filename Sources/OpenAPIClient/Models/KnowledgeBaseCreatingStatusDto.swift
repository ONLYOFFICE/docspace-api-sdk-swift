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

/** The progress of the job that makes a knowledge base from a room. */
public struct KnowledgeBaseCreatingStatusDto: Sendable, Codable, Hashable {

    /** The ID of the job. Pass it as `id` to `GET api/2.0/files/rooms/knowledgebase/status` to read this job only. */
    public var id: String?
    /** The ID of the room the job takes the files from. */
    public var sourceRoomId: Int
    /** The ID of the knowledge base the job creates, or -1 when there is no such room. */
    public var roomId: Int
    /** How far the job has got, in percent. It grows with every file handled and reaches 100 only after a  successful job. */
    public var progress: Double
    /** Why the job failed or stopped, as a text you can show to the user. Null while the job runs and after a  successful one. */
    public var error: String?
    /** Whether the job has ended. True after a success and after a failure alike, so `error` tells the two apart. */
    public var isCompleted: Bool
    /** The number of files copied into the knowledge base so far. */
    public var copiedCount: Int
    /** The number of files of the room left out so far: those a knowledge base does not accept, those the caller  may not copy, and those whose copy failed. */
    public var skippedCount: Int

    public init(id: String?, sourceRoomId: Int, roomId: Int, progress: Double, error: String? = nil, isCompleted: Bool, copiedCount: Int, skippedCount: Int) {
        self.id = id
        self.sourceRoomId = sourceRoomId
        self.roomId = roomId
        self.progress = progress
        self.error = error
        self.isCompleted = isCompleted
        self.copiedCount = copiedCount
        self.skippedCount = skippedCount
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case sourceRoomId
        case roomId
        case progress
        case error
        case isCompleted
        case copiedCount
        case skippedCount
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(sourceRoomId, forKey: .sourceRoomId)
        try container.encode(roomId, forKey: .roomId)
        try container.encode(progress, forKey: .progress)
        try container.encodeIfPresent(error, forKey: .error)
        try container.encode(isCompleted, forKey: .isCompleted)
        try container.encode(copiedCount, forKey: .copiedCount)
        try container.encode(skippedCount, forKey: .skippedCount)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension KnowledgeBaseCreatingStatusDto: Identifiable {}
