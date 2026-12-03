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

open class AppsApi {

    /**
     Get an app
     
     See also:
     REST API Reference for callGet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/call-get/
     - parameter id: (path) The application to read, by the identifier `GET api/2.0/apps` reports - one of the feature modules the portal  can turn on, such as `ai-room` or `docs-cloud`. An identifier not declared in the installation configuration  answers 404, which is also how a caller learns that an application does not exist here. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AppWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func callGet(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AppWrapper {
        return try await callGetWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get an app
     
     See also:
     REST API Reference for callGet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/call-get/
     
     - GET /api/2.0/apps/{id}
     - Returns one portal application with its state on the current portal. An application is a feature module that  the portal can turn on and configure, such as `ai-rooms` or `docs-cloud`. Take the identifier from  `GET api/2.0/apps`. It is case-sensitive. Any signed-in user can call it. The call is read-only. The `settings`  field is empty until the portal saves settings for the application. To read only the settings, use  `GET api/2.0/apps/{id}/settings`. If the installation has no application with this identifier, the call  returns 404.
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
     - parameter id: (path) The application to read, by the identifier `GET api/2.0/apps` reports - one of the feature modules the portal  can turn on, such as `ai-room` or `docs-cloud`. An identifier not declared in the installation configuration  answers 404, which is also how a caller learns that an application does not exist here. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AppWrapper> 
     */
    open class func callGetWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AppWrapper> {
        var localVariablePath = "/api/2.0/apps/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AppWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get all apps
     
