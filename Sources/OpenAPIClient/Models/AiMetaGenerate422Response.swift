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

public struct AiMetaGenerate422Response: Sendable, Codable, Hashable {

    /** The error message, ready to be shown to the caller. */
    public var error: String
    /** The entries that were left out, each with the reason. */
    public var skipped: [AiMetaGenerate422ResponseAnyOfSkippedInner]

    public init(error: String, skipped: [AiMetaGenerate422ResponseAnyOfSkippedInner]) {
        self.error = error
        self.skipped = skipped
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case error
        case skipped
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(error, forKey: .error)
        try container.encode(skipped, forKey: .skipped)
    }
}

