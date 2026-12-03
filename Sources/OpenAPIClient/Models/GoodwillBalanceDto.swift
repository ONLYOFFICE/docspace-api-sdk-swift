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

/** The bonus balance of the portal - the bonus money credited to it, which the accounting service holds on a goodwill  account of its own rather than on the wallet - with the bonus credits not spent in full. The amount of a  sub-account may still include a credit that has ended, until the accounting service writes it off. */
public struct GoodwillBalanceDto: Sendable, Codable, Hashable {

    /** The account number. */
    public var accountNumber: Int?
    /** The sub-account number. */
    public var subAccountNumber: Int?
    /** The account name. */
    public var accountName: String?
    /** The account currency. */
    public var accountCurrency: String?
    /** A list of sub-accounts. */
    public var subAccounts: [SubAccountDto]?
    /** The most recent credit transaction applied to the account. */
    public var lastCredit: TransactionInfoDto?
    /** The bonus credits not spent in full, in the order they are spent. A credit may stay here after its `expiresAt`  until the accounting service writes it off, and is no longer spent then. An empty list means no bonus is left;  null means the accounting service sent no list of credits, and only the sub-account amounts are known. */
    public var lots: [GoodwillLotDto]?

    public init(accountNumber: Int? = nil, subAccountNumber: Int? = nil, accountName: String? = nil, accountCurrency: String? = nil, subAccounts: [SubAccountDto]? = nil, lastCredit: TransactionInfoDto? = nil, lots: [GoodwillLotDto]? = nil) {
        self.accountNumber = accountNumber
        self.subAccountNumber = subAccountNumber
        self.accountName = accountName
        self.accountCurrency = accountCurrency
        self.subAccounts = subAccounts
        self.lastCredit = lastCredit
        self.lots = lots
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case accountNumber
        case subAccountNumber
        case accountName
        case accountCurrency
        case subAccounts
        case lastCredit
        case lots
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(accountNumber, forKey: .accountNumber)
        try container.encodeIfPresent(subAccountNumber, forKey: .subAccountNumber)
        try container.encodeIfPresent(accountName, forKey: .accountName)
        try container.encodeIfPresent(accountCurrency, forKey: .accountCurrency)
        try container.encodeIfPresent(subAccounts, forKey: .subAccounts)
        try container.encodeIfPresent(lastCredit, forKey: .lastCredit)
        try container.encodeIfPresent(lots, forKey: .lots)
    }
}

