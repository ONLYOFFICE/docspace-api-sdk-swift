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

/** The password that unlocks a protected external share link. */
public struct ExternalShareRequestParam: Sendable, Codable, Hashable {

    /** The password chosen by the member who shared the entry, spelled exactly as they typed it. It is compared  against the stored value and never returned back; a mismatch is reported through the answer's status instead  of an error. */
    public var password: String?
    /** For a link of an item of a private room, in place of `password`: the ordinary base64 of the 32 bytes that the  visitor's page derives from the link's secret, and from the password when the link has one. */
    public var proof: String?

    public init(password: String? = nil, proof: String? = nil) {
        self.password = password
        self.proof = proof
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case password
        case proof
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(password, forKey: .password)
        try container.encodeIfPresent(proof, forKey: .proof)
    }
}

