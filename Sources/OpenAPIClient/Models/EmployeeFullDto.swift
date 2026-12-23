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

/** The full list of user parameters. */
public struct EmployeeFullDto: Sendable, Codable, Hashable {

    /** The user ID. */
    public var id: UUID?
    /** The HTML-encoded user's display name formatted according to the default format for the current culture. */
    public var displayName: String?
    /** The user avatar. */
    public var avatar: String?
    /** The user original size avatar. */
    public var avatarOriginal: String?
    /** The user maximum size avatar. */
    public var avatarMax: String?
    /** The user medium size avatar. */
    public var avatarMedium: String?
    /** The user small size avatar. */
    public var avatarSmall: String?
    /** The user profile URL. */
    public var profileUrl: String?
    /** Specifies if the user has an avatar or not. */
    public var hasAvatar: Bool?
    /** Specifies if the user is anonymous or not. */
    public var isAnonim: Bool?
    /** The user first name. */
    public var firstName: String?
    /** The user last name. */
    public var lastName: String?
    /** The user username. */
    public var userName: String?
    /** The user email. */
    public var email: String?
    /** The list of user contacts. Not returned to a User or a Guest for another account, as they have no access to  the contacts of the portal. */
    public var contacts: [Contact]?
    /** The user status. */
    public var status: EmployeeStatus?
    /** The user activation status. */
    public var activationStatus: EmployeeActivationStatus?
    /** The date when the user account was terminated. */
    public var terminated: ApiDateTime?
    /** The user department. */
    public var department: String?
    /** The list of user groups. Not returned to a User or a Guest for another account. */
    public var groups: [GroupSummaryDto]?
    /** The user location. Not returned to a User or a Guest for another account. */
    public var location: String?
    /** The user notes. Not returned to a User or a Guest for another account. */
    public var notes: String?
    /** Specifies if the user is an administrator or not. */
    public var isAdmin: Bool?
    /** Specifies if the user is a room administrator or not. */
    public var isRoomAdmin: Bool?
    /** Specifies if the LDAP settings are enabled for the user or not. */
    public var isLDAP: Bool?
    /** The list of the administrator modules. */
    public var listAdminModules: [String]?
    /** Specifies if the user is a portal owner or not. */
    public var isOwner: Bool?
    /** Specifies if the user is a portal visitor or not. */
    public var isVisitor: Bool?
    /** Specifies if the user is a portal collaborator or not. */
    public var isCollaborator: Bool?
    /** The user culture code. */
    public var cultureName: String?
    /** The user mobile phone number. Not returned to a User or a Guest for another account. */
    public var mobilePhone: String?
    /** The mobile phone activation status. For another account a User or a Guest always gets the default value,  as the phone itself is not returned to them. */
    public var mobilePhoneActivationStatus: MobilePhoneActivationStatus?
    /** Specifies if the SSO settings are enabled for the user or not. */
    public var isSSO: Bool?
    /** The user theme settings. */
    public var theme: DarkThemeSettingsType?
    /** The plugin theme drawn over `theme`, as the web client writes it: the plugin name and the key of one of its  themes joined by a colon. Only `GET api/2.0/people/@self` fills it. Null in other answers and when the account uses `theme` alone. */
    public var pluginTheme: String?
    /** The user quota limit. */
    public var quotaLimit: Int64?
    /** The portal used space of the user. */
    public var usedSpace: Double?
    /** Specifies if the user has access rights. */
    public var shared: Bool?
    /** Specifies if the user has a custom quota or not. */
    public var isCustomQuota: Bool?
    /** The spending limit on the AI services in force for this user - the personal one, or else the limit for every  user - with what the user spent against it. Null when no such limit applies to the user, when the portal has no  billing service, or when the caller is neither a DocSpace administrator nor the user; the limit of the portal as  a whole is not reflected here. The value, and the spending in particular, can lag by a few minutes. */
    public var aiServicesLimit: UserServiceLimitDto?
    /** The current login event ID. */
    public var loginEventId: Int?
    /** The auth cookie lifetime in seconds. */
    public var authCookieLifetime: Double?
    /** The user who created the current user. */
    public var createdBy: EmployeeDto?
    /** The user registration date. */
    public var registrationDate: ApiDateTime?
    /** Specifies if the user has a personal folder or not. */
    public var hasPersonalFolder: Bool?
    /** Indicates whether the user has enabled two-factor authentication (TFA) using an authentication app. */
    public var tfaAppEnabled: Bool?

