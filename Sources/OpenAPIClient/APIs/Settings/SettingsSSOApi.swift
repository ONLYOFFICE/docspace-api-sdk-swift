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

open class SettingsSSOApi {

    /**
     Get the default SSO settings
     
     See also:
     REST API Reference for getDefaultSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-default-sso-settings-v2/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SsoSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getDefaultSsoSettingsV2(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SsoSettingsWrapper {
        return try await getDefaultSsoSettingsV2WithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the default SSO settings
     
     See also:
     REST API Reference for getDefaultSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-default-sso-settings-v2/
     
     - GET /api/2.0/settings/ssov2/default
     - Returns the built-in SSO configuration that a portal starts from. It has empty identity provider fields,  the usual SAML values, and SSO turned off. The values are the same for every portal and do not depend on the  saved configuration. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins  have. Other callers get 403. If the plan of a cloud portal does not include SSO or SSO settings are hidden,  the call returns 402. The call is read-only. To create a configuration, fill in the identity provider entity  ID, sign-in URL, and certificates of the result. Then send it to `POST api/2.0/settings/ssov2`. To reset the  saved configuration to these values, use `DELETE api/2.0/settings/ssov2`.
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
     - returns: RequestBuilder<SsoSettingsWrapper> 
     */
    open class func getDefaultSsoSettingsV2WithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SsoSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/ssov2/default"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SsoSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the SSO settings
     
     See also:
     REST API Reference for getSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-sso-settings-v2/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SsoSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSsoSettingsV2(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SsoSettingsWrapper {
        return try await getSsoSettingsV2WithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the SSO settings
     
     See also:
     REST API Reference for getSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-sso-settings-v2/
     
     - GET /api/2.0/settings/ssov2
     - Returns the SAML single sign-on (SSO) configuration of the portal. Anyone can call it without signing in.  An anonymous caller gets only `hideAuthPage`, and every other field is empty. This flag says if the sign-in  page hides the built-in login form. It is false if a cloud plan lacks SSO or SSO settings are hidden. A  signed-in caller gets the full configuration and needs the EditPortalSettings permission. The portal owner  and DocSpace admins have it. Other signed-in callers get 403. If a cloud plan lacks SSO or SSO settings are  hidden, the call returns 402 to a signed-in caller. The call is read-only. An empty  login label comes back as `Single Sign-on`. A null `enableSso` means that SSO is off. For a blank  configuration, use `GET api/2.0/settings/ssov2/default`. For the values that the SAML fields accept, use  `GET api/2.0/settings/ssov2/constants`.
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
     - returns: RequestBuilder<SsoSettingsWrapper> 
     */
    open class func getSsoSettingsV2WithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SsoSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/ssov2"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SsoSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the SSO settings constants
     
     See also:
     REST API Reference for getSsoSettingsV2Constants Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-sso-settings-v2-constants/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SsoSettingsConstantsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSsoSettingsV2Constants(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SsoSettingsConstantsWrapper {
        return try await getSsoSettingsV2ConstantsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the SSO settings constants
     
     See also:
     REST API Reference for getSsoSettingsV2Constants Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-sso-settings-v2-constants/
     
     - GET /api/2.0/settings/ssov2/constants
     - Returns every value that the SAML fields of the SSO configuration accept, grouped by field. The groups are  name ID formats, bindings, signing and encryption algorithms, and certificate uses. Any signed-in user can  call it. The call is read-only. The values are SAML URNs and algorithm URIs, so copy them into the  configuration as they are. The save call `POST api/2.0/settings/ssov2` stores these fields without checks.  So a misspelled value fails only later, at sign-in. The list is the same for every portal and changes only  with a new release, so you can cache it. For a configuration with the usual values, use  `GET api/2.0/settings/ssov2/default`.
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
     - returns: RequestBuilder<SsoSettingsConstantsWrapper> 
     */
    open class func getSsoSettingsV2ConstantsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SsoSettingsConstantsWrapper> {
        let localVariablePath = "/api/2.0/settings/ssov2/constants"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SsoSettingsConstantsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Reset the SSO settings
     
     See also:
     REST API Reference for resetSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-sso-settings-v2/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SsoSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func resetSsoSettingsV2(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SsoSettingsWrapper {
        return try await resetSsoSettingsV2WithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Reset the SSO settings
     
     See also:
     REST API Reference for resetSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-sso-settings-v2/
     
     - DELETE /api/2.0/settings/ssov2
     - Deletes the SAML SSO configuration of the portal and saves the built-in default one instead. It returns the  saved configuration, which matches `GET api/2.0/settings/ssov2/default`. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. If the plan of a cloud  portal does not include SSO or SSO settings are hidden, the call returns 402. The call cannot be undone, and  you can repeat it. It turns SSO off and deletes the identity provider addresses, certificates, attribute  mapping, and login label. It also unlinks every SSO account from the identity provider. These accounts  become ordinary portal accounts and keep their data and contacts. To keep a copy, first save the result of  `GET api/2.0/settings/ssov2`. To turn SSO off and keep the configuration, set `enableSso` to false in  `POST api/2.0/settings/ssov2`.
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
     - returns: RequestBuilder<SsoSettingsWrapper> 
     */
    open class func resetSsoSettingsV2WithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SsoSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/ssov2"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SsoSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the SSO settings
     
     See also:
     REST API Reference for saveSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-sso-settings-v2/
     - parameter ssoSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: SsoSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveSsoSettingsV2(ssoSettingsRequestDto: SsoSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SsoSettingsWrapper {
        return try await saveSsoSettingsV2WithRequestBuilder(ssoSettingsRequestDto: ssoSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the SSO settings
     
     See also:
     REST API Reference for saveSsoSettingsV2 Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-sso-settings-v2/
     
     - POST /api/2.0/settings/ssov2
     - Replaces the SAML SSO configuration of the portal with the JSON object in `serializeSettings`. It returns the  saved configuration. The object is a full configuration, not a patch. Left-out fields become empty. Start from  `GET api/2.0/settings/ssov2` or `GET api/2.0/settings/ssov2/default`. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. If a cloud plan lacks SSO  or SSO settings are hidden, the call returns 402. The call changes data, and you can repeat it with the same  body. It changes a `usersType` other than room admin (1), DocSpace admin (3), or user (4) to 4. It saves an  empty login label as `Single Sign-on` and cuts a longer one to 100 characters. If `enableSso` is false or  missing, the call unlinks every SSO account from the identity provider. These accounts become ordinary portal  accounts. Turning SSO back on does not link them again. The call returns 400 if `serializeSettings` is empty,  the JSON `null`, or not valid JSON. A value of the wrong type also returns 400. It also returns 400 if the  JSON lacks `idpSettings` or `fieldMapping`. An empty entity ID, sign-in URL, first name, last name, or email  mapping also returns 400. A sign-in or sign-out URL that is not an absolute http or https address also returns  400. Then the call saves nothing. For the values of the SAML fields, use  `GET api/2.0/settings/ssov2/constants`.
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
     - parameter ssoSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SsoSettingsWrapper> 
     */
    open class func saveSsoSettingsV2WithRequestBuilder(ssoSettingsRequestDto: SsoSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SsoSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/ssov2"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: ssoSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SsoSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
