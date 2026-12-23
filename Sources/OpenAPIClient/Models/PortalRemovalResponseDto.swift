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

/** The result of a request to remove a portal. */
public struct PortalRemovalResponseDto: Sendable, Codable, Hashable {

    /** The portal the request names. */
    public var tenant: TenantResponseDto?
    /** True if the portal is removed: its setup wizard was not completed yet. False if the portal still works  and was asked to send its owner a letter with the removal instructions. A failure to send is not reported. */
    public var removed: Bool?

    public init(tenant: TenantResponseDto? = nil, removed: Bool? = nil) {
        self.tenant = tenant
        self.removed = removed
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case tenant
        case removed
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(tenant, forKey: .tenant)
        try container.encodeIfPresent(removed, forKey: .removed)
    }
}

