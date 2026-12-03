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

open class SecurityActiveConnectionsApi {

    /**
     Get active connections
     
     See also:
     REST API Reference for getAllActiveConnections Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-active-connections/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ActiveConnectionsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAllActiveConnections(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ActiveConnectionsWrapper {
        return try await getAllActiveConnectionsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get active connections
     
     See also:
     REST API Reference for getAllActiveConnections Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-active-connections/
     
     - GET /api/2.0/security/activeconnections
     - Returns the active connections of the calling user on this portal. Each item is an active sign-in from the last  year, except one case without a cookie. Any signed-in user can call it, including a guest. The list never shows  other users' connections, even to a DocSpace admin. The call is read-only. Items come newest first. If the  request has a portal cookie, its connection comes first. That item shows the browser, platform, IP address, and  location of this request. The `loginEvent` field holds the ID of that connection. Without the cookie, for  example with a token in the `Authorization` header, `loginEvent` is 0. Then, if the user has no active  connections, the list has one item for this request. To end one connection, pass its `id` to `PUT  api/2.0/security/activeconnections/logout/{loginEventId}`.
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
     - returns: RequestBuilder<ActiveConnectionsWrapper> 
     */
    open class func getAllActiveConnectionsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ActiveConnectionsWrapper> {
        let localVariablePath = "/api/2.0/security/activeconnections"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ActiveConnectionsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Log out one connection
     
     See also:
     REST API Reference for logOutActiveConnection Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-active-connection/
     - parameter loginEventId: (path) The sign-in to act on, by login event ID. Take it from the `id` of an item of  `GET api/2.0/security/activeconnections`, which also marks the connection the caller is using, so a client  can avoid picking its own. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func logOutActiveConnection(loginEventId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await logOutActiveConnectionWithRequestBuilder(loginEventId: loginEventId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Log out one connection
     
     See also:
     REST API Reference for logOutActiveConnection Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-active-connection/
     
     - PUT /api/2.0/security/activeconnections/logout/{loginEventId}
     - Ends one active connection of a user on this portal.  Its token and cookie stop working, and this cannot be undone.  Other connections stay open.  Take `loginEventId` from the `id` of an item of `GET api/2.0/security/activeconnections`.  The `loginEvent` field of that call shows your own connection, so you can avoid ending it.  Any signed-in user can end their own connections, including a guest.  Only a DocSpace admin can end a connection of another user.  Other callers get 403.  The call returns `true` when it ended the connection.  It returns `false` if this portal has no such active connection or the call failed.  So a repeated call returns `false`.  To end all other connections in one call, use `PUT api/2.0/security/activeconnections/logoutallexceptthis`.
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
     - parameter loginEventId: (path) The sign-in to act on, by login event ID. Take it from the `id` of an item of  `GET api/2.0/security/activeconnections`, which also marks the connection the caller is using, so a client  can avoid picking its own. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func logOutActiveConnectionWithRequestBuilder(loginEventId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/security/activeconnections/logout/{loginEventId}"
        let loginEventIdPreEscape = "\(APIHelper.mapValueToPathItem(loginEventId))"
        let loginEventIdPostEscape = loginEventIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{loginEventId}", with: loginEventIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Log out and reset password
     
     See also:
     REST API Reference for logOutAllActiveConnectionsChangePassword Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-all-active-connections-change-password/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func logOutAllActiveConnectionsChangePassword(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await logOutAllActiveConnectionsChangePasswordWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Log out and reset password
     
     See also:
     REST API Reference for logOutAllActiveConnectionsChangePassword Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-all-active-connections-change-password/
     
     - PUT /api/2.0/security/activeconnections/logoutallchangepassword
     - Ends all active connections of the calling user and returns a link to set a new password.  Use it after a suspicious sign-in.  Any signed-in user can call it for their own account, including a guest.  To end the connections of another user, use `PUT api/2.0/security/activeconnections/logoutall/{userId}`.  Every token and cookie issued to the user before the call stops working.  This cannot be undone.  The response sets a new auth cookie, so a cookie-based caller stays signed in.  The call does not change the password or email the link.  The link opens the page that sets the new password through `PUT api/2.0/people/{userId}/password`.  You can repeat the call, but each call makes the earlier link invalid.  Repeat it with the new cookie, not with the first token.  If the call fails, it still returns 200 with an empty result, so call it again.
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
    open class func logOutAllActiveConnectionsChangePasswordWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/security/activeconnections/logoutallchangepassword"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Log out a user everywhere
     
     See also:
     REST API Reference for logOutAllActiveConnectionsForUser Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-all-active-connections-for-user/
     - parameter userId: (path) The portal account the operation acts on, by user ID as `GET api/2.0/people` reports it. Acting on an account  other than the caller's own generally needs administrator rights. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func logOutAllActiveConnectionsForUser(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await logOutAllActiveConnectionsForUserWithRequestBuilder(userId: userId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Log out a user everywhere
     
     See also:
     REST API Reference for logOutAllActiveConnectionsForUser Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-all-active-connections-for-user/
     
     - PUT /api/2.0/security/activeconnections/logoutall/{userId}
     - Ends all active connections of one portal user.  Every token and cookie issued to that user before the call stops working.  This cannot be undone.  Any signed-in user can end their own connections, including a guest.  Only a DocSpace admin can end the connections of another user.  Other callers get 403.  You can repeat the call.  A user with no connections, or an unknown ID, also returns 200.  The response has no body.  If callers end their own connections, the response sets a new auth cookie, so they stay signed in.  The account stays active, and the password stays valid.  To keep the current connection, use `PUT api/2.0/security/activeconnections/logoutallexceptthis`.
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
     - parameter userId: (path) The portal account the operation acts on, by user ID as `GET api/2.0/people` reports it. Acting on an account  other than the caller's own generally needs administrator rights. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func logOutAllActiveConnectionsForUserWithRequestBuilder(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/security/activeconnections/logoutall/{userId}"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Log out other connections
     
     See also:
     REST API Reference for logOutAllExceptThisConnection Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-all-except-this-connection/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func logOutAllExceptThisConnection(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await logOutAllExceptThisConnectionWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Log out other connections
     
     See also:
     REST API Reference for logOutAllExceptThisConnection Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/log-out-all-except-this-connection/
     
     - PUT /api/2.0/security/activeconnections/logoutallexceptthis
     - Ends all active connections of the calling user except the connection of this request.  Any signed-in user can call it, including a guest.  The call keeps the connection in the portal cookie of the request.  Without the cookie, for example with a token in the `Authorization` header, it ends every connection.  To see which connection stays, first read `loginEvent` of `GET api/2.0/security/activeconnections`.  The tokens and cookies of the ended connections stop working.  This cannot be undone, but you can repeat the call.  It returns the display name of the calling user.  If the call fails, it still returns 200 with an empty result.  Then you cannot tell which connections it ended.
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
    open class func logOutAllExceptThisConnectionWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/security/activeconnections/logoutallexceptthis"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
