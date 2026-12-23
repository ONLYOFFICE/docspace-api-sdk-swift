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

/** Tenant information response */
public struct TenantResponseDto: Sendable, Codable, Hashable {

    /** Gets the date and time when the tenant was created, in UTC. */
    public var created: Date
    /** Gets the tenant domain name. */
    public var domain: String?
    /** Gets or initializes the custom domain name that is mapped to this tenant. */
    public var mappedDomain: String?
    /** Gets or initializes the region where the tenant is hosted. */
    public var hostedRegion: String?
    /** Gets the industry type associated with the tenant.  Represents the business or organizational sector that the tenant operates in. */
    public var industry: TenantIndustry
    /** Gets the language code of the tenant. */
    public var language: String?
    /** Gets or sets the name of the tenant. */
    public var name: String?
    /** Gets the unique identifier of the tenant owner. */
    public var ownerId: UUID
    /** Gets or sets the unique identifier for the payment associated with the tenant. */
    public var paymentId: String?
    /** Gets or initializes the identifier of the partner associated with the tenant. */
    public var partnerId: String?
    /** Gets the portal alias name used to identify and access the tenant.  This is the subdomain or unique identifier portion of the portal URL. */
    public var portalName: String?
    /** Gets the tenant status. */
    public var status: String?
    /** Gets the unique identifier of the tenant. */
    public var tenantId: Int
    /** Gets or initializes the IANA time zone identifier for the tenant. */
    public var timeZoneId: String?
    /** Gets the display name of the tenant's time zone. */
    public var timeZoneName: String?
    /** Gets or sets the quota usage information for the tenant.  Contains details about storage, paid users, guests, rooms, AI rooms, and their respective limits.  Filled only when `portal/get` is called with `statistics` set to true; missing otherwise. */
    public var quotaUsage: QuotaUsageDto?
    /** Gets the custom quota value for the tenant in bytes.  Returns -1 if the quota is unlimited (when MaxTotalSize is long.MaxValue).  Returns the custom quota if it's enabled and less than or equal to the tariff's maximum total size.  Otherwise, returns the tariff's maximum total size. */
    public var customQuota: Int64
    /** Gets or initializes the tenant owner information.  Filled only when `portal/get` is called with `statistics` set to true; missing otherwise.  Also missing if the account of the owner is not found. */
    public var owner: TenantOwnerDto?
    /** Gets or initializes the wizard settings for the tenant.  Contains the completion status of the setup wizard and its date.  Filled only when `portal/get` is called with `statistics` set to true; missing otherwise. */
    public var wizardSettings: TenantWizardSettingsDto?

    public init(created: Date, domain: String?, mappedDomain: String? = nil, hostedRegion: String? = nil, industry: TenantIndustry, language: String?, name: String?, ownerId: UUID, paymentId: String? = nil, partnerId: String? = nil, portalName: String?, status: String?, tenantId: Int, timeZoneId: String?, timeZoneName: String?, quotaUsage: QuotaUsageDto? = nil, customQuota: Int64, owner: TenantOwnerDto? = nil, wizardSettings: TenantWizardSettingsDto? = nil) {
        self.created = created
        self.domain = domain
        self.mappedDomain = mappedDomain
        self.hostedRegion = hostedRegion
        self.industry = industry
        self.language = language
        self.name = name
        self.ownerId = ownerId
        self.paymentId = paymentId
        self.partnerId = partnerId
        self.portalName = portalName
        self.status = status
        self.tenantId = tenantId
        self.timeZoneId = timeZoneId
        self.timeZoneName = timeZoneName
        self.quotaUsage = quotaUsage
        self.customQuota = customQuota
        self.owner = owner
        self.wizardSettings = wizardSettings
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case created
        case domain
        case mappedDomain
        case hostedRegion
        case industry
        case language
        case name
        case ownerId
        case paymentId
        case partnerId
        case portalName
        case status
        case tenantId
        case timeZoneId
        case timeZoneName
        case quotaUsage
        case customQuota
        case owner
        case wizardSettings
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(created, forKey: .created)
        try container.encode(domain, forKey: .domain)
        try container.encodeIfPresent(mappedDomain, forKey: .mappedDomain)
        try container.encodeIfPresent(hostedRegion, forKey: .hostedRegion)
        try container.encode(industry, forKey: .industry)
        try container.encode(language, forKey: .language)
        try container.encode(name, forKey: .name)
        try container.encode(ownerId, forKey: .ownerId)
        try container.encodeIfPresent(paymentId, forKey: .paymentId)
        try container.encodeIfPresent(partnerId, forKey: .partnerId)
        try container.encode(portalName, forKey: .portalName)
        try container.encode(status, forKey: .status)
        try container.encode(tenantId, forKey: .tenantId)
        try container.encode(timeZoneId, forKey: .timeZoneId)
        try container.encode(timeZoneName, forKey: .timeZoneName)
        try container.encodeIfPresent(quotaUsage, forKey: .quotaUsage)
        try container.encode(customQuota, forKey: .customQuota)
        try container.encodeIfPresent(owner, forKey: .owner)
        try container.encodeIfPresent(wizardSettings, forKey: .wizardSettings)
    }
}

