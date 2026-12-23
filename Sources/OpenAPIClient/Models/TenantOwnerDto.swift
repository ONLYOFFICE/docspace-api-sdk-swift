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

/** The owner of a portal. */
public struct TenantOwnerDto: Sendable, Codable, Hashable {

    /** The ID of the account of the portal owner. */
    public var id: UUID?
    /** The email address of the portal owner. */
    public var email: String?
    /** The name of the portal owner, as the portal shows it. */
    public var displayName: String?

    public init(id: UUID? = nil, email: String? = nil, displayName: String? = nil) {
        self.id = id
        self.email = email
        self.displayName = displayName
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case email
        case displayName
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encodeIfPresent(email, forKey: .email)
        try container.encodeIfPresent(displayName, forKey: .displayName)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension TenantOwnerDto: Identifiable {}
