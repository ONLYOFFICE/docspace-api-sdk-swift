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

/** The fields of a PDF form, and whether the caller can fill it now. */
public struct FormFieldsDto: Sendable, Codable, Hashable {

    /** The roles of the form assigned to the caller in a virtual data room, whatever their turn. Empty when the form  has roles and none is the caller's; null when the form is filled without assigned roles, so every field is the  caller's. */
    public var yourRoles: [String]?
    /** True when `POST api/2.0/docs/fillForm` without `submit` would accept this form from the caller now; false when it  would refuse it, for example when the caller has no right to fill it, another role has the turn, the filling is  stopped or done, the form is locked or open in the editor, or the form is a PDF from another editor whose roles the  fill cannot tell apart. */
    public var canFill: Bool
    /** The fields in the order the form lays them out; empty for a PDF without form fields. */
    public var fields: [FormFieldDto]?

    public init(yourRoles: [String]? = nil, canFill: Bool, fields: [FormFieldDto]?) {
        self.yourRoles = yourRoles
        self.canFill = canFill
        self.fields = fields
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case yourRoles
        case canFill
        case fields
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(yourRoles, forKey: .yourRoles)
        try container.encode(canFill, forKey: .canFill)
        try container.encode(fields, forKey: .fields)
    }
}

