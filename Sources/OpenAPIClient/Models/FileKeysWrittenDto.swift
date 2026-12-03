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

/** The outcome of issuing file keys. */
public struct FileKeysWrittenDto: Sendable, Codable, Hashable {

    /** The recipients whose key was not stored, because they can no longer read the file. Empty when every key was  stored. */
    public var skippedUserIds: [UUID]?

    public init(skippedUserIds: [UUID]?) {
        self.skippedUserIds = skippedUserIds
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case skippedUserIds
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(skippedUserIds, forKey: .skippedUserIds)
    }
}

