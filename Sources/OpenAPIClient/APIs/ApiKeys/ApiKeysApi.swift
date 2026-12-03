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

open class ApiKeysApi {

    /**
     Create a user API key
     
     See also:
     REST API Reference for createApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-api-key/
     - parameter createApiKeyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ApiKeyResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createApiKey(createApiKeyRequestDto: CreateApiKeyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ApiKeyResponseWrapper {
        return try await createApiKeyWithRequestBuilder(createApiKeyRequestDto: createApiKeyRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a user API key
     
     See also:
     REST API Reference for createApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-api-key/
     
     - POST /api/2.0/keys
     - Creates an API key that authenticates requests as the caller.  Any signed-in user can call it, except a guest. A guest gets 403.  If the portal limits developer tools to DocSpace admins, other callers also get 403.  The call changes data. Do not repeat it. Each call creates a new key.  The response has the full secret in `key`. No other call returns it, so store it now.  Send it in the `Authorization` header as `Bearer sk-...`.  Pass `*` or leave out `permissions` to create a key without scope restrictions.  By default, the limit is 5 calls in 15 minutes per user. More calls return 429.  The call returns 400 if `name` is missing, empty, or too long, or if `expiresInDays` is out of range.  It also returns 400 if `permissions` is empty or has an unknown scope.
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
     - parameter createApiKeyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ApiKeyResponseWrapper> 
     */
    open class func createApiKeyWithRequestBuilder(createApiKeyRequestDto: CreateApiKeyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ApiKeyResponseWrapper> {
        let localVariablePath = "/api/2.0/keys"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createApiKeyRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ApiKeyResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete an API key
     
     See also:
     REST API Reference for deleteApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-api-key/
     - parameter keyId: (path) The ID of the key to delete, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteApiKey(keyId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await deleteApiKeyWithRequestBuilder(keyId: keyId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete an API key
     
     See also:
     REST API Reference for deleteApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-api-key/
     
     - DELETE /api/2.0/keys/{keyId}
     - Deletes an API key. The key stops authenticating requests immediately.  Requires the creator of the key or a DocSpace admin. Other callers get 403.  The call cannot be undone, and a repeated call returns 404.  It always returns `true`.  To stop a key for a time, set `isActive` to false with `PUT api/2.0/keys/{keyId}`.  To get a new key, use `POST api/2.0/keys`.  If no key has this ID, the call returns 404.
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
     - parameter keyId: (path) The ID of the key to delete, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func deleteApiKeyWithRequestBuilder(keyId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/keys/{keyId}"
        let keyIdPreEscape = "\(APIHelper.mapValueToPathItem(keyId))"
        let keyIdPostEscape = keyIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{keyId}", with: keyIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get API key permissions
     
     See also:
     REST API Reference for getAllPermissions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-permissions/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAllPermissions(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper {
        return try await getAllPermissionsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get API key permissions
     
     See also:
     REST API Reference for getAllPermissions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-permissions/
     
     - GET /api/2.0/keys/permissions
     - Returns every scope that the `permissions` array of an API key accepts.  Use these values in `POST api/2.0/keys` and `PUT api/2.0/keys/{keyId}`.  Those calls accept no other value.  Any signed-in user can call it, except a guest. A guest gets 403.  The call is read-only.  The list is in alphabetical order and the same for every caller.  Besides the scopes of each area, it has `*:read`, `*:write`, and `*`.  The value `*` means a key without scope restrictions.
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
     - returns: RequestBuilder<StringArrayWrapper> 
     */
    open class func getAllPermissionsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringArrayWrapper> {
        let localVariablePath = "/api/2.0/keys/permissions"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the current API key
     
     See also:
     REST API Reference for getApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-key/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ApiKeyResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getApiKey(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ApiKeyResponseWrapper {
        return try await getApiKeyWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the current API key
     
     See also:
     REST API Reference for getApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-key/
     
     - GET /api/2.0/keys/@self
     - Returns the API key that authenticated this request.  So a key holder can read its scopes, expiry, and state without knowing its ID.  Send the key in the `Authorization` header as `Bearer sk-...`.  Any key can call it, whatever its scopes.  If the request uses a cookie or a user token, the call returns 400.  The call is read-only.  To read other keys, use `GET api/2.0/keys`.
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
     - returns: RequestBuilder<ApiKeyResponseWrapper> 
     */
    open class func getApiKeyWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ApiKeyResponseWrapper> {
        let localVariablePath = "/api/2.0/keys/@self"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ApiKeyResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the API keys
     
     See also:
     REST API Reference for getApiKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-keys/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ApiKeyResponseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getApiKeys(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ApiKeyResponseArrayWrapper {
        return try await getApiKeysWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the API keys
     
     See also:
     REST API Reference for getApiKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-api-keys/
     
     - GET /api/2.0/keys
     - Returns the API keys that the caller can see.  A DocSpace admin gets every key of the portal. Other users get only the keys they created.  Any signed-in user can call it, except a guest. A guest gets 403.  The call is read-only.  The list includes expired and deactivated keys, so check `expiresAt` and `isActive`.  For a user, an empty list means they created no keys, not that the portal has none.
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
     - returns: RequestBuilder<ApiKeyResponseArrayWrapper> 
     */
    open class func getApiKeysWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ApiKeyResponseArrayWrapper> {
        let localVariablePath = "/api/2.0/keys"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ApiKeyResponseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update an API key
     
     See also:
     REST API Reference for updateApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-api-key/
     - parameter keyId: (path) The ID of the key to update, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`.      - parameter updateApiKeyRequest: (body) The fields to change. Every field is optional and the ones that are left out keep their current values, so an  empty object changes nothing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateApiKey(keyId: UUID, updateApiKeyRequest: UpdateApiKeyRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await updateApiKeyWithRequestBuilder(keyId: keyId, updateApiKeyRequest: updateApiKeyRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update an API key
     
     See also:
     REST API Reference for updateApiKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-api-key/
     
     - PUT /api/2.0/keys/{keyId}
     - Renames an API key, replaces its scopes, or turns it on or off. The secret stays the same.  Requires the creator of the key or a DocSpace admin. Other callers get 403.  While developer tools are limited to administrators, only a DocSpace admin can change a key.  The call changes data. You can repeat it with the same body.  It changes only the fields in the body.  A `permissions` list that contains `*` removes all scope restrictions.  With `isActive` set to false, the key stops authenticating requests but stays in the list.  The call returns `true` after a change.  For an expired key, it changes nothing and returns `false`.  To remove a key for good, use `DELETE api/2.0/keys/{keyId}`.  If no key has this ID, the call returns 404.  The call returns 400 if the name is empty, has only spaces, or is too long.  It also returns 400 if `permissions` is empty or has an unknown scope.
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
     - parameter keyId: (path) The ID of the key to update, taken from the route. Read it from the `id` of an entry of  `GET api/2.0/keys` - it is not the secret and not the `keyPostfix`. 
     - parameter updateApiKeyRequest: (body) The fields to change. Every field is optional and the ones that are left out keep their current values, so an  empty object changes nothing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func updateApiKeyWithRequestBuilder(keyId: UUID, updateApiKeyRequest: UpdateApiKeyRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/keys/{keyId}"
        let keyIdPreEscape = "\(APIHelper.mapValueToPathItem(keyId))"
        let keyIdPostEscape = keyIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{keyId}", with: keyIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateApiKeyRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
