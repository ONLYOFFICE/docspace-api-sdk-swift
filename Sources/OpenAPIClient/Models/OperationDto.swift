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

/** One movement on the portal wallet or its bonus balance: what it was for, who caused it, and how much money it moved. */
public struct OperationDto: Sendable, Codable, Hashable {

    /** When the movement was booked, in the portal time zone - the same zone the `startDate` and `endDate`  filters are read in, so the two do line up here. */
    public var date: ApiDateTime?
    /** The wallet service the movement belongs to, by its stable key. It is what the `serviceName` filter  matches on, and it is empty for a movement that belongs to no service, such as a top-up. */
    public var service: String?
    /** A one-line summary of the movement in the portal language, already composed from the service and the  quantity - meant to be printed as it is rather than parsed. */
    public var description: String?
    /** The longer explanation of the same movement, where the service recorded one. It is empty for a movement  that has nothing to add to `description`. */
    public var details: String?
    /** What `quantity` counts for this service, in the portal language. AI consumption is reported in tokens  here rather than in the AI credits the service is sold in. */
    public var serviceUnit: String?
    /** How many units the movement covers, in the unit named by `serviceUnit`. It is `0` for a movement that  moves money without consuming a service. */
    public var quantity: Int?
    /** The currency `credit` and `debit` are expressed in, as a three-letter ISO 4217 code. It is the accounting  currency of the wallet, which need not be the currency the subscription is priced in. */
    public var currency: String?
    /** The whole amount that came in - a top-up or a bonus credit. It is `0` on a movement that only took  money out, so the pair of `credit` and `debit` is what shows which way the money went; the `credit` and `debit`  filters of the operation select the two directions by exactly this. `sources` gives the part on the bonus. */
    public var credit: Double?
    /** The whole amount that went out - from the wallet money and the bonus together, an expired bonus, or wallet  money refunded to the customer - and `0` on a movement that put money in. `sources` gives the part on the bonus. */
    public var debit: Double?
    /** Whether the AI operation ran on the portal's own provider key. */
    public var byok: Bool?
    /** The AI provider that ran the operation; `null` when it was not recorded. */
    public var provider: String?
    /** What the AI provider charged for the whole `quantity` of an AI tools or AI search charge, as the billing  service recorded it - the provider's side of the same operation `debit` bills the portal for. It is `null`  on any other movement, and on an AI charge recorded without a provider cost. */
    public var cost: Double?
    /** Who caused the movement, as the billing service records them - an internal name, which is what the  `participantName` filter matches on. Show `participantDisplayName` instead. */
    public var participantName: String?
    /** The same person as their portal display name. It falls back to `participantName` when the name belongs to  no portal account, so it is never empty while `participantName` is filled. */
    public var participantDisplayName: String?
    /** What kind of thing an AI operation was run on - an agent, a file, a folder, a room or a form. It is empty  on any movement that is not an AI charge. */
    public var sourceType: String?
    /** The title that thing had when the operation ran, kept as recorded, so it does not follow a later rename.  Empty under the same conditions as `sourceType`. */
    public var sourceTitle: String?
    /** The identifier of that thing, to look it up in the module it belongs to. Empty under the same conditions  as `sourceType`. */
    public var sourceId: String?
    /** The tokens an AI operation consumed, broken down by kind - prompt, completion, cache reads and writes,  reasoning, images. It is `null` on any movement that is not an AI charge, and on an AI charge the billing  service recorded without token counts. */
    public var tokenUsage: OperationTokenUsageDto?
    /** Which sub-accounts of the portal the amount was taken from or put on, and how much fell on each - one charge  may be paid partly from the bonuses and partly from the money paid into the wallet. It is `null` on a movement  the accounting service reported without the split. */
    public var sources: [OperationSourceDto]?
    /** What kind of movement this is - a payment, a charge, a refund, a correction, a bonus credit or a bonus  expiration. It is what the `type` filter matches on, and `Unknown` covers a movement the billing service reported under a kind this build does not  recognise. */
    public var type: OperationType?

    public init(date: ApiDateTime? = nil, service: String? = nil, description: String? = nil, details: String? = nil, serviceUnit: String? = nil, quantity: Int? = nil, currency: String? = nil, credit: Double? = nil, debit: Double? = nil, byok: Bool? = nil, provider: String? = nil, cost: Double? = nil, participantName: String? = nil, participantDisplayName: String? = nil, sourceType: String? = nil, sourceTitle: String? = nil, sourceId: String? = nil, tokenUsage: OperationTokenUsageDto? = nil, sources: [OperationSourceDto]? = nil, type: OperationType? = nil) {
        self.date = date
        self.service = service
        self.description = description
        self.details = details
        self.serviceUnit = serviceUnit
        self.quantity = quantity
        self.currency = currency
        self.credit = credit
        self.debit = debit
        self.byok = byok
        self.provider = provider
        self.cost = cost
        self.participantName = participantName
        self.participantDisplayName = participantDisplayName
        self.sourceType = sourceType
        self.sourceTitle = sourceTitle
        self.sourceId = sourceId
        self.tokenUsage = tokenUsage
        self.sources = sources
        self.type = type
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case date
        case service
        case description
        case details
        case serviceUnit
        case quantity
        case currency
        case credit
        case debit
        case byok
        case provider
        case cost
        case participantName
        case participantDisplayName
        case sourceType
        case sourceTitle
        case sourceId
        case tokenUsage
        case sources
        case type
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(date, forKey: .date)
        try container.encodeIfPresent(service, forKey: .service)
        try container.encodeIfPresent(description, forKey: .description)
        try container.encodeIfPresent(details, forKey: .details)
        try container.encodeIfPresent(serviceUnit, forKey: .serviceUnit)
        try container.encodeIfPresent(quantity, forKey: .quantity)
        try container.encodeIfPresent(currency, forKey: .currency)
        try container.encodeIfPresent(credit, forKey: .credit)
        try container.encodeIfPresent(debit, forKey: .debit)
        try container.encodeIfPresent(byok, forKey: .byok)
        try container.encodeIfPresent(provider, forKey: .provider)
        try container.encodeIfPresent(cost, forKey: .cost)
        try container.encodeIfPresent(participantName, forKey: .participantName)
        try container.encodeIfPresent(participantDisplayName, forKey: .participantDisplayName)
        try container.encodeIfPresent(sourceType, forKey: .sourceType)
        try container.encodeIfPresent(sourceTitle, forKey: .sourceTitle)
        try container.encodeIfPresent(sourceId, forKey: .sourceId)
        try container.encodeIfPresent(tokenUsage, forKey: .tokenUsage)
        try container.encodeIfPresent(sources, forKey: .sources)
        try container.encodeIfPresent(type, forKey: .type)
    }
}

