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

open class SettingsQuotaApi {

    /**
     Get the user quota settings
     
     See also:
     REST API Reference for getUserQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-quota-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: EntityQuotaSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getUserQuotaSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntityQuotaSettingsWrapper {
        return try await getUserQuotaSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the user quota settings
     
     See also:
     REST API Reference for getUserQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-quota-settings/
     
     - GET /api/2.0/settings/userquotasettings
     - Returns the default storage quota for each user of the portal: whether it is on, and its size in bytes.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only. If `enableQuota` is false, the portal does not apply the default size. It supports  `If-Modified-Since` with the `Last-Modified` value of the last answer. If nothing changed, it returns 304 with  an empty body.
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
     - returns: RequestBuilder<EntityQuotaSettingsWrapper> 
     */
    open class func getUserQuotaSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EntityQuotaSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/userquotasettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EntityQuotaSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the AI Agent quota settings
     
     See also:
     REST API Reference for saveAiAgentQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-ai-agent-quota-settings/
     - parameter quotaSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EntityQuotaSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveAiAgentQuotaSettings(quotaSettingsRequestDto: QuotaSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntityQuotaSettingsWrapper {
        return try await saveAiAgentQuotaSettingsWithRequestBuilder(quotaSettingsRequestDto: quotaSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the AI Agent quota settings
     
     See also:
     REST API Reference for saveAiAgentQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-ai-agent-quota-settings/
     
     - POST /api/2.0/settings/aiagentquotasettings
     - Sets the default storage quota of the AI rooms section. It limits each AI agent, knowledge base and skill set  without a limit of its own. Requires the EditPortalSettings permission, which the portal owner and DocSpace  admins have. Other callers get 403. If the plan of a SaaS portal lacks the statistics feature, the call  returns 402. The call changes data. You can repeat it with the same body. If `enableQuota` is false, the  portal does not limit these rooms. A zero or negative size saves 0. It returns the saved settings, not the  usage of the rooms. The call returns 400 if `defaultQuota` is not a JSON number. A number that is not a  whole 64-bit number also returns 400. A size over the storage quota of the portal also returns 400.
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
     - parameter quotaSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EntityQuotaSettingsWrapper> 
     */
    open class func saveAiAgentQuotaSettingsWithRequestBuilder(quotaSettingsRequestDto: QuotaSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EntityQuotaSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/aiagentquotasettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: quotaSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EntityQuotaSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the room quota settings
     
     See also:
     REST API Reference for saveRoomQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-room-quota-settings/
     - parameter quotaSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EntityQuotaSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveRoomQuotaSettings(quotaSettingsRequestDto: QuotaSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntityQuotaSettingsWrapper {
        return try await saveRoomQuotaSettingsWithRequestBuilder(quotaSettingsRequestDto: quotaSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the room quota settings
     
     See also:
     REST API Reference for saveRoomQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-room-quota-settings/
     
     - POST /api/2.0/settings/roomquotasettings
     - Sets the default storage quota for rooms of the portal, the starting limit of each new room. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. If the  plan of a SaaS portal lacks the statistics feature, the call returns 402. The call changes data. You can  repeat it with the same body. If `enableQuota` is false, the portal does not apply the size to new rooms. A  zero or negative size saves 0. It returns the saved settings, not the usage of rooms. The call returns 400 if  `defaultQuota` is not a JSON number. A number that is not a whole 64-bit number also returns 400. A size over  the storage quota of the portal also returns 400.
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
     - parameter quotaSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EntityQuotaSettingsWrapper> 
     */
    open class func saveRoomQuotaSettingsWithRequestBuilder(quotaSettingsRequestDto: QuotaSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EntityQuotaSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/roomquotasettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: quotaSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EntityQuotaSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the tenant quota settings
     
     See also:
     REST API Reference for setTenantQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-quota-settings/
     - parameter tenantQuotaSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantQuotaSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setTenantQuotaSettings(tenantQuotaSettingsRequestDto: TenantQuotaSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantQuotaSettingsWrapper {
        return try await setTenantQuotaSettingsWithRequestBuilder(tenantQuotaSettingsRequestDto: tenantQuotaSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the tenant quota settings
     
     See also:
     REST API Reference for setTenantQuotaSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-quota-settings/
     
     - PUT /api/2.0/settings/tenantquotasettings
     - Sets or removes the storage quota of a portal on a Standalone installation. A `quota` of 0 or more turns the  limit on with that size in bytes. A negative `quota` removes the limit. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. On SaaS, the call returns  402 if the plan lacks the statistics feature, and 415 otherwise. The call changes data. You can repeat it with  the same body. It returns the saved quota settings of that portal, not its usage. If the body has no  `tenantId`, the call returns 400.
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
     - parameter tenantQuotaSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantQuotaSettingsWrapper> 
     */
    open class func setTenantQuotaSettingsWithRequestBuilder(tenantQuotaSettingsRequestDto: TenantQuotaSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantQuotaSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/tenantquotasettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantQuotaSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantQuotaSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
