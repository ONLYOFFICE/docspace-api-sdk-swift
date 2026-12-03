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

open class RoomsPrivacyRoomApi {

    /**
     Delete an encryption key
     
     See also:
     REST API Reference for deleteKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-keys/
     - parameter id: (path) The pair to delete, taken from the `id` of an entry of `GET api/2.0/privacyroom/keys`. Only the caller's own  pairs can be named here. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteKeys(id: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteKeysWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete an encryption key
     
     See also:
     REST API Reference for deleteKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-keys/
     
     - DELETE /api/2.0/privacyroom/keys/{id}
     - Deletes one encryption key pair of the calling user. The other pairs stay unchanged. Any signed-in user can call  it, except a guest. A guest gets 403. The deletion cannot be undone, and a repeated call returns 404. The call  returns 204 with no body. Before DocSpace 4.0, it returned 200 with the remaining keys. To read the remaining  keys, use `GET api/2.0/privacyroom/keys`. After the caller deletes the last key,  `GET api/2.0/privacyroom/{roomId}/access` returns 403 for all their private rooms. The rooms and their content  stay unchanged. To restore access, create a key with `POST api/2.0/privacyroom/keys`. If the caller has no  pair with this `id`, the call returns 404. A malformed `id` returns 400.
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
     - parameter id: (path) The pair to delete, taken from the `id` of an entry of `GET api/2.0/privacyroom/keys`. Only the caller's own  pairs can be named here. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteKeysWithRequestBuilder(id: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/privacyroom/keys/{id}"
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

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get public keys of room invitees
     
     See also:
     REST API Reference for getRoomCandidateKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-candidate-keys/
     - parameter roomId: (path) The private room the people are invited to. Take it from the `id` of the room returned by  `POST api/2.0/files/rooms` or listed by `GET api/2.0/files/rooms`.      - parameter userIds: (query) The people to read the keys of, repeated once per user (`userIds=...&userIds=...`). Take each from the `id` of  a user returned by `GET api/2.0/people`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EncryptionKeyArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomCandidateKeys(roomId: Int, userIds: [UUID]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EncryptionKeyArrayWrapper {
        return try await getRoomCandidateKeysWithRequestBuilder(roomId: roomId, userIds: userIds, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get public keys of room invitees
     
     See also:
     REST API Reference for getRoomCandidateKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-candidate-keys/
     
     - GET /api/2.0/privacyroom/{roomId}/access/candidates
     - Returns the public encryption keys of users that you plan to invite to a private room. Use them to encrypt the  file keys of the room for these users before you invite them. Requires the right to change the access of the  room, which the room owner and room managers have. Other callers get 403. A DocSpace admin who is not a member  also gets 403. It also returns 403 for an archived room. The call is read-only and invites nobody. To invite  the users, use `PUT api/2.0/files/rooms/{id}/share`. The answer has one entry per key and never includes  `privateKeyEnc`, even for the caller. It has no entry for a user without a key, a guest, a disabled user, or an  unknown user. A user without a key must first create one with `POST api/2.0/privacyroom/keys`. The call counts  a repeated user ID once. Without `userIds`, it returns an empty list. To get the keys of current members, use  `GET api/2.0/privacyroom/{roomId}/access`. The call returns 400 if the room is not private or `roomId` is a  folder inside a room. A malformed user ID also returns 400. If the room is unknown, the call returns 404.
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
     - parameter roomId: (path) The private room the people are invited to. Take it from the `id` of the room returned by  `POST api/2.0/files/rooms` or listed by `GET api/2.0/files/rooms`. 
     - parameter userIds: (query) The people to read the keys of, repeated once per user (`userIds=...&userIds=...`). Take each from the `id` of  a user returned by `GET api/2.0/people`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EncryptionKeyArrayWrapper> 
     */
    open class func getRoomCandidateKeysWithRequestBuilder(roomId: Int, userIds: [UUID]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EncryptionKeyArrayWrapper> {
        var localVariablePath = "/api/2.0/privacyroom/{roomId}/access/candidates"
        let roomIdPreEscape = "\(APIHelper.mapValueToPathItem(roomId))"
        let roomIdPostEscape = roomIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{roomId}", with: roomIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIds": (wrappedValue: userIds?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EncryptionKeyArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get missing file keys of a room
     
     See also:
     REST API Reference for getRoomMissingFileKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-missing-file-keys/
     - parameter roomId: (path) The private room to check. Take it from the `id` of the room returned by `POST api/2.0/files/rooms` or listed by  `GET api/2.0/files/rooms`.      - parameter userIds: (query) The people to check, repeated once per user (`userIds=...&userIds=...`). Take each from the `id` of a user  returned by `GET api/2.0/people`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomMissingFileKeysArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomMissingFileKeys(roomId: Int, userIds: [UUID]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomMissingFileKeysArrayWrapper {
        return try await getRoomMissingFileKeysWithRequestBuilder(roomId: roomId, userIds: userIds, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get missing file keys of a room
     
     See also:
     REST API Reference for getRoomMissingFileKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-missing-file-keys/
     
     - GET /api/2.0/privacyroom/{roomId}/access/missing
     - Returns the encrypted files of a private room that each user cannot open yet, in all folders of the room. An app  then writes only the missing keys with `PUT api/2.0/files/{fileId}/access`. With `userIds`, the call checks  these users, members or not, and the links of the room named there. Without `userIds`, it checks the room owner,  the members, and every working external link in the room. A link is checked only for the files it opens, and its  entry has `isLink` true. Before you change the room owner with `POST api/2.0/files/owner`, check the new owner  here. That call refuses a new owner who misses a key. Requires the right to change the access of the room, which  the room owner and room managers have. Other callers get 403. A DocSpace admin who is not a member also gets  403. It also returns 403 for an archived room. The call is read-only. The answer has one entry per user who  misses a key. An empty list means that no key is missing. The call skips files stored without encryption and IDs  of unknown users. The call returns 400 if the room is not private or `roomId` is a folder inside a room. A  malformed user ID also returns 400. If the room is unknown, the call returns 404.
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
     - parameter roomId: (path) The private room to check. Take it from the `id` of the room returned by `POST api/2.0/files/rooms` or listed by  `GET api/2.0/files/rooms`. 
     - parameter userIds: (query) The people to check, repeated once per user (`userIds=...&userIds=...`). Take each from the `id` of a user  returned by `GET api/2.0/people`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomMissingFileKeysArrayWrapper> 
     */
    open class func getRoomMissingFileKeysWithRequestBuilder(roomId: Int, userIds: [UUID]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomMissingFileKeysArrayWrapper> {
        var localVariablePath = "/api/2.0/privacyroom/{roomId}/access/missing"
        let roomIdPreEscape = "\(APIHelper.mapValueToPathItem(roomId))"
        let roomIdPostEscape = roomIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{roomId}", with: roomIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIds": (wrappedValue: userIds?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomMissingFileKeysArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get own encryption keys
     
     See also:
     REST API Reference for getUserKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-keys/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: EncryptionKeyArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getUserKeys(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EncryptionKeyArrayWrapper {
        return try await getUserKeysWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get own encryption keys
     
     See also:
     REST API Reference for getUserKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-keys/
     
     - GET /api/2.0/privacyroom/keys
     - Returns every encryption key pair of the calling user, including the encrypted private half. Any signed-in user  can call it. The call is read-only. If the caller has no key yet, the answer is an empty list or has no body. A  guest cannot create keys, so a guest gets this empty answer unless they had keys before. A user without a key  cannot be invited to a private room. To create a key, use `POST api/2.0/privacyroom/keys`. To get the keys of a  private room, use `GET api/2.0/privacyroom/{roomId}/access`. To get the keys of one file, use `GET  api/2.0/files/file/{fileId}/publickeys`.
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
     - returns: RequestBuilder<EncryptionKeyArrayWrapper> 
     */
    open class func getUserKeysWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EncryptionKeyArrayWrapper> {
        let localVariablePath = "/api/2.0/privacyroom/keys"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EncryptionKeyArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get private room access keys
     
     See also:
     REST API Reference for getUserKeysForRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-keys-for-room/
     - parameter roomId: (path) The private room whose access keys are read. Take it from the `id` of the room returned by  `POST api/2.0/files/rooms` or listed by `GET api/2.0/files/rooms`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EncryptionKeyArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getUserKeysForRoom(roomId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EncryptionKeyArrayWrapper {
        return try await getUserKeysForRoomWithRequestBuilder(roomId: roomId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get private room access keys
     
     See also:
     REST API Reference for getUserKeysForRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-user-keys-for-room/
     
     - GET /api/2.0/privacyroom/{roomId}/access
     - Returns the encryption keys of all members of a private room, one entry per key. An app uses them to encrypt a  file key for every member. Requires membership in the room, with any access level, and a key of the caller's  own. Other callers get 403. A DocSpace admin who is not a member also gets 403. The call is read-only. Only the  caller's own entries include `privateKeyEnc`. The call skips entries without a public key. Each working external  link of the room or of an item in it adds one entry with `isLink` true. A link entry carries the link's id and  public key, never `privateKeyEnc`. A revoked or expired link is not listed. An archived private room still  returns its keys. To get the keys of one file, use `GET api/2.0/files/file/{fileId}/publickeys`. To get the keys  of users before you invite them, use `GET api/2.0/privacyroom/{roomId}/access/candidates`. If the room is not  private, the call returns 400. If the room is unknown or in Trash, the call returns 404.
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
     - parameter roomId: (path) The private room whose access keys are read. Take it from the `id` of the room returned by  `POST api/2.0/files/rooms` or listed by `GET api/2.0/files/rooms`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EncryptionKeyArrayWrapper> 
     */
    open class func getUserKeysForRoomWithRequestBuilder(roomId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EncryptionKeyArrayWrapper> {
        var localVariablePath = "/api/2.0/privacyroom/{roomId}/access"
        let roomIdPreEscape = "\(APIHelper.mapValueToPathItem(roomId))"
        let roomIdPostEscape = roomIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{roomId}", with: roomIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EncryptionKeyArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Rotate an encryption key
     
     See also:
     REST API Reference for replaceKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/replace-key/
     - parameter encryptionKeyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EncryptionKeyArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func replaceKey(encryptionKeyRequestDto: EncryptionKeyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EncryptionKeyArrayWrapper {
        return try await replaceKeyWithRequestBuilder(encryptionKeyRequestDto: encryptionKeyRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Rotate an encryption key
     
     See also:
     REST API Reference for replaceKey Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/replace-key/
     
     - PUT /api/2.0/privacyroom/keys
     - Replaces the key material of one encryption key pair of the calling user. The call finds the pair by `id` and  leaves the other pairs unchanged. Without `id`, it replaces the pair with the all-zero `id`. The call replaces  both halves, so send the private half even when it does not change. Any signed-in user can call it, except a  guest. A guest gets 403. The call changes data, and you can repeat it with the same body. It returns every key  the caller holds after the change. After this call, `GET api/2.0/privacyroom/{roomId}/access` returns the new  public half. To create a pair, use `POST api/2.0/privacyroom/keys`. If the caller has no pair with this `id`,  the call returns 404. The call returns 400 if the body is missing, `publicKey` or `privateKeyEnc` is blank, or  a key is too long. A malformed `id` also returns 400. A 400 leaves the stored pair unchanged.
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
     - parameter encryptionKeyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EncryptionKeyArrayWrapper> 
     */
    open class func replaceKeyWithRequestBuilder(encryptionKeyRequestDto: EncryptionKeyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EncryptionKeyArrayWrapper> {
        let localVariablePath = "/api/2.0/privacyroom/keys"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: encryptionKeyRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EncryptionKeyArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create an encryption key
     
     See also:
     REST API Reference for setKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-keys/
     - parameter encryptionKeyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EncryptionKeyArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setKeys(encryptionKeyRequestDto: EncryptionKeyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EncryptionKeyArrayWrapper {
        return try await setKeysWithRequestBuilder(encryptionKeyRequestDto: encryptionKeyRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create an encryption key
     
     See also:
     REST API Reference for setKeys Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-keys/
     
     - POST /api/2.0/privacyroom/keys
     - Creates an encryption key pair for the calling user. A user needs at least one key before anyone can invite  them to a private room. Any signed-in user can call it, except a guest. A guest gets 403. The call changes data,  and a repeated call with the same `id` returns 409. A body without `id` uses the all-zero `id`, so its repeat  also returns 409. It returns 201 with every key the caller now holds. Before DocSpace 4.0, it returned 200 with  the same body. To change an existing pair, use `PUT api/2.0/privacyroom/keys`. The call returns 400 if the body  is missing, `publicKey` or `privateKeyEnc` is blank, or a key is too long. A malformed `id` also returns 400.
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
     - parameter encryptionKeyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EncryptionKeyArrayWrapper> 
     */
    open class func setKeysWithRequestBuilder(encryptionKeyRequestDto: EncryptionKeyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EncryptionKeyArrayWrapper> {
        let localVariablePath = "/api/2.0/privacyroom/keys"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: encryptionKeyRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EncryptionKeyArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
