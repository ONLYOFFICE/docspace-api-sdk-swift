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

open class RoomsGroupsApi {

    /**
     Add a new room group
     
     See also:
     REST API Reference for addRoomGroup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-room-group/
     - parameter roomGroupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomGroupWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func addRoomGroup(roomGroupRequestDto: RoomGroupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomGroupWrapper {
        return try await addRoomGroupWithRequestBuilder(roomGroupRequestDto: roomGroupRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Add a new room group
     
     See also:
     REST API Reference for addRoomGroup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-room-group/
     
     - POST /api/2.0/files/group
     - Creates a room group, a personal collection of rooms with a name and an icon. Other members of the portal never  see the group. Any signed-in user can call it, including a guest. The call checks read access to each listed  room. It changes data. Do not repeat it. Each call creates another group. The call returns 400 for a blank or  too long name, or an unknown icon. It also returns 400 if `searchArea` is not `Active`, `Forms`, or  `PrivateRooms`. It also returns 400 for a malformed room identifier or a disconnected storage account. An empty  `rooms` list returns 403. If no listed room can be added, the call creates no group. It returns 403 if a listed  identifier exists but is not a room the caller can read. If all existing rooms are readable but in the other  section, it returns 400. If no listed room exists, it returns 404. A string identifier that names no third-party  storage also returns 404. If only some rooms can be added, the call creates the group with them but returns 403.  So read `GET api/2.0/files/group` before you retry.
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
     - parameter roomGroupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomGroupWrapper> 
     */
    open class func addRoomGroupWithRequestBuilder(roomGroupRequestDto: RoomGroupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomGroupWrapper> {
        let localVariablePath = "/api/2.0/files/group"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomGroupRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomGroupWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change room group icon
     
     See also:
     REST API Reference for changeRoomGroupIcon Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-room-group-icon/
     - parameter id: (path) The room group to re-icon, identified by the value `GET api/2.0/files/group` reports for it. A group of  another account cannot be addressed and reads as missing.      - parameter iconRequest: (body) The icon to give the group. A body that leaves the icon out is accepted and changes nothing. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomGroupWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeRoomGroupIcon(id: Int, iconRequest: IconRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomGroupWrapper {
        return try await changeRoomGroupIconWithRequestBuilder(id: id, iconRequest: iconRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change room group icon
     
     See also:
     REST API Reference for changeRoomGroupIcon Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-room-group-icon/
     
     - POST /api/2.0/files/group/{id}/icon
     - Changes the icon of a room group of the caller. Any signed-in user can call it, including a guest. A missing  group or a group of another account returns 404, even for a DocSpace admin. The call changes data. You can repeat it with the same body. An empty `icon` removes the icon, and a null or missing  `icon` changes nothing. The call returns 400 if `icon` is neither a built-in cover nor an empty string. It  also returns 400 if the body is missing or is not JSON.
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
     - parameter id: (path) The room group to re-icon, identified by the value `GET api/2.0/files/group` reports for it. A group of  another account cannot be addressed and reads as missing. 
     - parameter iconRequest: (body) The icon to give the group. A body that leaves the icon out is accepted and changes nothing. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomGroupWrapper> 
     */
    open class func changeRoomGroupIconWithRequestBuilder(id: Int, iconRequest: IconRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomGroupWrapper> {
        var localVariablePath = "/api/2.0/files/group/{id}/icon"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: iconRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomGroupWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a room group
     
     See also:
     REST API Reference for deleteRoomGroup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-group/
     - parameter id: (path) The room group to act on, identified by the value `GET api/2.0/files/group` reports for it. A group of another  account cannot be addressed and reads as missing.      - parameter includeMembers: (query) Whether the rooms of the group are listed in the answer: true fills the `rooms` array, false leaves it out and  reports only how many there are in `totalRooms`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRoomGroup(id: Int, includeMembers: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteRoomGroupWithRequestBuilder(id: id, includeMembers: includeMembers, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a room group
     
     See also:
     REST API Reference for deleteRoomGroup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-group/
     
     - DELETE /api/2.0/files/group/{id}
     - Deletes a room group of the caller. The rooms of the group, their content, and their shares stay unchanged.  Any signed-in user can call it, including a guest. If the group belongs to another account, the call returns  403, even for a DocSpace admin. The call cannot be undone, and a repeated call returns 404. If the group does  not exist, the call returns 404. The response body is empty. The call ignores `includeMembers`. To keep the  list of rooms, read the group first with `GET api/2.0/files/group/{id}`.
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
     - parameter id: (path) The room group to act on, identified by the value `GET api/2.0/files/group` reports for it. A group of another  account cannot be addressed and reads as missing. 
     - parameter includeMembers: (query) Whether the rooms of the group are listed in the answer: true fills the `rooms` array, false leaves it out and  reports only how many there are in `totalRooms`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteRoomGroupWithRequestBuilder(id: Int, includeMembers: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/group/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "includeMembers": (wrappedValue: includeMembers?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get room group info
     
     See also:
     REST API Reference for getRoomGroupInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-group-info/
     - parameter id: (path) The room group to act on, identified by the value `GET api/2.0/files/group` reports for it. A group of another  account cannot be addressed and reads as missing.      - parameter includeMembers: (query) Whether the rooms of the group are listed in the answer: true fills the `rooms` array, false leaves it out and  reports only how many there are in `totalRooms`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomGroupWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomGroupInfo(id: Int, includeMembers: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomGroupWrapper {
        return try await getRoomGroupInfoWithRequestBuilder(id: id, includeMembers: includeMembers, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get room group info
     
     See also:
     REST API Reference for getRoomGroupInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-group-info/
     
     - GET /api/2.0/files/group/{id}
     - Returns one room group of the caller with its rooms. Any signed-in user can call it, including a guest. A  missing group or a group of another account returns 404, even for a DocSpace admin. The call is read-only. With `includeMembers` set to false, `rooms` is null, but `totalRooms` is still filled. The  `rooms` list skips archived rooms, rooms of the other section, and rooms the caller can no longer read. The  `totalRooms` count uses the same rule. A skipped room returns after it leaves the archive or the caller gets  access again. Rooms stored in the portal come before rooms of third-party storages.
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
     - parameter id: (path) The room group to act on, identified by the value `GET api/2.0/files/group` reports for it. A group of another  account cannot be addressed and reads as missing. 
     - parameter includeMembers: (query) Whether the rooms of the group are listed in the answer: true fills the `rooms` array, false leaves it out and  reports only how many there are in `totalRooms`. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomGroupWrapper> 
     */
    open class func getRoomGroupInfoWithRequestBuilder(id: Int, includeMembers: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomGroupWrapper> {
        var localVariablePath = "/api/2.0/files/group/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "includeMembers": (wrappedValue: includeMembers?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomGroupWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     List room groups
     
     See also:
     REST API Reference for getRoomGroups Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-groups/
     - parameter includeMembers: (query) Whether the rooms of each group are listed in the answer: true fills the `rooms` array of every entry, false  leaves it out and reports only how many there are in `totalRooms`. (optional)     - parameter searchArea: (query) The section to list the groups of: Active for Rooms and Forms for Forms. Active when omitted. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomGroupArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomGroups(includeMembers: Bool? = nil, searchArea: SearchArea? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomGroupArrayWrapper {
        return try await getRoomGroupsWithRequestBuilder(includeMembers: includeMembers, searchArea: searchArea, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     List room groups
     
     See also:
     REST API Reference for getRoomGroups Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-groups/
     
     - GET /api/2.0/files/group
     - Returns the room groups of the caller in the section of `searchArea`, each with its rooms. Groups  of other members never appear, even for a DocSpace admin. Any signed-in user can call it, including a guest. The  call is read-only. The list has no paging or total, and its order is not fixed. An empty array means the caller  has no groups in this section. With `includeMembers` set to false, `rooms` is null in every entry, but  `totalRooms` is still filled. Each `rooms` list skips archived rooms, rooms of the other section, and rooms the  caller can no longer read. The `totalRooms` count uses the same rule. A skipped room returns after it leaves the  archive or the caller gets access again. If `searchArea` is not `Active`, `Forms`, or `PrivateRooms`, the call  returns 400. To get one group, use `GET api/2.0/files/group/{id}`.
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
     - parameter includeMembers: (query) Whether the rooms of each group are listed in the answer: true fills the `rooms` array of every entry, false  leaves it out and reports only how many there are in `totalRooms`. (optional)
     - parameter searchArea: (query) The section to list the groups of: Active for Rooms and Forms for Forms. Active when omitted. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomGroupArrayWrapper> 
     */
    open class func getRoomGroupsWithRequestBuilder(includeMembers: Bool? = nil, searchArea: SearchArea? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomGroupArrayWrapper> {
        let localVariablePath = "/api/2.0/files/group"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "includeMembers": (wrappedValue: includeMembers?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "searchArea": (wrappedValue: searchArea?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomGroupArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update room group
     
     See also:
     REST API Reference for updateRoomGroup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room-group/
     - parameter id: (path) The room group to change, identified by the value `GET api/2.0/files/group` reports for it. A group of another  account cannot be addressed and reads as missing.      - parameter updateRoomGroupRequest: (body) The changes to apply. Carrying none of them leaves the group as it is, and each of them may be sent on its own  or together with the others. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomGroupWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateRoomGroup(id: Int, updateRoomGroupRequest: UpdateRoomGroupRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomGroupWrapper {
        return try await updateRoomGroupWithRequestBuilder(id: id, updateRoomGroupRequest: updateRoomGroupRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update room group
     
     See also:
     REST API Reference for updateRoomGroup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room-group/
     
     - PUT /api/2.0/files/group/{id}
     - Updates a room group of the caller. It can rename the group, add rooms, and remove rooms in one call. Any  signed-in user can call it, including a guest. A missing group or a group of another account returns 404, even  for a DocSpace admin. The call changes data. You can repeat it with the same body. It applies the name first,  then `roomsToAdd`, then `roomsToRemove`. A later failure does not undo the earlier steps. An empty body changes  nothing. If every field the body sends is null, the call returns 400. The call removes a linked room even  without access, unless an earlier step of the call fails. If no room of `roomsToAdd` can be added, the call  fails. It returns 403 if a listed identifier exists but is not a room the caller can read. If all existing rooms  are readable but in the other section, it returns 400. If no listed room exists, it returns 404. These rules  also apply to the identifiers of `roomsToRemove` that are not in the group, without the section check. If only  some rooms can be applied, the call applies them but returns 403. A string identifier that names no third-party  storage also returns 404. The call returns 400 for a blank or too long name, a malformed room identifier, or a  disconnected storage account.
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
     - parameter id: (path) The room group to change, identified by the value `GET api/2.0/files/group` reports for it. A group of another  account cannot be addressed and reads as missing. 
     - parameter updateRoomGroupRequest: (body) The changes to apply. Carrying none of them leaves the group as it is, and each of them may be sent on its own  or together with the others. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomGroupWrapper> 
     */
    open class func updateRoomGroupWithRequestBuilder(id: Int, updateRoomGroupRequest: UpdateRoomGroupRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomGroupWrapper> {
        var localVariablePath = "/api/2.0/files/group/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateRoomGroupRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomGroupWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
