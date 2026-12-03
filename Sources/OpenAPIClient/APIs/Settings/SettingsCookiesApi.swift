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

open class SettingsCookiesApi {

    /**
     Get the cookie lifetime settings
     
     See also:
     REST API Reference for getCookieSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-cookie-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: CookieSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCookieSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CookieSettingsWrapper {
        return try await getCookieSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the cookie lifetime settings
     
     See also:
     REST API Reference for getCookieSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-cookie-settings/
     
     - GET /api/2.0/settings/cookiesettings
     - Returns how long a sign-in session of the portal stays valid. The answer has `lifeTime` in minutes and the  `enabled` flag that turns this limit on. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call is read-only. The pair is for the whole portal, not for  the calling user. A portal that nobody has configured returns `lifeTime` 1440, one day, with `enabled` false.  Read the two fields together. While `enabled` is false, the portal ignores the number and a session lasts a  year. If `lifeTime` is 0 and `enabled` is true, sessions never expire on their own. If the installation hides  the cookie section, the call returns the default pair instead of the stored one. The `cookieSettingsEnabled`  field of `GET api/2.0/settings` has the same flag without the number. To change the pair, use  `PUT api/2.0/settings/cookiesettings`.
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
     - returns: RequestBuilder<CookieSettingsWrapper> 
     */
    open class func getCookieSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CookieSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/cookiesettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CookieSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update the cookie lifetime settings
     
     See also:
     REST API Reference for updateCookieSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-cookie-settings/
     - parameter cookieSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateCookieSettings(cookieSettingsRequestDto: CookieSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await updateCookieSettingsWithRequestBuilder(cookieSettingsRequestDto: cookieSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update the cookie lifetime settings
     
     See also:
     REST API Reference for updateCookieSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-cookie-settings/
     
     - PUT /api/2.0/settings/cookiesettings
     - Changes how long a sign-in session of the portal stays valid. Send the limit in minutes as `lifeTime`, and turn  it on with `enabled`. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins  have. Other callers get 403. If the installation hides the cookie section, the call saves nothing and  returns 402. The call changes a `lifeTime` over 9999 to 9999. A value of 0 or less clears the number. With  `enabled` true, sessions then never expire on their own. Any positive `lifeTime` ends every session issued  before the call. If `enabled` is also true, the portal closes their connections. The call signs the caller in  again and returns a new session cookie. Use that cookie for later calls. The call changes data. Each repeat  with a positive `lifeTime` ends all sessions again, and a repeat with 0 or less ends no session. It returns a  localized confirmation message. To read the stored pair, use `GET api/2.0/settings/cookiesettings`.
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
     - parameter cookieSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func updateCookieSettingsWithRequestBuilder(cookieSettingsRequestDto: CookieSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/cookiesettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: cookieSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
