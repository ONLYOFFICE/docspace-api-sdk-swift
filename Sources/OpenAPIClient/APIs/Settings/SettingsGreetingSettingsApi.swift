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

open class SettingsGreetingSettingsApi {

    /**
     Get greeting settings
     
     See also:
     REST API Reference for getGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-greeting-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getGreetingSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getGreetingSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get greeting settings
     
     See also:
     REST API Reference for getGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-greeting-settings/
     
     - GET /api/2.0/settings/greetingsettings
     - Returns the greeting title of the current portal as a plain string. The portal shows it as the welcome heading  on the sign-in page and keeps it as the portal name. Any signed-in user can call it, including a guest. The  call is read-only. The answer is never empty. If the portal has no title, the call returns the built-in  default caption in the language of the caller. So the answer cannot tell a saved title from the  default one. To check that, use `GET api/2.0/settings/greetingsettings/isdefault`. The `greetingSettings`  field of `GET api/2.0/settings` has the same string. The title is not the portal address or the white-label  logo text. To read the logo text, use `GET api/2.0/settings/whitelabel/logotext`.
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
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getGreetingSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/greetingsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check the default greeting settings
     
     See also:
     REST API Reference for getIsDefaultGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-greeting-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getIsDefaultGreetingSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await getIsDefaultGreetingSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the default greeting settings
     
     See also:
     REST API Reference for getIsDefaultGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-greeting-settings/
     
     - GET /api/2.0/settings/greetingsettings/isdefault
     - Returns whether the current portal shows the built-in greeting caption instead of a title of its own. Any  signed-in user can call it, including a guest. The call is read-only. It returns `true` while the portal  stores no title, and `false` after a non-empty title is saved. The portal stores no title after an empty  `title` is saved. It also stores none after `POST api/2.0/settings/greetingsettings/restore` if the  installation configures no portal name. For a missing title, `GET api/2.0/settings/greetingsettings` returns  the default caption. So only this call tells the default greeting from a custom title with the same words.  The answer covers only the greeting title. To check the white-label logos and logo text, use  `GET api/2.0/settings/whitelabel/logos/isdefault` and `GET api/2.0/settings/whitelabel/logotext/isdefault`.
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
    open class func getIsDefaultGreetingSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/greetingsettings/isdefault"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Restore the greeting settings
     
     See also:
     REST API Reference for restoreGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-greeting-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func restoreGreetingSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await restoreGreetingSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Restore the greeting settings
     
     See also:
     REST API Reference for restoreGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-greeting-settings/
     
     - POST /api/2.0/settings/greetingsettings/restore
     - Resets the greeting title of the current portal to the portal name configured for the installation. If the  installation configures no name, the stored title becomes empty. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call changes data, and the change  applies immediately to every user of the portal. You can repeat it, and a second call changes nothing. It  returns the title in force after the reset. For an empty title, it returns the localized default caption.  Then `GET api/2.0/settings/greetingsettings/isdefault` returns `true`. The call does not reset the portal  logos or the white-label logo text. To reset them, use `PUT api/2.0/settings/whitelabel/logos/restore` and  `PUT api/2.0/settings/whitelabel/logotext/restore`. To set a custom title, use  `POST api/2.0/settings/greetingsettings`.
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
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func restoreGreetingSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/greetingsettings/restore"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the greeting settings
     
     See also:
     REST API Reference for saveGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-greeting-settings/
     - parameter greetingSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveGreetingSettings(greetingSettingsRequestDto: GreetingSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await saveGreetingSettingsWithRequestBuilder(greetingSettingsRequestDto: greetingSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the greeting settings
     
     See also:
     REST API Reference for saveGreetingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-greeting-settings/
     
     - POST /api/2.0/settings/greetingsettings
     - Replaces the greeting title of the current portal with `title` and stores it as the portal name. An empty  `title` clears the title. Then the portal shows the built-in default caption, and  `GET api/2.0/settings/greetingsettings/isdefault` returns `true`. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call changes data, and the new  title applies immediately to every user of the portal. You can repeat it with the same body. On a free or  trial cloud plan, the call checks the title against the character rule of the installation. A paid cloud plan  and a server installation skip this check. The call returns a localized confirmation message, not the stored  title. To read the title, use `GET api/2.0/settings/greetingsettings`. The call returns 400 if `title` is  missing, too long, or breaks the character rule.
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
     - parameter greetingSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func saveGreetingSettingsWithRequestBuilder(greetingSettingsRequestDto: GreetingSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/greetingsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: greetingSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
