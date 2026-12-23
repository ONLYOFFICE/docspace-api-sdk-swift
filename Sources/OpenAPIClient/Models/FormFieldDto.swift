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

/** One field of a PDF form, described the way `POST api/2.0/docs/fillForm` takes its value. */
public struct FormFieldDto: Sendable, Codable, Hashable {

    /** The key the form author gave the field: the key of its value in the `fields` of a fill. */
    public var key: String?
    /** What kind of field it is, which decides what value it takes. */
    public var type: FormFieldType
    /** True when a fill can set the field; false for a picture, a signature, a button, a kind the portal does not know,  a field that a PDF from another editor marks read-only, and a field with a blank key. */
    public var fillable: Bool?
    /** The role the field belongs to; null for a field of no role and for every field of a PDF without the ONLYOFFICE  form layer. */
    public var role: String?
    /** True when the field is the caller's to fill: the form is filled without assigned roles, or the field belongs to  the caller's role whose turn it is. With no turn of the caller's roles, a field of any of them. */
    public var mine: Bool?
    /** True when a submission needs a value in the field. */
    public var _required: Bool
    /** The hint the form author wrote for the field, which tells what to enter; null when there is none. */
    public var tip: String?
    /** The text an empty field shows; null when there is none. */
    public var placeholder: String?
    /** The names a list or a group of radio buttons offers, one of which is the value; null for other kinds. A PDF  without the ONLYOFFICE form layer lists every item it stores, which may include the hint an empty list shows. */
    public var options: [String]?
    /** The display format of a date field, such as `dd.MM.yyyy`; null for other kinds. */
    public var format: String?
    /** The most characters a text field takes; null when it has no limit. */
    public var maxLength: Int?
    /** The number of parts of a field made of several parts, whose value is the parts joined by dots; null for other  kinds. */
    public var parts: Int?
    /** The value the field holds now: text as shown, a date in its display format, `true` or `false` for a check box,  the chosen name for a list or radio buttons. Null when the field is empty, for a picture or a signature, and for  every field when the caller may not copy the file or its room puts a watermark on it. */
    public var value: String?

    public init(key: String?, type: FormFieldType, fillable: Bool? = nil, role: String? = nil, mine: Bool? = nil, _required: Bool, tip: String? = nil, placeholder: String? = nil, options: [String]? = nil, format: String? = nil, maxLength: Int? = nil, parts: Int? = nil, value: String? = nil) {
        self.key = key
        self.type = type
        self.fillable = fillable
        self.role = role
        self.mine = mine
        self._required = _required
        self.tip = tip
        self.placeholder = placeholder
        self.options = options
        self.format = format
        self.maxLength = maxLength
        self.parts = parts
        self.value = value
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case key
        case type
        case fillable
        case role
        case mine
        case _required = "required"
        case tip
        case placeholder
        case options
        case format
        case maxLength
        case parts
        case value
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(key, forKey: .key)
        try container.encode(type, forKey: .type)
        try container.encodeIfPresent(fillable, forKey: .fillable)
        try container.encodeIfPresent(role, forKey: .role)
        try container.encodeIfPresent(mine, forKey: .mine)
        try container.encode(_required, forKey: ._required)
        try container.encodeIfPresent(tip, forKey: .tip)
        try container.encodeIfPresent(placeholder, forKey: .placeholder)
        try container.encodeIfPresent(options, forKey: .options)
        try container.encodeIfPresent(format, forKey: .format)
        try container.encodeIfPresent(maxLength, forKey: .maxLength)
        try container.encodeIfPresent(parts, forKey: .parts)
        try container.encodeIfPresent(value, forKey: .value)
    }
}

