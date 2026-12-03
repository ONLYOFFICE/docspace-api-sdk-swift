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

open class SettingsAuthorizationApi {

    /**
     Get the authorization services
     
     See also:
     REST API Reference for getAuthServices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-auth-services/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AuthServiceArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAuthServices(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AuthServiceArrayWrapper {
        return try await getAuthServicesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the authorization services
     
     See also:
     REST API Reference for getAuthServices Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-auth-services/
     
     - GET /api/2.0/settings/authservice
     - Returns the third-party providers that the portal can connect, such as Amazon S3, Dropbox, Google, or  Telegram. Each entry includes its keys with their saved values. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. It returns the  whole list without paging, in the display order of the providers. The list skips providers that have no keys  to set. To save keys, use `POST api/2.0/settings/authservice`.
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
     - returns: RequestBuilder<AuthServiceArrayWrapper> 
     */
    open class func getAuthServicesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AuthServiceArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/authservice"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AuthServiceArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the authorization keys
     
     See also:
     REST API Reference for saveAuthKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-auth-keys/
     - parameter saveAuthKeysRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveAuthKeys(saveAuthKeysRequestDto: SaveAuthKeysRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await saveAuthKeysWithRequestBuilder(saveAuthKeysRequestDto: saveAuthKeysRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the authorization keys
     
     See also:
     REST API Reference for saveAuthKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-auth-keys/
     
     - POST /api/2.0/settings/authservice
     - Saves the keys of one third-party provider, or clears them if every value is empty. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. It also  returns 403 for an unknown provider, or one whose keys you cannot set. The call returns 402 if the  installation hides third-party authorization. It also returns 402 for a paid provider that the plan lacks,  except on a Standalone installation. The call changes data. You can repeat it with the same body. It returns  true if any key changed, and false if all keys were the same. Clearing the keys always returns true. If the  provider rejects the keys, the call clears all its keys and returns 400. It also returns 400 if `name` or  `props` is missing. A key with no name, no value, or a too long value also returns 400.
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
     - parameter saveAuthKeysRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func saveAuthKeysWithRequestBuilder(saveAuthKeysRequestDto: SaveAuthKeysRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/authservice"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: saveAuthKeysRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Test external database connection
     
     See also:
     REST API Reference for testExternalDatabaseConnection Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/test-external-database-connection/
     - parameter externalDatabaseConnectionRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ConnectionTestResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func testExternalDatabaseConnection(externalDatabaseConnectionRequestDto: ExternalDatabaseConnectionRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ConnectionTestResultWrapper {
        return try await testExternalDatabaseConnectionWithRequestBuilder(externalDatabaseConnectionRequestDto: externalDatabaseConnectionRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Test external database connection
     
     See also:
     REST API Reference for testExternalDatabaseConnection Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/test-external-database-connection/
     
     - POST /api/2.0/settings/authservice/externaldb/test
     - Tests a connection to an external database with the settings of the body. The call saves nothing. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call is read-only. A failed connection is not an HTTP error. The call returns 200 with `success` false and the  reason in `error`. On SaaS, an SQLite database always fails this way.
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
     - parameter externalDatabaseConnectionRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ConnectionTestResultWrapper> 
     */
    open class func testExternalDatabaseConnectionWithRequestBuilder(externalDatabaseConnectionRequestDto: ExternalDatabaseConnectionRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ConnectionTestResultWrapper> {
        let localVariablePath = "/api/2.0/settings/authservice/externaldb/test"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: externalDatabaseConnectionRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ConnectionTestResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
