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

open class APISystemSettingsApi {

    /**
     Check the domain name
     
     See also:
     REST API Reference for checkApiSystemDomain Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-api-system-domain/
     - parameter domainModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DomainCheckResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkApiSystemDomain(domainModel: DomainModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DomainCheckResponseDto {
        return try await checkApiSystemDomainWithRequestBuilder(domainModel: domainModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the domain name
     
     See also:
     REST API Reference for checkApiSystemDomain Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-api-system-domain/
     
     - POST /apisystem/settings/checkdomain
     - Checks whether a host name points to this server.  The call resolves `hostName` through DNS and compares the addresses with the addresses of the server.  It returns `value` as true if any address matches. If a lookup fails, `value` is false.  The call works on a server installation only. On other installations it returns 403.  Requires a DocSpace admin of the portal at the request address, or a request signed with the machine key.  Other callers get 401. The call is read-only. The call returns 400 if the body cannot be read.  It also returns 400 if `hostName` is empty, too long, or not a DNS host name.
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
     - parameter domainModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DomainCheckResponseDto> 
     */
    open class func checkApiSystemDomainWithRequestBuilder(domainModel: DomainModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DomainCheckResponseDto> {
        let localVariablePath = "/apisystem/settings/checkdomain"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: domainModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DomainCheckResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get settings
     
     See also:
     REST API Reference for getApiSystemSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-system-settings/
     - parameter portalName: (query) The portal name. (optional)     - parameter tenantId: (query) The tenant ID. (optional)     - parameter key: (query) The settings parameter key. (optional)     - parameter value: (query) The settings parameter value. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalSettingResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getApiSystemSettings(portalName: String? = nil, tenantId: Int? = nil, key: String? = nil, value: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalSettingResponseDto {
        return try await getApiSystemSettingsWithRequestBuilder(portalName: portalName, tenantId: tenantId, key: key, value: value, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get settings
     
     See also:
     REST API Reference for getApiSystemSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-system-settings/
     
     - GET /apisystem/settings/get
     - Returns the stored value of one portal setting by its `key`. Name the portal by `portalName` or `tenantId`.  A `tenantId` of -1 means the whole installation. Otherwise, `portalName` wins over `tenantId`.  The call works on a server installation only. On other installations it returns 403.  Requires a DocSpace admin of the portal at the request address, or a request signed with the machine key.  Other callers get 401. The portal you name can be a different one.  The call is read-only. If the setting is not stored, the answer has no `settings` field.  The call returns 400 if `portalName` or `key` is too long, or no portal is named or found.  It also returns 400 if `key` is empty.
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
     - parameter portalName: (query) The portal name. (optional)
     - parameter tenantId: (query) The tenant ID. (optional)
     - parameter key: (query) The settings parameter key. (optional)
     - parameter value: (query) The settings parameter value. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalSettingResponseDto> 
     */
    open class func getApiSystemSettingsWithRequestBuilder(portalName: String? = nil, tenantId: Int? = nil, key: String? = nil, value: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalSettingResponseDto> {
        let localVariablePath = "/apisystem/settings/get"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "portalName": (wrappedValue: portalName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "tenantId": (wrappedValue: tenantId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "key": (wrappedValue: key?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "value": (wrappedValue: value?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalSettingResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save settings
     
     See also:
     REST API Reference for saveApiSystemSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-api-system-settings/
     - parameter settingsModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: PortalSettingResponseDto
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveApiSystemSettings(settingsModel: SettingsModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PortalSettingResponseDto {
        return try await saveApiSystemSettingsWithRequestBuilder(settingsModel: settingsModel, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save settings
     
     See also:
     REST API Reference for saveApiSystemSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-api-system-settings/
     
     - POST /apisystem/settings/save
     - Saves the value of one portal setting by its `key` and returns the saved value.  Name the portal by `portalName` or `tenantId`. A `tenantId` of -1 means the whole installation.  Otherwise, `portalName` wins over `tenantId`.  The call works on a server installation only. On other installations it returns 403.  Requires a DocSpace admin of the portal at the request address, or a request signed with the machine key.  Other callers get 401. The portal you name can be a different one.  The call replaces the stored value, and you can repeat it with the same body.  The call returns 400 if the body cannot be read, or `portalName` or `key` is too long.  It also returns 400 if no portal is named or found, or `key` or `value` is empty.  It also returns 400 if `key` is `BaseDomain` and `value` is not a DNS host name.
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
     - parameter settingsModel: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<PortalSettingResponseDto> 
     */
    open class func saveApiSystemSettingsWithRequestBuilder(settingsModel: SettingsModel? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PortalSettingResponseDto> {
        let localVariablePath = "/apisystem/settings/save"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsModel, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PortalSettingResponseDto>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