    public init(id: UUID? = nil, displayName: String? = nil, avatar: String? = nil, avatarOriginal: String? = nil, avatarMax: String? = nil, avatarMedium: String? = nil, avatarSmall: String? = nil, profileUrl: String? = nil, hasAvatar: Bool? = nil, isAnonim: Bool? = nil, firstName: String? = nil, lastName: String? = nil, userName: String? = nil, email: String? = nil, contacts: [Contact]? = nil, status: EmployeeStatus? = nil, activationStatus: EmployeeActivationStatus? = nil, terminated: ApiDateTime? = nil, department: String? = nil, groups: [GroupSummaryDto]? = nil, location: String? = nil, notes: String? = nil, isAdmin: Bool? = nil, isRoomAdmin: Bool? = nil, isLDAP: Bool? = nil, listAdminModules: [String]? = nil, isOwner: Bool? = nil, isVisitor: Bool? = nil, isCollaborator: Bool? = nil, cultureName: String? = nil, mobilePhone: String? = nil, mobilePhoneActivationStatus: MobilePhoneActivationStatus? = nil, isSSO: Bool? = nil, theme: DarkThemeSettingsType? = nil, pluginTheme: String? = nil, quotaLimit: Int64? = nil, usedSpace: Double? = nil, shared: Bool? = nil, isCustomQuota: Bool? = nil, aiServicesLimit: UserServiceLimitDto? = nil, loginEventId: Int? = nil, authCookieLifetime: Double? = nil, createdBy: EmployeeDto? = nil, registrationDate: ApiDateTime? = nil, hasPersonalFolder: Bool? = nil, tfaAppEnabled: Bool? = nil) {
        self.id = id
        self.displayName = displayName
        self.avatar = avatar
        self.avatarOriginal = avatarOriginal
        self.avatarMax = avatarMax
        self.avatarMedium = avatarMedium
        self.avatarSmall = avatarSmall
        self.profileUrl = profileUrl
        self.hasAvatar = hasAvatar
        self.isAnonim = isAnonim
        self.firstName = firstName
        self.lastName = lastName
        self.userName = userName
        self.email = email
        self.contacts = contacts
        self.status = status
        self.activationStatus = activationStatus
        self.terminated = terminated
        self.department = department
        self.groups = groups
        self.location = location
        self.notes = notes
        self.isAdmin = isAdmin
        self.isRoomAdmin = isRoomAdmin
        self.isLDAP = isLDAP
        self.listAdminModules = listAdminModules
        self.isOwner = isOwner
        self.isVisitor = isVisitor
        self.isCollaborator = isCollaborator
        self.cultureName = cultureName
        self.mobilePhone = mobilePhone
        self.mobilePhoneActivationStatus = mobilePhoneActivationStatus
        self.isSSO = isSSO
        self.theme = theme
        self.pluginTheme = pluginTheme
        self.quotaLimit = quotaLimit
        self.usedSpace = usedSpace
        self.shared = shared
        self.isCustomQuota = isCustomQuota
        self.aiServicesLimit = aiServicesLimit
        self.loginEventId = loginEventId
        self.authCookieLifetime = authCookieLifetime
        self.createdBy = createdBy
        self.registrationDate = registrationDate
        self.hasPersonalFolder = hasPersonalFolder
        self.tfaAppEnabled = tfaAppEnabled
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case displayName
        case avatar
        case avatarOriginal
        case avatarMax
        case avatarMedium
        case avatarSmall
        case profileUrl
        case hasAvatar
        case isAnonim
        case firstName
        case lastName
        case userName
        case email
        case contacts
        case status
        case activationStatus
        case terminated
        case department
        case groups
        case location
        case notes
        case isAdmin
        case isRoomAdmin
        case isLDAP
        case listAdminModules
        case isOwner
        case isVisitor
        case isCollaborator
        case cultureName
        case mobilePhone
        case mobilePhoneActivationStatus
        case isSSO
        case theme
        case pluginTheme
        case quotaLimit
        case usedSpace
        case shared
        case isCustomQuota
        case aiServicesLimit
        case loginEventId
        case authCookieLifetime
        case createdBy
        case registrationDate
        case hasPersonalFolder
        case tfaAppEnabled
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encodeIfPresent(displayName, forKey: .displayName)
        try container.encodeIfPresent(avatar, forKey: .avatar)
        try container.encodeIfPresent(avatarOriginal, forKey: .avatarOriginal)
        try container.encodeIfPresent(avatarMax, forKey: .avatarMax)
        try container.encodeIfPresent(avatarMedium, forKey: .avatarMedium)
        try container.encodeIfPresent(avatarSmall, forKey: .avatarSmall)
        try container.encodeIfPresent(profileUrl, forKey: .profileUrl)
        try container.encodeIfPresent(hasAvatar, forKey: .hasAvatar)
        try container.encodeIfPresent(isAnonim, forKey: .isAnonim)
        try container.encodeIfPresent(firstName, forKey: .firstName)
        try container.encodeIfPresent(lastName, forKey: .lastName)
        try container.encodeIfPresent(userName, forKey: .userName)
        try container.encodeIfPresent(email, forKey: .email)
        try container.encodeIfPresent(contacts, forKey: .contacts)
        try container.encodeIfPresent(status, forKey: .status)
        try container.encodeIfPresent(activationStatus, forKey: .activationStatus)
        try container.encodeIfPresent(terminated, forKey: .terminated)
        try container.encodeIfPresent(department, forKey: .department)
        try container.encodeIfPresent(groups, forKey: .groups)
        try container.encodeIfPresent(location, forKey: .location)
        try container.encodeIfPresent(notes, forKey: .notes)
        try container.encodeIfPresent(isAdmin, forKey: .isAdmin)
        try container.encodeIfPresent(isRoomAdmin, forKey: .isRoomAdmin)
        try container.encodeIfPresent(isLDAP, forKey: .isLDAP)
        try container.encodeIfPresent(listAdminModules, forKey: .listAdminModules)
        try container.encodeIfPresent(isOwner, forKey: .isOwner)
        try container.encodeIfPresent(isVisitor, forKey: .isVisitor)
        try container.encodeIfPresent(isCollaborator, forKey: .isCollaborator)
        try container.encodeIfPresent(cultureName, forKey: .cultureName)
        try container.encodeIfPresent(mobilePhone, forKey: .mobilePhone)
        try container.encodeIfPresent(mobilePhoneActivationStatus, forKey: .mobilePhoneActivationStatus)
        try container.encodeIfPresent(isSSO, forKey: .isSSO)
        try container.encodeIfPresent(theme, forKey: .theme)
        try container.encodeIfPresent(pluginTheme, forKey: .pluginTheme)
        try container.encodeIfPresent(quotaLimit, forKey: .quotaLimit)
        try container.encodeIfPresent(usedSpace, forKey: .usedSpace)
        try container.encodeIfPresent(shared, forKey: .shared)
        try container.encodeIfPresent(isCustomQuota, forKey: .isCustomQuota)
        try container.encodeIfPresent(aiServicesLimit, forKey: .aiServicesLimit)
        try container.encodeIfPresent(loginEventId, forKey: .loginEventId)
        try container.encodeIfPresent(authCookieLifetime, forKey: .authCookieLifetime)
        try container.encodeIfPresent(createdBy, forKey: .createdBy)
        try container.encodeIfPresent(registrationDate, forKey: .registrationDate)
        try container.encodeIfPresent(hasPersonalFolder, forKey: .hasPersonalFolder)
        try container.encodeIfPresent(tfaAppEnabled, forKey: .tfaAppEnabled)
    }
}


@available(iOS 13, tvOS 13, watchOS 6, macOS 10.15, *)
extension EmployeeFullDto: Identifiable {}
