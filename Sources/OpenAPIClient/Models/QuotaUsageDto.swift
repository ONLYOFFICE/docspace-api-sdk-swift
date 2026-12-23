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

/** The quota of a portal and how much of it is used. */
public struct QuotaUsageDto: Sendable, Codable, Hashable {

    /** The ID of the portal. */
    public var tenantId: Int?
    /** The short name of the portal. */
    public var tenantAlias: String?
    /** The domain name of the portal: the custom domain if one is mapped to the portal. */
    public var tenantDomain: String?
    /** The storage limit of the portal, in bytes. 9223372036854775807 if the plan sets no limit. */
    public var storageSize: Int64?
    /** The storage the portal uses, in bytes. */
    public var usedSize: Int64?
    /** The largest allowed number of paid users: the owner, DocSpace admins and room admins.  2147483647 if the plan sets no limit. */
    public var maxRoomAdminsCount: Int?
    /** The number of paid users: the owner, DocSpace admins and room admins. Disabled accounts are not counted. */
    public var roomAdminCount: Int?
    /** The largest allowed number of guests. -1 means no limit. */
    public var maxUsers: Int64?
    /** The number of guests. Disabled accounts are not counted, and neither are accounts of the user type. */
    public var usersCount: Int64?
    /** The largest allowed number of rooms. -1 means no limit. */
    public var maxRoomsCount: Int?
    /** The number of rooms, form rooms and private rooms included.  Archived rooms, room templates and the rooms counted in `aiAgentsCount` are left out. */
    public var roomsCount: Int?
    /** The largest allowed value of `aiAgentsCount`. -1 means no limit. */
    public var maxAIAgentsCount: Int?
    /** The number of AI projects, Knowledge rooms and Instructions rooms.  The agents of the AI Agents section are not counted. */
    public var aiAgentsCount: Int?

    public init(tenantId: Int? = nil, tenantAlias: String? = nil, tenantDomain: String? = nil, storageSize: Int64? = nil, usedSize: Int64? = nil, maxRoomAdminsCount: Int? = nil, roomAdminCount: Int? = nil, maxUsers: Int64? = nil, usersCount: Int64? = nil, maxRoomsCount: Int? = nil, roomsCount: Int? = nil, maxAIAgentsCount: Int? = nil, aiAgentsCount: Int? = nil) {
        self.tenantId = tenantId
        self.tenantAlias = tenantAlias
        self.tenantDomain = tenantDomain
        self.storageSize = storageSize
        self.usedSize = usedSize
        self.maxRoomAdminsCount = maxRoomAdminsCount
        self.roomAdminCount = roomAdminCount
        self.maxUsers = maxUsers
        self.usersCount = usersCount
        self.maxRoomsCount = maxRoomsCount
        self.roomsCount = roomsCount
        self.maxAIAgentsCount = maxAIAgentsCount
        self.aiAgentsCount = aiAgentsCount
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case tenantId
        case tenantAlias
        case tenantDomain
        case storageSize
        case usedSize
        case maxRoomAdminsCount
        case roomAdminCount
        case maxUsers
        case usersCount
        case maxRoomsCount
        case roomsCount
        case maxAIAgentsCount
        case aiAgentsCount
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(tenantId, forKey: .tenantId)
        try container.encodeIfPresent(tenantAlias, forKey: .tenantAlias)
        try container.encodeIfPresent(tenantDomain, forKey: .tenantDomain)
        try container.encodeIfPresent(storageSize, forKey: .storageSize)
        try container.encodeIfPresent(usedSize, forKey: .usedSize)
        try container.encodeIfPresent(maxRoomAdminsCount, forKey: .maxRoomAdminsCount)
        try container.encodeIfPresent(roomAdminCount, forKey: .roomAdminCount)
        try container.encodeIfPresent(maxUsers, forKey: .maxUsers)
        try container.encodeIfPresent(usersCount, forKey: .usersCount)
        try container.encodeIfPresent(maxRoomsCount, forKey: .maxRoomsCount)
        try container.encodeIfPresent(roomsCount, forKey: .roomsCount)
        try container.encodeIfPresent(maxAIAgentsCount, forKey: .maxAIAgentsCount)
        try container.encodeIfPresent(aiAgentsCount, forKey: .aiAgentsCount)
    }
}

