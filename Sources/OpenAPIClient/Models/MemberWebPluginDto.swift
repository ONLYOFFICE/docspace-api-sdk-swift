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

/** A member's personal web plugin as an administrator sees it, with the type of the member who installed it. It  carries no `settings`: those belong to the member. */
public struct MemberWebPluginDto: Sendable, Codable, Hashable {

    /** The plugin's manifest name, which is what the other operations of this group address it by; the operations  on a member's plugin take the member's `createBy.id` with it. A name is unique among the installation-wide  and portal plugins and among the personal plugins of one member: an installation-wide plugin wins the name  over a portal one, and a portal plugin over a member's personal one. */
    public var name: String
    /** The plugin's own version from its manifest. It is part of the `hash` of `url`, and  `PUT api/2.0/settings/webplugins/{name}/refresh` compares it to find a plugin replaced in storage. */
    public var version: String
    /** The oldest portal version the plugin declares it works with. It is a claim from the manifest and is not  enforced, so a plugin can be loaded on an older portal and simply misbehave; compare it with the `version`  of `GET api/2.0/settings`. */
    public var minDocSpaceVersion: String?
    /** The plugin's description from its manifest, in the language the manifest was written in. The translations  of it are in `descriptionLocale`. */
    public var description: String
    /** The licence the plugin is published under, as its manifest states it. Nothing checks it. */
    public var license: String
    /** Who wrote the plugin, as its manifest states it - not the portal member who uploaded it, who is  `createBy`. */
    public var author: String
    /** The plugin's own page, for a person to read more about it. It is an http or https address, left out when the  manifest names none or an address of another kind. */
    public var homePage: String
    /** The global the plugin registers itself under in the browser once its script has run, which is how a  client reaches it. It is distinct from `name`, the identifier the portal uses. */
    public var pluginName: String
    /** Which parts of the interface the plugin hooks into, as one comma-separated string rather than a list. */
    public var scopes: String
    /** The plugin's icon, as a path inside the `assets` folder of the package. Resolve it against `assets/` in the  directory `url` points into. It is left out when the manifest names none or anything but a plain path inside  the package. */
    public var image: String
    /** The portal member who uploaded the plugin, and for a personal plugin the member who owns it. For a plugin that  ships with the installation it is an empty profile, since no member put it there. */
    public var createBy: EmployeeDto
    /** When the plugin was uploaded. It stays at its zero value for a plugin that ships with the installation. */
    public var createOn: Date
    /** Whether the plugin is switched on. It is the state this portal stored, so an installation-wide plugin can be on  for one portal and off for another; for a personal plugin it is the state stored for its owner, by the owner or  by an administrator. */
    public var enabled: Bool
    /** Whether the plugin is installation-wide and serves every portal of the installation, whether it ships with  the installation or a self-hosted installation uploaded it with `system`. */
    public var system: Bool
    /** Whether the plugin is a member's personal plugin rather than a portal or installation-wide one. Its owner  addresses it with `personal=true`. */
    public var personal: Bool
    /** The address of the plugin's script, which a client loads to run it. It ends in a `hash` query built from the  upload time and `version`, so it changes with every upload and every new version, and a browser never runs a  copy cached from an earlier one; a plugin whose manifest carries no upload time takes it from `version` alone,  and one with neither has no `hash`.  The files of a personal plugin are served to its owner only. */
    public var url: String
    /** The absolute address of the plugin's stylesheet, empty for a plugin that ships none. */
    public var cssUrl: String
    /** The domains the plugin's manifest declares for the Content Security Policy, comma-separated as the manifest  lists them, and an empty string for a plugin that declares none. */
    public var cspDomains: String
    /** The plugin's name translated, keyed by culture name. A culture that is missing falls back to `name`, and  the whole map is empty for a plugin that ships no translations. */
    public var nameLocale: [String: String]?
    /** The plugin's description translated, keyed the same way as `nameLocale` and falling back to  `description`. */
    public var descriptionLocale: [String: String]?
    /** How the script at `url` is to be loaded - as an ES module or as a classic script. It is empty for a  plugin whose manifest does not say, which a client treats as a classic script. */
    public var runtime: String?
    /** The type of the member in `createBy`, as of the request, and guest for a member who has been deleted. The  portal owner is a DocSpace admin here; `createByIsOwner` tells the owner apart. */
    public var createByType: EmployeeType
    /** Whether the member in `createBy` is the portal owner: true for the owner's own personal plugins, false for  every other member's, DocSpace admins included. */
    public var createByIsOwner: Bool

    public init(name: String, version: String, minDocSpaceVersion: String? = nil, description: String, license: String, author: String, homePage: String, pluginName: String, scopes: String, image: String, createBy: EmployeeDto, createOn: Date, enabled: Bool, system: Bool, personal: Bool, url: String, cssUrl: String, cspDomains: String, nameLocale: [String: String]? = nil, descriptionLocale: [String: String]? = nil, runtime: String? = nil, createByType: EmployeeType, createByIsOwner: Bool) {
        self.name = name
        self.version = version
        self.minDocSpaceVersion = minDocSpaceVersion
        self.description = description
        self.license = license
        self.author = author
        self.homePage = homePage
        self.pluginName = pluginName
        self.scopes = scopes
        self.image = image
        self.createBy = createBy
        self.createOn = createOn
        self.enabled = enabled
        self.system = system
        self.personal = personal
        self.url = url
        self.cssUrl = cssUrl
        self.cspDomains = cspDomains
        self.nameLocale = nameLocale
        self.descriptionLocale = descriptionLocale
        self.runtime = runtime
        self.createByType = createByType
        self.createByIsOwner = createByIsOwner
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case version
        case minDocSpaceVersion
        case description
        case license
        case author
        case homePage
        case pluginName
        case scopes
        case image
        case createBy
        case createOn
        case enabled
        case system
        case personal
        case url
        case cssUrl
        case cspDomains
        case nameLocale
        case descriptionLocale
        case runtime
        case createByType
        case createByIsOwner
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(version, forKey: .version)
        try container.encodeIfPresent(minDocSpaceVersion, forKey: .minDocSpaceVersion)
        try container.encode(description, forKey: .description)
        try container.encode(license, forKey: .license)
        try container.encode(author, forKey: .author)
        try container.encode(homePage, forKey: .homePage)
        try container.encode(pluginName, forKey: .pluginName)
        try container.encode(scopes, forKey: .scopes)
        try container.encode(image, forKey: .image)
        try container.encode(createBy, forKey: .createBy)
        try container.encode(createOn, forKey: .createOn)
        try container.encode(enabled, forKey: .enabled)
        try container.encode(system, forKey: .system)
        try container.encode(personal, forKey: .personal)
        try container.encode(url, forKey: .url)
        try container.encode(cssUrl, forKey: .cssUrl)
        try container.encode(cspDomains, forKey: .cspDomains)
        try container.encodeIfPresent(nameLocale, forKey: .nameLocale)
        try container.encodeIfPresent(descriptionLocale, forKey: .descriptionLocale)
        try container.encodeIfPresent(runtime, forKey: .runtime)
        try container.encode(createByType, forKey: .createByType)
        try container.encode(createByIsOwner, forKey: .createByIsOwner)
    }
}

