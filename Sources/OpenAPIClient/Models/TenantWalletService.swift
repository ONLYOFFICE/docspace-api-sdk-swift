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

/** [-19 - AdminYear, -18 - AISearch, -16 - DocsCloudDevPack, -15 - DocsCloud, -14 - Admin, -13 - AITools, -12 - Backup, -11 - Storage] */
public enum TenantWalletService: Int, Sendable, Codable, CaseIterable {
    case AdminYear = -19
    case AISearch = -18
    case DocsCloudDevPack = -16
    case DocsCloud = -15
    case Admin = -14
    case AITools = -13
    case Backup = -12
    case Storage = -11
}