     See also:
     REST API Reference for getAll Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AppArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAll(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AppArrayWrapper {
        return try await getAllWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get all apps
     
     See also:
     REST API Reference for getAll Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all/
     
     - GET /api/2.0/apps
     - Returns all portal applications of the installation, each with its state on the current portal. An application  is a feature module that the portal can turn on and configure, such as `ai-rooms` or `docs-cloud`. The  installation configuration sets the list and the default state of each application. The API cannot add or  remove applications. Any signed-in user can call it. The call is read-only. The list follows the order of the  configuration, without paging or a total. The `settings` field is empty until the portal saves settings for  the application. An empty list means that the installation has no applications, not that all are turned off. To  read one application, use `GET api/2.0/apps/{id}`. To change the state or the settings, use  `PUT api/2.0/apps/{id}/enabled` or `PUT api/2.0/apps/{id}/settings`.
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
     - returns: RequestBuilder<AppArrayWrapper> 
     */
    open class func getAllWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AppArrayWrapper> {
        let localVariablePath = "/api/2.0/apps"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AppArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get app settings
     
     See also:
     REST API Reference for getSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-settings/
     - parameter id: (path) The application to read, by the identifier `GET api/2.0/apps` reports - one of the feature modules the portal  can turn on, such as `ai-room` or `docs-cloud`. An identifier not declared in the installation configuration  answers 404, which is also how a caller learns that an application does not exist here. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: JsonValueWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSettings(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> JsonValueWrapper {
        return try await getSettingsWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get app settings
     
     See also:
     REST API Reference for getSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-settings/
     
     - GET /api/2.0/apps/{id}/settings
     - Returns only the settings of one portal application on the current portal. The answer is the saved JSON value  itself, not an application object. Take the identifier from `GET api/2.0/apps`. It is case-sensitive. Any  signed-in user can call it. The call is read-only. The portal returns the value as it was saved and never checks  its shape. An empty result means that the portal has no saved settings for the application. Then the application  uses its own defaults. To read the enabled state, use `GET api/2.0/apps/{id}`. If the installation has no  application with this identifier, the call returns 404.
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
     - parameter id: (path) The application to read, by the identifier `GET api/2.0/apps` reports - one of the feature modules the portal  can turn on, such as `ai-room` or `docs-cloud`. An identifier not declared in the installation configuration  answers 404, which is also how a caller learns that an application does not exist here. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<JsonValueWrapper> 
     */
    open class func getSettingsWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<JsonValueWrapper> {
        var localVariablePath = "/api/2.0/apps/{id}/settings"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<JsonValueWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Enable or disable an app
     
     See also:
     REST API Reference for setEnabled Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-enabled/
     - parameter id: (path) The application to switch, by the identifier `GET api/2.0/apps` reports. It has to be an application declared  in the installation configuration; an unknown identifier answers 404 rather than creating anything.      - parameter setAppEnabledRequest: (body) The new state of the application. Only the enabled flag travels here; the settings document is changed  through `PUT api/2.0/apps/{id}/settings`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AppWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setEnabled(id: String, setAppEnabledRequest: SetAppEnabledRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AppWrapper {
        return try await setEnabledWithRequestBuilder(id: id, setAppEnabledRequest: setAppEnabledRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Enable or disable an app
     
     See also:
     REST API Reference for setEnabled Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-enabled/
     
     - PUT /api/2.0/apps/{id}/enabled
     - Turns one portal application on or off for the current portal. Take the identifier from `GET api/2.0/apps`. It  is case-sensitive. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call changes data. It saves the flag for this portal instead of the default from the  configuration. You can repeat it with the same body. Turning an application off keeps its saved settings. They  apply again when you turn it on. The call returns the application in its new state, with its settings. To  change the settings, use `PUT api/2.0/apps/{id}/settings`. The call returns 400 if the body is not valid JSON or  has no `enabled` field. If the installation has no application with this identifier, the call returns 404.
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
     - parameter id: (path) The application to switch, by the identifier `GET api/2.0/apps` reports. It has to be an application declared  in the installation configuration; an unknown identifier answers 404 rather than creating anything. 
     - parameter setAppEnabledRequest: (body) The new state of the application. Only the enabled flag travels here; the settings document is changed  through `PUT api/2.0/apps/{id}/settings`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AppWrapper> 
     */
    open class func setEnabledWithRequestBuilder(id: String, setAppEnabledRequest: SetAppEnabledRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AppWrapper> {
        var localVariablePath = "/api/2.0/apps/{id}/enabled"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setAppEnabledRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AppWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save app settings
     
     See also:
     REST API Reference for setSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-settings/
     - parameter id: (path) The application whose configuration is stored, by the identifier `GET api/2.0/apps` reports. An identifier  not declared in the installation configuration answers 404.      - parameter setAppSettingsRequest: (body) The configuration to store for this portal, replacing whatever was stored before. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AppWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setSettings(id: String, setAppSettingsRequest: SetAppSettingsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AppWrapper {
        return try await setSettingsWithRequestBuilder(id: id, setAppSettingsRequest: setAppSettingsRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save app settings
     
     See also:
     REST API Reference for setSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-settings/
     
     - PUT /api/2.0/apps/{id}/settings
     - Saves the settings of one portal application for the current portal. Take the identifier from  `GET api/2.0/apps`. It is case-sensitive. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call changes data, and you can repeat it with the same body. It  replaces the whole saved value and does not merge into it. So first read the current value with  `GET api/2.0/apps/{id}/settings`, change it, and send it complete. The portal accepts any JSON value and never  checks its shape. If `settings` is `null` or missing, the call deletes the saved value. Then the application  uses its own defaults. The call returns the application in its new state, with the saved settings. It does not  change the enabled state. To turn the application on or off, use `PUT api/2.0/apps/{id}/enabled`. The call  returns 400 if the body is not valid JSON. If the installation has no application with this identifier, the  call returns 404.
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
     - parameter id: (path) The application whose configuration is stored, by the identifier `GET api/2.0/apps` reports. An identifier  not declared in the installation configuration answers 404. 
     - parameter setAppSettingsRequest: (body) The configuration to store for this portal, replacing whatever was stored before. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AppWrapper> 
     */
    open class func setSettingsWithRequestBuilder(id: String, setAppSettingsRequest: SetAppSettingsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AppWrapper> {
        var localVariablePath = "/api/2.0/apps/{id}/settings"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setAppSettingsRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AppWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
