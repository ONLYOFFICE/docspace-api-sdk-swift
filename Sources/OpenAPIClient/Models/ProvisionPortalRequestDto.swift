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

/** The request parameters for provisioning a portal with an OAuth provider. */
public struct ProvisionPortalRequestDto: Sendable, Codable, Hashable {

    public static let affiliateIdRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    public static let partnerIdRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    public static let firstNameRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    public static let emailRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    public static let languageRule = StringRule(minLength: 0, maxLength: 7, pattern: nil)
    public static let lastNameRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    public static let moduleRule = StringRule(minLength: 0, maxLength: 38, pattern: nil)
    public static let passwordRule = StringRule(minLength: 0, maxLength: 30, pattern: nil)
    public static let phoneRule = StringRule(minLength: 0, maxLength: 32, pattern: nil)
    public static let regionRule = StringRule(minLength: 0, maxLength: 20, pattern: nil)
    public static let timeZoneNameRule = StringRule(minLength: 0, maxLength: 255, pattern: nil)
    /** The portal name. */
    public var portalName: String?
    /** The tenant ID. */
    public var tenantId: Int?
    /** The affiliate ID. */
    public var affiliateId: String?
    /** The partner ID. */
    public var partnerId: String?
    /** The portal campaign. */
    public var campaign: String?
    /** The first name of the portal owner. */
    public var firstName: String?
    /** The email address of the portal owner. */
    public var email: String?
    /** The tenant industry. */
    public var industry: Int?
    /** The portal language. */
    public var language: String?
    /** The last name of the portal owner. */
    public var lastName: String?
    /** The name for the storage module to be configured. */
    public var module: String?
    /** The password of the portal owner. */
    public var password: String?
    /** The password hash. */
    public var passwordHash: String?
    /** The phone numberr of the portal owner. */
    public var phone: String?
    /** The user's response to the CAPTCHA challenge. */
    public var recaptchaResponse: String?
    /** The type of CAPTCHA validation used. */
    public var recaptchaType: RecaptchaType?
    /** The portal region. */
    public var region: String?
    /** The portal AWS region. */
    public var awsRegion: String?
    /** The tenant status. */
    public var status: TenantStatus?
    /** Specifies whether to send the welcome email to the user or not. */
    public var skipWelcome: Bool?
    /** The portal time zone name. */
    public var timeZoneName: String?
    /** Specifies if the ONLYOFFICE newsletter is allowed or not. */
    public var spam: Bool?
    /** Specifies if the calls are available for the current tenant or not. */
    public var calls: Bool?
    /** The application key. */
    public var appKey: String?
    /** Specifies whether the access to the space management is limited or not. */
    public var limitedAccessSpace: Bool?
    /** The serialized third party profile. */
    public var thirdPartyProfile: String?
    /** The type of authentication provider (e.g., internal, Google, Azure). */
    public var provider: String?
    /** The access token used for authentication with external providers. */
    public var accessToken: String?
    /** The authorization code used for obtaining OAuth tokens. */
    public var codeOAuth: String?
    /** The OAuth provider configuration. */
    public var provisionProvider: ProvisionProviderDto

    public init(portalName: String? = nil, tenantId: Int? = nil, affiliateId: String? = nil, partnerId: String? = nil, campaign: String? = nil, firstName: String? = nil, email: String? = nil, industry: Int? = nil, language: String? = nil, lastName: String? = nil, module: String? = nil, password: String? = nil, passwordHash: String? = nil, phone: String? = nil, recaptchaResponse: String? = nil, recaptchaType: RecaptchaType? = nil, region: String? = nil, awsRegion: String? = nil, status: TenantStatus? = nil, skipWelcome: Bool? = nil, timeZoneName: String? = nil, spam: Bool? = nil, calls: Bool? = nil, appKey: String? = nil, limitedAccessSpace: Bool? = nil, thirdPartyProfile: String? = nil, provider: String? = nil, accessToken: String? = nil, codeOAuth: String? = nil, provisionProvider: ProvisionProviderDto) {
        self.portalName = portalName
        self.tenantId = tenantId
        self.affiliateId = affiliateId
        self.partnerId = partnerId
        self.campaign = campaign
        self.firstName = firstName
        self.email = email
        self.industry = industry
        self.language = language
        self.lastName = lastName
        self.module = module
        self.password = password
        self.passwordHash = passwordHash
        self.phone = phone
        self.recaptchaResponse = recaptchaResponse
        self.recaptchaType = recaptchaType
        self.region = region
        self.awsRegion = awsRegion
        self.status = status
        self.skipWelcome = skipWelcome
        self.timeZoneName = timeZoneName
        self.spam = spam
        self.calls = calls
        self.appKey = appKey
        self.limitedAccessSpace = limitedAccessSpace
        self.thirdPartyProfile = thirdPartyProfile
        self.provider = provider
        self.accessToken = accessToken
        self.codeOAuth = codeOAuth
        self.provisionProvider = provisionProvider
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case portalName
        case tenantId
        case affiliateId
        case partnerId
        case campaign
        case firstName
        case email
        case industry
        case language
        case lastName
        case module
        case password
        case passwordHash
        case phone
        case recaptchaResponse
        case recaptchaType
        case region
        case awsRegion
        case status
        case skipWelcome
        case timeZoneName
        case spam
        case calls
        case appKey
        case limitedAccessSpace
        case thirdPartyProfile
        case provider
        case accessToken
        case codeOAuth
        case provisionProvider
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(portalName, forKey: .portalName)
        try container.encodeIfPresent(tenantId, forKey: .tenantId)
        try container.encodeIfPresent(affiliateId, forKey: .affiliateId)
        try container.encodeIfPresent(partnerId, forKey: .partnerId)
        try container.encodeIfPresent(campaign, forKey: .campaign)
        try container.encodeIfPresent(firstName, forKey: .firstName)
        try container.encodeIfPresent(email, forKey: .email)
        try container.encodeIfPresent(industry, forKey: .industry)
        try container.encodeIfPresent(language, forKey: .language)
        try container.encodeIfPresent(lastName, forKey: .lastName)
        try container.encodeIfPresent(module, forKey: .module)
        try container.encodeIfPresent(password, forKey: .password)
        try container.encodeIfPresent(passwordHash, forKey: .passwordHash)
        try container.encodeIfPresent(phone, forKey: .phone)
        try container.encodeIfPresent(recaptchaResponse, forKey: .recaptchaResponse)
        try container.encodeIfPresent(recaptchaType, forKey: .recaptchaType)
        try container.encodeIfPresent(region, forKey: .region)
        try container.encodeIfPresent(awsRegion, forKey: .awsRegion)
        try container.encodeIfPresent(status, forKey: .status)
        try container.encodeIfPresent(skipWelcome, forKey: .skipWelcome)
        try container.encodeIfPresent(timeZoneName, forKey: .timeZoneName)
        try container.encodeIfPresent(spam, forKey: .spam)
        try container.encodeIfPresent(calls, forKey: .calls)
        try container.encodeIfPresent(appKey, forKey: .appKey)
        try container.encodeIfPresent(limitedAccessSpace, forKey: .limitedAccessSpace)
        try container.encodeIfPresent(thirdPartyProfile, forKey: .thirdPartyProfile)
        try container.encodeIfPresent(provider, forKey: .provider)
        try container.encodeIfPresent(accessToken, forKey: .accessToken)
        try container.encodeIfPresent(codeOAuth, forKey: .codeOAuth)
        try container.encode(provisionProvider, forKey: .provisionProvider)
    }
}

