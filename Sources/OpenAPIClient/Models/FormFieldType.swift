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

/** [0 - Other, 1 - Text, 2 - Complex, 3 - Check box, 4 - Radio button, 5 - Combo box, 6 - Drop-down list, 7 - Date, 8 - Picture, 9 - Signature] */
public enum FormFieldType: Int, Sendable, Codable, CaseIterable {
    case Other = 0
    case Text = 1
    case Complex = 2
    case CheckBox = 3
    case RadioButton = 4
    case ComboBox = 5
    case DropDown = 6
    case Date = 7
    case Picture = 8
    case Signature = 9
}
