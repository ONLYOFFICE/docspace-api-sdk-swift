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

/** The secret of an external link of an item in a private room, wrapped by a manager's browser for one user who manages  the room's links. */
public struct LinkSecretWrapRequest: Sendable, Codable, Hashable {

    public static let wrapRule = StringRule(minLength: 0, maxLength: 4096, pattern: nil)
    /** The room owner or a room manager the wrap is made for. Obtain the managers with `GET api/2.0/files/rooms/{id}/share`. */
    public var userId: UUID?
    /** The id of that user's public key the secret is wrapped for, as `GET api/2.0/privacyroom/{roomId}/access` lists it. */
    public var publicKeyId: UUID?
    /** The secret of the link wrapped for that public key by the browser. */
    public var wrap: String?

    public init(userId: UUID? = nil, publicKeyId: UUID? = nil, wrap: String? = nil) {
        self.userId = userId
        self.publicKeyId = publicKeyId
        self.wrap = wrap
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case userId
        case publicKeyId
        case wrap
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(userId, forKey: .userId)
        try container.encodeIfPresent(publicKeyId, forKey: .publicKeyId)
        try container.encodeIfPresent(wrap, forKey: .wrap)
    }
}

