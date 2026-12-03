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

open class PortalQuotaApi {

    /**
     Get the portal quota
     
     See also:
     REST API Reference for getPortalQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-quota/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantQuotaWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalQuota(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantQuotaWrapper {
        return try await getPortalQuotaWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the portal quota
     
     See also:
     REST API Reference for getPortalQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-quota/
     
     - GET /api/2.0/portal/quota
     - Returns the quota of the portal, which is the allowance its tariff gives. It has the limits on users, paid  users, rooms, total size, and file size, and the features. Requires the EditPortalSettings permission, which  the portal owner and DocSpace admins have. Other callers get 403. The call is read-only and also works while  the portal is unpaid. Sizes are in bytes. A free or trial quota has no price. The quota shows what the portal  may use, not what it uses. The usage comes from `GET api/2.0/portal/usedspace` and  `GET api/2.0/portal/userscount`. To list the quotas the portal can switch to, use  `GET api/2.0/portal/payment/quotas`. To read the billing state, use `GET api/2.0/portal/tariff`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantQuotaWrapper> 
     */
    open class func getPortalQuotaWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantQuotaWrapper> {
        let localVariablePath = "/api/2.0/portal/quota"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantQuotaWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the portal tariff
     
     See also:
     REST API Reference for getPortalTariff Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-tariff/
     - parameter refresh: (query) Whether the tariff is re-read from the billing system instead of the portal cache. The remote read is slower,  so ask for it right after a payment and leave it off for ordinary page loads. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TariffWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalTariff(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TariffWrapper {
        return try await getPortalTariffWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the portal tariff
     
     See also:
     REST API Reference for getPortalTariff Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-tariff/
     
     - GET /api/2.0/portal/tariff
     - Returns the tariff of the portal, with its state, the end of the current period, and its quotas. Any signed-in  user can call it, including a guest. Every caller gets `state` and `restricted`. A room admin or a DocSpace  admin also gets `dueDate` and `delayDueDate`. Only a caller with the EditPortalSettings permission gets the  other fields. The portal owner and DocSpace admins have this permission. The call is read-only and also works  while the portal is unpaid. With `refresh` set to `true`, the call reads the tariff from billing, not from the  cache. If the tariff is in the grace period, the call also reads the billing customer again. Without  `refresh`, `restricted` follows the billing customer as the portal last read it. The portal reads the customer  again after its 10-minute cache, when a call needs it. Until then, a change of the payment method does not  show. To see what the next period costs, use `GET api/2.0/portal/tariff/upcoming`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter refresh: (query) Whether the tariff is re-read from the billing system instead of the portal cache. The remote read is slower,  so ask for it right after a payment and leave it off for ordinary page loads. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TariffWrapper> 
     */
    open class func getPortalTariffWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TariffWrapper> {
        let localVariablePath = "/api/2.0/portal/tariff"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "refresh": (wrappedValue: refresh?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TariffWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the portal used space
     
     See also:
     REST API Reference for getPortalUsedSpace Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-used-space/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DoubleWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalUsedSpace(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DoubleWrapper {
        return try await getPortalUsedSpaceWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the portal used space
     
     See also:
     REST API Reference for getPortalUsedSpace Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-used-space/
     
     - GET /api/2.0/portal/usedspace
     - Returns the space that the content of the portal uses, in gigabytes rounded to two decimals. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call is read-only. The answer is a number, not an object. The portal adds up the storage counters of its  accounts. So system data that belongs to no account is not counted. To compare the result with the allowance,  use `maxTotalSize` of `GET api/2.0/portal/quota`, which is in bytes. The call does not split the space by room  or user.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DoubleWrapper> 
     */
    open class func getPortalUsedSpaceWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DoubleWrapper> {
        let localVariablePath = "/api/2.0/portal/usedspace"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DoubleWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the recommended quota
     
     See also:
     REST API Reference for getRightQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-right-quota/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantQuotaWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRightQuota(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantQuotaWrapper {
        return try await getRightQuotaWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the recommended quota
     
     See also:
     REST API Reference for getRightQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-right-quota/
     
     - GET /api/2.0/portal/quota/right
     - Returns the cheapest quota that is not yearly and allows more users than the portal has active accounts.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only and buys nothing. The answer has the shape of `GET api/2.0/portal/quota`, with  sizes in bytes. If no quota fits, the call returns 200 with no quota. To list all quotas, use  `GET api/2.0/portal/payment/quotas`. To buy one, use `PUT api/2.0/portal/payment/url`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantQuotaWrapper> 
     */
    open class func getRightQuotaWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantQuotaWrapper> {
        let localVariablePath = "/api/2.0/portal/quota/right"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantQuotaWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get upcoming payments
     
     See also:
     REST API Reference for getUpcomingPayments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-upcoming-payments/
     - parameter refresh: (query) Whether the tariff is re-read from the billing system instead of the portal cache. The remote read is slower,  so ask for it right after a payment and leave it off for ordinary page loads. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: UpcomingPaymentArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getUpcomingPayments(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> UpcomingPaymentArrayWrapper {
        return try await getUpcomingPaymentsWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get upcoming payments
     
     See also:
     REST API Reference for getUpcomingPayments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-upcoming-payments/
     
     - GET /api/2.0/portal/tariff/upcoming
     - Returns the next charges of the portal for the quotas of its tariff. The list has one entry per quota.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only and also works while the portal is unpaid. The list skips overdue quotas. It  also skips quotas without a price, such as a trial or a free plan. So the list can be empty on a portal with a  tariff. If a switch to another quota is planned, the entry shows the next quota and its quantity. With  `refresh` set to `true`, the call reads the tariff from the billing system instead of the cache.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter refresh: (query) Whether the tariff is re-read from the billing system instead of the portal cache. The remote read is slower,  so ask for it right after a payment and leave it off for ordinary page loads. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<UpcomingPaymentArrayWrapper> 
     */
    open class func getUpcomingPaymentsWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<UpcomingPaymentArrayWrapper> {
        let localVariablePath = "/api/2.0/portal/tariff/upcoming"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "refresh": (wrappedValue: refresh?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<UpcomingPaymentArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
