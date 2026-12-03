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

open class SettingsLoginSettingsApi {

    /**
     Get login settings
     
     See also:
     REST API Reference for getLoginSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-login-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: LoginSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getLoginSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LoginSettingsWrapper {
        return try await getLoginSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get login settings
     
     See also:
     REST API Reference for getLoginSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-login-settings/
     
     - GET /api/2.0/settings/security/loginsettings
     - Returns the brute-force protection of the portal sign-in. It has the tolerated failed attempts, the counting  window, and the block time. The window and the block time are in seconds. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. It  supports `If-Modified-Since` with the `Last-Modified` value of an earlier answer. If the settings have not changed  since then, the call returns 304 with an empty body. A portal that nobody configured allows 5 failed attempts in  60 seconds and blocks for 60 seconds. Then `isDefault` is `true`, and it becomes `false` when any of the three  values differs. The answer does not show which accounts or addresses are blocked now. To read past lockouts in the  login history, use `GET api/2.0/security/audit/login/filter`. To change the values, use  `PUT api/2.0/settings/security/loginsettings`. To restore the defaults, use  `DELETE api/2.0/settings/security/loginsettings`.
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
     - returns: RequestBuilder<LoginSettingsWrapper> 
     */
    open class func getLoginSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<LoginSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/security/loginsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<LoginSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Reset login settings
     
     See also:
     REST API Reference for setDefaultLoginSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-default-login-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: LoginSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setDefaultLoginSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LoginSettingsWrapper {
        return try await setDefaultLoginSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Reset login settings
     
     See also:
     REST API Reference for setDefaultLoginSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-default-login-settings/
     
     - DELETE /api/2.0/settings/security/loginsettings
     - Resets the brute-force protection of the portal sign-in to the defaults. The defaults are 5 failed attempts, a  window of 60 seconds, and a block of 60 seconds. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get 403. The call changes data and takes no parameters. It  overwrites the current values without a confirmation. To keep them, first read them with  `GET api/2.0/settings/security/loginsettings`. You can repeat the call. The reset applies to attempts made after  this call. Sign-ins that are already blocked stay blocked until their block ends. Running attempt counters stay as  they are. The sign-in form asks for a captcha one attempt before the block. The call returns the restored settings  with `isDefault` set to `true`. To set your own values, use `PUT api/2.0/settings/security/loginsettings`.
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
     - returns: RequestBuilder<LoginSettingsWrapper> 
     */
    open class func setDefaultLoginSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<LoginSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/security/loginsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<LoginSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update login settings
     
     See also:
     REST API Reference for updateLoginSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-login-settings/
     - parameter loginSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: LoginSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateLoginSettings(loginSettingsRequestDto: LoginSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LoginSettingsWrapper {
        return try await updateLoginSettingsWithRequestBuilder(loginSettingsRequestDto: loginSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update login settings
     
     See also:
     REST API Reference for updateLoginSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-login-settings/
     
     - PUT /api/2.0/settings/security/loginsettings
     - Updates the brute-force protection of the portal sign-in. After `attemptCount` failed attempts within  `checkPeriod` seconds, the portal blocks the sign-in for `blockTime` seconds. The call replaces all three values  together. So to change one value, first read the others with `GET api/2.0/settings/security/loginsettings`.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get  403. The call changes data, and you can repeat it with the same body. The new values apply to attempts made  after this call. Running counters and blocks stay as they are. The portal counts failed attempts per user name  and IP address. So one blocked member does not block the rest of the portal. A blocked pair cannot sign in even  with the correct password, unless it passes the CAPTCHA. The call returns 400 if the body cannot be read, or a  value is missing or out of range. It returns the stored settings and whether they match the defaults.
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
     - parameter loginSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<LoginSettingsWrapper> 
     */
    open class func updateLoginSettingsWithRequestBuilder(loginSettingsRequestDto: LoginSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<LoginSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/security/loginsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: loginSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<LoginSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
