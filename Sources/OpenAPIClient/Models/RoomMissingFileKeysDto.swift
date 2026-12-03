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

/** One user who cannot open some encrypted files of a private room yet. */
public struct RoomMissingFileKeysDto: Sendable, Codable, Hashable {

    /** The user the keys are missing for. */
    public var userId: UUID
    /** The encrypted files that hold no key for this user, anywhere in the room. Never empty: a user who has every key  is not listed at all. */
    public var fileIds: [Int]?
    /** True when `userId` is the id of an external link, not of a user. Its `fileIds` are then the encrypted files the  link opens that hold no wrap for it. The field is absent for a user. */
    public var isLink: Bool?

    public init(userId: UUID, fileIds: [Int]?, isLink: Bool? = nil) {
        self.userId = userId
        self.fileIds = fileIds
        self.isLink = isLink
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case userId
        case fileIds
        case isLink
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(userId, forKey: .userId)
        try container.encode(fileIds, forKey: .fileIds)
        try container.encodeIfPresent(isLink, forKey: .isLink)
    }
}

