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

open class SettingsDocsCloudApi {

    /**
     Calculate the Docs Connect Dev Pack switch cost
     
     See also:
     REST API Reference for calculateDevPack Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/calculate-dev-pack/
     - parameter docsCloudDevPackRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PaymentCalculationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func calculateDevPack(docsCloudDevPackRequestDto: DocsCloudDevPackRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PaymentCalculationWrapper {
        return try await calculateDevPackWithRequestBuilder(docsCloudDevPackRequestDto: docsCloudDevPackRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Calculate the Docs Connect Dev Pack switch cost
     
     See also:
     REST API Reference for calculateDevPack Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/calculate-dev-pack/
     
     - POST /api/2.0/settings/docscloud/calculatedevpack
     - Calculates the price of switching the portal from Docs Connect to Docs Connect Dev Pack for `quantity` users.  The call changes nothing and charges nothing. To check the subscriptions and the tariff state first, use  `GET api/2.0/portal/tariff`. Requires a DocSpace admin. Other callers get 403. The call is read-only, so you  can try several values of `quantity` before the switch. An empty result means that the billing service cannot  price the switch. In that case, do not start the switch. To switch, use  `POST api/2.0/settings/docscloud/switchtodevpack` with the same `quantity`. It needs no value from this  response. To price a new number of users for an existing subscription, use  `PUT api/2.0/portal/payment/calculatewallet`. The call returns 400 if the body cannot be read, or the portal  has no active Docs Connect subscription. It also returns 400 if the portal already has Docs Connect Dev Pack,  or `quantity` is below its minimum. It returns 402 if the tariff is restricted, as `restricted` of  `GET api/2.0/portal/tariff` shows. It returns 403 if the billing service is not configured. It returns 404  for a portal without a billing customer, or an installation without these wallet products.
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
     - parameter docsCloudDevPackRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PaymentCalculationWrapper> 
     */
    open class func calculateDevPackWithRequestBuilder(docsCloudDevPackRequestDto: DocsCloudDevPackRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PaymentCalculationWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/calculatedevpack"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: docsCloudDevPackRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PaymentCalculationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the Docs Connect quota report
     
     See also:
     REST API Reference for createTenantQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-tenant-quota-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createTenantQuotaReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await createTenantQuotaReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the Docs Connect quota report
     
     See also:
     REST API Reference for createTenantQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-tenant-quota-report/
     
     - POST /api/2.0/settings/docscloud/tenant/quota/report
     - Starts a background job that saves the Docs Connect user quota of the current portal as an xlsx file. The  portal saves the file in the My documents folder of the caller. The report lists the editors and viewers with  the type and expiration date of each. It also sums up the internal, external, and remaining users against the  license limits. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call does not check for a Docs Connect tenant. Without one, the job fails and puts  the reason in `error`. The call queues work. Repeat `GET api/2.0/settings/docscloud/tenant/quota/report` until  `isCompleted` is true. Then take the file from `resultFileId` or `resultFileUrl`. To cancel a running job, use  `DELETE api/2.0/settings/docscloud/tenant/quota/report`. Each caller has one report job at a time. While it  runs, a repeated call returns that job and starts no second one. After the job ends, a repeated call builds a  new report and saves another file. A new job comes back with `percentage` 0, not the report. The report shows  the quota at the moment of the build, and its file name has the build date. To read the same data as JSON, use  `GET api/2.0/settings/docscloud/tenant/quota`.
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
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func createTenantQuotaReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/quota/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Docs Connect tenant
     
     See also:
     REST API Reference for getTenant Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant/
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the tenant from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to an hour old, or up to a minute old while the portal has no tenant. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocsCloudTenantWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenant(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocsCloudTenantWrapper {
        return try await getTenantWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Docs Connect tenant
     
     See also:
     REST API Reference for getTenant Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant/
     
     - GET /api/2.0/settings/docscloud/tenant
     - Returns the Docs Connect tenant of the current portal. It describes the Docs Connect server assigned to the  portal. It also gives the subscription end date and the payment. A tenant exists only after a Docs Connect  trial from `POST api/2.0/settings/docscloud/trial` or a Docs Connect purchase. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The  portal caches the tenant for an hour, and the absence of a tenant for a minute. So after a subscription change,  pass `refresh=true` to read the current state from Docs Connect. The `address` field is the full address of  the server. The dates in the result are in UTC. An empty result means that the portal has no Docs Connect  tenant yet. This is a normal state, not an error. So use this call to check if Docs Connect is active. To read  the license, the configuration, the user quota, or the usage, use `GET api/2.0/settings/docscloud/tenant/info`,  `GET api/2.0/settings/docscloud/tenant/config`, `GET api/2.0/settings/docscloud/tenant/quota`, or  `GET api/2.0/settings/docscloud/tenant/usage`. Each of them returns 400 while the portal has no tenant.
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
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the tenant from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to an hour old, or up to a minute old while the portal has no tenant. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocsCloudTenantWrapper> 
     */
    open class func getTenantWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocsCloudTenantWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant"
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

        let localVariableRequestBuilder: RequestBuilder<DocsCloudTenantWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Docs Connect tenant configuration
     
     See also:
     REST API Reference for getTenantConfig Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-config/
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the configuration from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to an hour old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocsCloudConfigWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantConfig(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocsCloudConfigWrapper {
        return try await getTenantConfigWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Docs Connect tenant configuration
     
     See also:
     REST API Reference for getTenantConfig Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-config/
     
     - GET /api/2.0/settings/docscloud/tenant/config
     - Returns the configuration of the Docs Connect tenant of the current portal. It includes the tenant name, the  security secret and header, the server file size limit, and anonymous access. It also includes the WOPI switch  and the IP filter rules. The portal needs a Docs Connect tenant from `POST api/2.0/settings/docscloud/trial`  or a Docs Connect purchase. Without one, the call returns 400, and `GET api/2.0/settings/docscloud/tenant`  returns an empty result. Requires the EditPortalSettings permission, which the portal owner and DocSpace  admins have. Other callers get 403. The call is read-only. The portal caches the answer for an hour. To read  the current state from Docs Connect, pass `refresh=true`. An update with  `PUT api/2.0/settings/docscloud/tenant/config` clears the cached copy, so the next read needs no refresh. The  `security.secret` field is a credential, so treat the response as sensitive. An empty or missing  `ipFilter.rules` means that no address is restricted. To read the license, the server address, the users  counted, or the usage, use `GET api/2.0/settings/docscloud/tenant/info`, `GET api/2.0/settings/docscloud/tenant`,  `GET api/2.0/settings/docscloud/tenant/quota`, or `GET api/2.0/settings/docscloud/tenant/usage`.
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
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the configuration from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to an hour old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocsCloudConfigWrapper> 
     */
    open class func getTenantConfigWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocsCloudConfigWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/config"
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

        let localVariableRequestBuilder: RequestBuilder<DocsCloudConfigWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Docs Connect tenant information
     
     See also:
     REST API Reference for getTenantInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-info/
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the license, server and usage information from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to a minute old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocsCloudTenantInfoWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantInfo(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocsCloudTenantInfoWrapper {
        return try await getTenantInfoWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Docs Connect tenant information
     
     See also:
     REST API Reference for getTenantInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-info/
     
     - GET /api/2.0/settings/docscloud/tenant/info
     - Returns the Docs Connect license of the current portal, its server, and the user limits of the license. It  also returns the editor and viewer usage of the current period. The portal needs a Docs Connect tenant from  `POST api/2.0/settings/docscloud/trial` or a Docs Connect purchase. Without one, the call returns 400, and  `GET api/2.0/settings/docscloud/tenant` returns an empty result. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The portal  caches the answer for a minute. So after a subscription change, pass  `refresh=true` to read the current state from Docs Connect. If the portal has a paid Docs Connect or Docs  Connect Dev Pack subscription, `license.trial` is `false`. This holds even when the license itself is a trial.  The dates in the result are in UTC. For one total of active users without the split by role, use  `GET api/2.0/settings/docscloud/tenant/usage`. To read the configuration, the users counted, or the server  address, use `GET api/2.0/settings/docscloud/tenant/config`, `GET api/2.0/settings/docscloud/tenant/quota`,  or `GET api/2.0/settings/docscloud/tenant`.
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
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the license, server and usage information from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to a minute old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocsCloudTenantInfoWrapper> 
     */
    open class func getTenantInfoWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocsCloudTenantInfoWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/info"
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

        let localVariableRequestBuilder: RequestBuilder<DocsCloudTenantInfoWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Docs Connect tenant quota
     
     See also:
     REST API Reference for getTenantQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-quota/
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the user quota from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to a minute old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocsCloudQuotaWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantQuota(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocsCloudQuotaWrapper {
        return try await getTenantQuotaWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Docs Connect tenant quota
     
     See also:
     REST API Reference for getTenantQuota Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-quota/
     
     - GET /api/2.0/settings/docscloud/tenant/quota
     - Returns the Docs Connect user quota of the current portal. It lists the users who count as Docs Connect editors  and as viewers, and when each entry expires. The portal needs a Docs Connect tenant from  `POST api/2.0/settings/docscloud/trial` or a Docs Connect purchase. Without one, the call returns 400, and  `GET api/2.0/settings/docscloud/tenant` returns an empty result. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only, and the portal  caches the answer for a minute. To read the current state from Docs Connect, pass `refresh=true`. The `users`  list holds the editors, and `usersView` holds the viewers, in no particular order. For a portal member,  `userId` is the DocSpace user ID. For anyone else, it is an ID of Docs Connect. The `expire` value is a UTC  date and time as a string. Empty lists mean that no user is counted yet. For the license limits and the totals  by role, use `GET api/2.0/settings/docscloud/tenant/info`. For one total of active users, use  `GET api/2.0/settings/docscloud/tenant/usage`. To get the same lists as an xlsx file, use  `POST api/2.0/settings/docscloud/tenant/quota/report`.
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
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the user quota from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to a minute old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocsCloudQuotaWrapper> 
     */
    open class func getTenantQuotaWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocsCloudQuotaWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/quota"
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

        let localVariableRequestBuilder: RequestBuilder<DocsCloudQuotaWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Docs Connect quota report status
     
     See also:
     REST API Reference for getTenantQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-quota-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantQuotaReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getTenantQuotaReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Docs Connect quota report status
     
     See also:
     REST API Reference for getTenantQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-quota-report/
     
     - GET /api/2.0/settings/docscloud/tenant/quota/report
     - Returns the state of the Docs Connect user quota report that the caller started with  `POST api/2.0/settings/docscloud/tenant/quota/report`. It shows only the caller's own job, never a report of  another admin. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call is read-only. This is the call to poll. Repeat it until `isCompleted` is true.  The job also completes on failure, so then check `error`. It is empty if the report was built, and holds the  failure message otherwise. The report file also stays in the My documents folder of the caller. An empty  result means that the caller has no job. Either none was started, it was cancelled, or the portal deleted its  state. The portal keeps the state of a finished job for a day, and a new report deletes it. This is a normal  state, not an error. To cancel a report, use `DELETE api/2.0/settings/docscloud/tenant/quota/report`.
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
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getTenantQuotaReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/quota/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Docs Connect tenant usage
     
     See also:
     REST API Reference for getTenantUsage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-usage/
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the usage statistics from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to a minute old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocsCloudUsageWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantUsage(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocsCloudUsageWrapper {
        return try await getTenantUsageWithRequestBuilder(refresh: refresh, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Docs Connect tenant usage
     
     See also:
     REST API Reference for getTenantUsage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-usage/
     
     - GET /api/2.0/settings/docscloud/tenant/usage
     - Returns the number of active Docs Connect users of the current portal in the current period. The `since` field  is the start of that period, in UTC. The portal needs a Docs Connect tenant from  `POST api/2.0/settings/docscloud/trial` or a Docs Connect purchase. Without one, the call returns 400, and  `GET api/2.0/settings/docscloud/tenant` returns an empty result. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The portal  caches the answer for a minute. To read the current state from Docs Connect, pass `refresh=true`. The  `activeCount` field is one total for the whole tenant, with no split by role and no limit. For the editor and  viewer split with the license limits, use `GET api/2.0/settings/docscloud/tenant/info`. To list the counted  users one by one, use `GET api/2.0/settings/docscloud/tenant/quota`.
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
     - parameter refresh: (query) Pass `true` to skip the cached copy and request the usage statistics from Docs Connect again, replacing the cached one; with the default `false` the answer may be up to a minute old. (optional, default to false)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocsCloudUsageWrapper> 
     */
    open class func getTenantUsageWithRequestBuilder(refresh: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocsCloudUsageWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/usage"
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

        let localVariableRequestBuilder: RequestBuilder<DocsCloudUsageWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the Docs Connect trial
     
     See also:
     REST API Reference for startDocsCloudTrial Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-docs-cloud-trial/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startDocsCloudTrial(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await startDocsCloudTrialWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the Docs Connect trial
     
     See also:
     REST API Reference for startDocsCloudTrial Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-docs-cloud-trial/
     
     - POST /api/2.0/settings/docscloud/trial
     - Starts the free Docs Connect trial for the current portal. If the trial is granted, the call adds the assigned  Docs Connect server to the Content Security Policy settings. To check the subscriptions and the tariff state  first, use `GET api/2.0/portal/tariff`. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call changes data, and a repeated call returns 400. It  returns `true` if the trial is granted. It also returns `true` if the portal cannot get the server from Docs  Connect. Then the Content Security Policy stays unchanged. To check that Docs Connect is active, use  `GET api/2.0/settings/docscloud/tenant`. The call returns `false` if the billing service declines the trial,  for example after an earlier trial. Then nothing changes. It also returns `false` if the billing service does  not answer, or the portal cannot read its answer. Then the trial may be granted. So check  `GET api/2.0/portal/tariff` with `refresh=true` before you call again. The call never buys a paid plan. To move  a paid Docs Connect subscription to Docs Connect Dev Pack, use `POST api/2.0/settings/docscloud/switchtodevpack`.  The call returns 400 if the portal already has a Docs Connect trial, Docs Connect, or Docs Connect Dev Pack. It  returns 402 if the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. It returns 403  if the billing service is not configured. If  the installation has no Docs Connect trial quota, the call returns 404. After a granted trial, the call returns  403 if the server address makes the Content Security Policy header too long. The trial then stays granted.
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
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func startDocsCloudTrialWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/trial"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Switch Docs Connect to Docs Connect Dev Pack
     
     See also:
     REST API Reference for switchToDevPack Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/switch-to-dev-pack/
     - parameter docsCloudDevPackRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func switchToDevPack(docsCloudDevPackRequestDto: DocsCloudDevPackRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await switchToDevPackWithRequestBuilder(docsCloudDevPackRequestDto: docsCloudDevPackRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Switch Docs Connect to Docs Connect Dev Pack
     
     See also:
     REST API Reference for switchToDevPack Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/switch-to-dev-pack/
     
     - POST /api/2.0/settings/docscloud/switchtodevpack
     - Switches the paid Docs Connect subscription of the current portal to Docs Connect Dev Pack for `quantity` users.  The call charges the price difference to the portal wallet and moves the license to the new product. To check  the subscriptions and the tariff state first, use `GET api/2.0/portal/tariff`. To get the price, use  `POST api/2.0/settings/docscloud/calculatedevpack` with the same `quantity`. Requires a DocSpace admin. Other  callers get 403. The call spends money, and a repeated call returns 400. Concurrent calls run one after  another, so the portal charges the wallet once. It returns `true` if the subscription is switched. It returns  `false` if the billing service declines the switch. Then the portal charges nothing and stays on Docs Connect.  It also returns `false` if the billing service does not answer, or the portal cannot read its answer. Then the  switch may be done. So check `GET api/2.0/portal/tariff` with `refresh=true` before you call again. To change  the number of users, or to return to Docs Connect at the next billing period, use  `PUT api/2.0/portal/payment/updatewallet`. The call returns 400 if the body cannot be read. It also returns 400  without an active Docs Connect subscription. It also returns 400 if the portal already has Docs Connect Dev Pack, or  `quantity` is below its minimum. It returns 402 if the tariff is restricted, as `restricted` of  `GET api/2.0/portal/tariff` shows. It returns 403 if the billing service is not configured. It returns 404  for a portal without a billing customer, or an installation without these wallet products.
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
     - parameter docsCloudDevPackRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func switchToDevPackWithRequestBuilder(docsCloudDevPackRequestDto: DocsCloudDevPackRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/switchtodevpack"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: docsCloudDevPackRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the Docs Connect quota report
     
     See also:
     REST API Reference for terminateTenantQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-tenant-quota-report/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateTenantQuotaReport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateTenantQuotaReportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the Docs Connect quota report
     
     See also:
     REST API Reference for terminateTenantQuotaReport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-tenant-quota-report/
     
     - DELETE /api/2.0/settings/docscloud/tenant/quota/report
     - Cancels the Docs Connect user quota report of the caller and deletes its job. After this call, the caller can  start a new report with `POST api/2.0/settings/docscloud/tenant/quota/report`. The call affects only the  caller's own job, never a report of another admin. It succeeds even when the caller has no report job.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call queues the cancellation, and you can repeat it. A 200 response means that the request is  queued, not that the job has stopped. Repeat `GET api/2.0/settings/docscloud/tenant/quota/report` until it returns an  empty result. The response has no body. A report file that is already saved in the My documents folder of  the caller stays there. To delete it, use `DELETE api/2.0/files/file/{fileId}`.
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
     - returns: RequestBuilder<Void> 
     */
    open class func terminateTenantQuotaReportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/quota/report"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update the Docs Connect tenant configuration
     
     See also:
     REST API Reference for updateTenantConfig Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tenant-config/
     - parameter docsCloudConfigRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocsCloudConfigWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateTenantConfig(docsCloudConfigRequestDto: DocsCloudConfigRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocsCloudConfigWrapper {
        return try await updateTenantConfigWithRequestBuilder(docsCloudConfigRequestDto: docsCloudConfigRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update the Docs Connect tenant configuration
     
     See also:
     REST API Reference for updateTenantConfig Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-tenant-config/
     
     - PUT /api/2.0/settings/docscloud/tenant/config
     - Replaces the configuration of the Docs Connect tenant of the current portal. It returns the configuration as  Docs Connect stored it. The portal needs a Docs Connect tenant from `POST api/2.0/settings/docscloud/trial` or  a Docs Connect purchase. Without one, the call returns 400, and `GET api/2.0/settings/docscloud/tenant`  returns an empty result. First read the current values with `GET api/2.0/settings/docscloud/tenant/config`.  Then send back whole sections: `security`, `server`, `wopi`, and `ipFilter`. Sections you leave out do not  reach Docs Connect. In a section you send, an unset field becomes `0`, `false`, or empty. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The call  changes data, and you can repeat it with the same body. The next read returns the new values without  `refresh=true`. The call changes only these settings, never the subscription, the user quota, or the license.  It returns 400 if the body cannot be read, a text is too long, or `server.fileSizeLimit` is out of range. In  that case, nothing reaches Docs Connect.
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
     - parameter docsCloudConfigRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocsCloudConfigWrapper> 
     */
    open class func updateTenantConfigWithRequestBuilder(docsCloudConfigRequestDto: DocsCloudConfigRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocsCloudConfigWrapper> {
        let localVariablePath = "/api/2.0/settings/docscloud/tenant/config"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: docsCloudConfigRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocsCloudConfigWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
