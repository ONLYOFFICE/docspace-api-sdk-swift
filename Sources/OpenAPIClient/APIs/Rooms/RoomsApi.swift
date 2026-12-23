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

open class RoomsApi {

    /**
     Attach tags to a room
     
     See also:
     REST API Reference for addRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-room-tags/
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func addRoomTags(id: Int, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await addRoomTagsWithRequestBuilder(id: id, batchTagsRequestDto: batchTagsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Attach tags to a room
     
     See also:
     REST API Reference for addRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-room-tags/
     
     - PUT /api/2.0/files/rooms/{id}/tags
     - Adds tags to a room and returns the room with all its tags. All rooms of the portal share one set of tags. The  call creates each name that the portal does not have yet. Requires the room manager role in the room, or a  DocSpace admin. Other callers get 403. An archived room also returns 403. The call changes data, and you can  repeat it with the same body. It keeps the tags that the room already has. An empty list changes nothing. A  tag has no ID, so the call finds it by name. To list the existing names, use `GET api/2.0/files/tags`. The  call returns 400 for a null, blank, or too long name. If the room does not exist, the call returns 404. To  remove tags from a room, use `DELETE api/2.0/files/rooms/{id}/tags`. The tags then stay in the portal.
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
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func addRoomTagsWithRequestBuilder(id: Int, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/tags"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: batchTagsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Attach tags to a room (third-party storage)
     
     See also:
     REST API Reference for addRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-room-tags/
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func addRoomTags(id: String, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await addRoomTagsWithRequestBuilder(id: id, batchTagsRequestDto: batchTagsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Attach tags to a room (third-party storage)
     
     See also:
     REST API Reference for addRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-room-tags/
     
     - PUT /api/2.0/files/rooms/{id}/tags
     - Adds tags to a room and returns the room with all its tags. All rooms of the portal share one set of tags. The  call creates each name that the portal does not have yet. Requires the room manager role in the room, or a  DocSpace admin. Other callers get 403. An archived room also returns 403. The call changes data, and you can  repeat it with the same body. It keeps the tags that the room already has. An empty list changes nothing. A  tag has no ID, so the call finds it by name. To list the existing names, use `GET api/2.0/files/tags`. The  call returns 400 for a null, blank, or too long name. If the room does not exist, the call returns 404. To  remove tags from a room, use `DELETE api/2.0/files/rooms/{id}/tags`. The tags then stay in the portal.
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
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func addRoomTagsWithRequestBuilder(id: String, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/tags"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: batchTagsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Archive a room
     
     See also:
     REST API Reference for archiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/archive-room/
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func archiveRoom(id: Int, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationWrapper {
        return try await archiveRoomWithRequestBuilder(id: id, archiveRoomRequest: archiveRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Archive a room
     
     See also:
     REST API Reference for archiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/archive-room/
     
     - PUT /api/2.0/files/rooms/{id}/archive
     - Starts a background job that moves a room to the Archive section, and returns the job record. Members can still  read an archived room. Only deleting or unarchiving the room changes it. No one can create, rename, or edit  files in it, or change its settings, tags, logo, or links. Requires the room manager role in the room. Other  callers get 403. A DocSpace admin without an invitation also gets 403. The call queues work. Repeat `GET  api/2.0/files/fileops` until `finished` is true. You can repeat the call on an archived room. The `deleteAfter`  field sets only how long the finished record stays. A room of the AI hub section cannot be archived and returns  403. To remove one, use `DELETE api/2.0/files/rooms/{id}`. A folder that is not a room also returns 403.  A room with a file that is locked or being edited also returns 403. If the room does not exist or is a room  template, the call returns 404. If a string `id` points to a storage account that is not connected, the call  returns 400. To restore the room, use `PUT api/2.0/files/rooms/{id}/unarchive`.  Raises the `room.archived` webhook once the queued operation moves the room to the archive, for an AI agent as well.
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
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationWrapper> 
     */
    open class func archiveRoomWithRequestBuilder(id: Int, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/archive"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: archiveRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Archive a room (third-party storage)
     
     See also:
     REST API Reference for archiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/archive-room/
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func archiveRoom(id: String, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationWrapper {
        return try await archiveRoomWithRequestBuilder(id: id, archiveRoomRequest: archiveRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Archive a room (third-party storage)
     
     See also:
     REST API Reference for archiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/archive-room/
     
     - PUT /api/2.0/files/rooms/{id}/archive
     - Starts a background job that moves a room to the Archive section, and returns the job record. Members can still  read an archived room. Only deleting or unarchiving the room changes it. No one can create, rename, or edit  files in it, or change its settings, tags, logo, or links. Requires the room manager role in the room. Other  callers get 403. A DocSpace admin without an invitation also gets 403. The call queues work. Repeat `GET  api/2.0/files/fileops` until `finished` is true. You can repeat the call on an archived room. The `deleteAfter`  field sets only how long the finished record stays. A room of the AI hub section cannot be archived and returns  403. To remove one, use `DELETE api/2.0/files/rooms/{id}`. A folder that is not a room also returns 403.  A room with a file that is locked or being edited also returns 403. If the room does not exist or is a room  template, the call returns 404. If a string `id` points to a storage account that is not connected, the call  returns 400. To restore the room, use `PUT api/2.0/files/rooms/{id}/unarchive`.  Raises the `room.archived` webhook once the queued operation moves the room to the archive, for an AI agent as well.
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
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationWrapper> 
     */
    open class func archiveRoomWithRequestBuilder(id: String, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/archive"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: archiveRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the room cover
     
     See also:
     REST API Reference for changeRoomCover Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-room-cover/
     - parameter id: (path) The room to change, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter coverRequestDto: (body) The cover and the colour to apply. Either half may be sent on its own, and an empty object leaves the room as  it is. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeRoomCover(id: Int, coverRequestDto: CoverRequestDto, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await changeRoomCoverWithRequestBuilder(id: id, coverRequestDto: coverRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the room cover
     
     See also:
     REST API Reference for changeRoomCover Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-room-cover/
     
     - POST /api/2.0/files/rooms/{id}/cover
     - Changes the cover image and the background color of a room, and returns the room. You can send either field  alone. An empty `cover` removes the cover, and an empty `color` restores the default. An empty body changes  nothing. The room shows its cover only while it has no logo. A logo from `POST api/2.0/files/rooms/{id}/logo`  hides the cover but keeps it. Requires the room manager role in the room. Other callers get 403. An archived  room also returns 403. The call changes data, and you can repeat it with the same body. The cover stays after  archiving and unarchiving. The call returns 400 for an unknown `cover` or an invalid `color`. If the room does  not exist or was deleted, the call returns 404.  Raises the `room.updated` webhook when the color or the cover changes. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room to change, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter coverRequestDto: (body) The cover and the colour to apply. Either half may be sent on its own, and an empty object leaves the room as  it is. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func changeRoomCoverWithRequestBuilder(id: Int, coverRequestDto: CoverRequestDto, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/cover"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: coverRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the room cover (third-party storage)
     
     See also:
     REST API Reference for changeRoomCover Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-room-cover/
     - parameter id: (path) The room to change, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter coverRequestDto: (body) The cover and the colour to apply. Either half may be sent on its own, and an empty object leaves the room as  it is. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeRoomCover(id: String, coverRequestDto: CoverRequestDto, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await changeRoomCoverWithRequestBuilder(id: id, coverRequestDto: coverRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the room cover (third-party storage)
     
     See also:
     REST API Reference for changeRoomCover Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-room-cover/
     
     - POST /api/2.0/files/rooms/{id}/cover
     - Changes the cover image and the background color of a room, and returns the room. You can send either field  alone. An empty `cover` removes the cover, and an empty `color` restores the default. An empty body changes  nothing. The room shows its cover only while it has no logo. A logo from `POST api/2.0/files/rooms/{id}/logo`  hides the cover but keeps it. Requires the room manager role in the room. Other callers get 403. An archived  room also returns 403. The call changes data, and you can repeat it with the same body. The cover stays after  archiving and unarchiving. The call returns 400 for an unknown `cover` or an invalid `color`. If the room does  not exist or was deleted, the call returns 404.  Raises the `room.updated` webhook when the color or the cover changes. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room to change, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter coverRequestDto: (body) The cover and the colour to apply. Either half may be sent on its own, and an empty object leaves the room as  it is. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func changeRoomCoverWithRequestBuilder(id: String, coverRequestDto: CoverRequestDto, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/cover"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: coverRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a room
     
     See also:
     REST API Reference for createRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room/
     - parameter createRoomRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createRoom(createRoomRequestDto: CreateRoomRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await createRoomWithRequestBuilder(createRoomRequestDto: createRoomRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a room
     
     See also:
     REST API Reference for createRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room/
     
     - POST /api/2.0/files/rooms
     - Creates a room in the Rooms section and returns it. The call creates an Instructions room, a Knowledge room, or  an AI project in the AI rooms section instead. You cannot change `roomType` after this call. Requires a DocSpace  admin or a room admin. Other callers get 403. At the room limit or on a restricted tariff, a user or a guest  gets 402. It comes instead of the 403 for the user type, not of the other 403s. For AI rooms, the AI agent limit  applies instead. The call changes data. Do not repeat it. Each call creates another room. A repeat with the same  `logo` returns 404 but still creates a room. That room has no logo, tags, or primary external link. The call  adds the tag names that the portal does not have yet. A public room and a form filling room get a primary  external link. To invite members, use `PUT api/2.0/files/rooms/{id}/share` after this call. The call returns 400  if `title` is blank, `cover` is unknown, or `share` is not empty. It also returns 400 if `private` is set  together with `indexing`, a lifetime, or a watermark. A private public room, form filling room, or AI agent also  returns 400. Nothing is created then. A room of the AI rooms section also returns 400 with settings that do not  apply to its type. The call returns 402 if the portal reached the room limit of its plan. It also returns 402 if  the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. AI rooms count toward the AI  agent limit instead. A logo that does not fit into the storage quota also returns 402. The call returns 403 if  `quota` is set while room quotas are turned off, or is over the portal limit. For AI rooms, the AI agent quota  decides. It also returns 403 for a public room while the portal forbids external sharing. A private room also  returns 403 if the caller has no encryption keys. It also returns 403 while the end-to-end encrypted rooms app  is off. A Knowledge room returns 403 while vectorization is turned off. An AI project returns 403 while the  portal has no AI service and no AI provider. It also returns 403 while AI features are turned off. If  `logo.tmpFile` names no uploaded picture, or one already used, the call returns 404.  Raises the `room.created` webhook when `roomType` is not `AiRoom`, `AiProjectRoom`, `InstructionsRoom` or `KnowledgeRoom`. Raises the `agent.created` webhook instead when `roomType` is `AiRoom` or `AiProjectRoom`. Raises the `skillSet.created` webhook instead when `roomType` is `InstructionsRoom`. Raises the `knowledgeBase.created` webhook instead when `roomType` is `KnowledgeRoom`.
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
     - parameter createRoomRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func createRoomWithRequestBuilder(createRoomRequestDto: CreateRoomRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        let localVariablePath = "/api/2.0/files/rooms"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createRoomRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a room from the template
     
     See also:
     REST API Reference for createRoomFromTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-from-template/
     - parameter createRoomFromTemplateDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomFromTemplateStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createRoomFromTemplate(createRoomFromTemplateDto: CreateRoomFromTemplateDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomFromTemplateStatusWrapper {
        return try await createRoomFromTemplateWithRequestBuilder(createRoomFromTemplateDto: createRoomFromTemplateDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a room from the template
     
     See also:
     REST API Reference for createRoomFromTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-from-template/
     
     - POST /api/2.0/files/rooms/fromtemplate
     - Starts a job that creates a room in the Rooms section from a room template. Requires read access to the template  and the right to create rooms. Other callers get 403. A user or a guest cannot create rooms. The call queues  work and returns the progress record of the job. The room does not exist yet when the response arrives. Repeat  `GET api/2.0/files/rooms/fromtemplate/status` until `isCompleted` is true. Then take `roomId` from it. A  non-empty `error` means that the job failed. The job fails if the template is a public room while the portal  forbids external sharing. It also fails if the portal reached the room limit of its plan. The same holds if the  tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. The portal keeps one job record per  account. Starting a new job deletes the record of a finished one. Wait for the running job to end before you  start the next one. Settings that the body leaves out come from the template. With `copyLogo`, the call ignores  `logo`. The call returns 400 if `title` is blank or `private` is true. No private room is made from a template.  It returns 403 if `quota` is set while the quota for this kind of room is turned off. If no room template has  the `templateId`, the call returns 404.  Raises the `room.created` webhook once the queued operation builds the room. Raises the `room.updated` webhook after it when `quota` is given. Raises the `agent.created` webhook instead for a room built from an AI agent template. Raises the `agent.updated` webhook instead for such a room with `quota`.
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
     - parameter createRoomFromTemplateDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomFromTemplateStatusWrapper> 
     */
    open class func createRoomFromTemplateWithRequestBuilder(createRoomFromTemplateDto: CreateRoomFromTemplateDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomFromTemplateStatusWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/fromtemplate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createRoomFromTemplateDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomFromTemplateStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the room logo
     
     See also:
     REST API Reference for createRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-logo/
     - parameter id: (path) The room the logo is set on.      - parameter logoRequest: (body) The uploaded picture and the piece of it to use. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createRoomLogo(id: Int, logoRequest: LogoRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await createRoomLogoWithRequestBuilder(id: id, logoRequest: logoRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the room logo
     
     See also:
     REST API Reference for createRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-logo/
     
     - POST /api/2.0/files/rooms/{id}/logo
     - Sets an uploaded image as the room logo, and returns the room with the URLs of four logo sizes. First,  upload the image with `POST api/2.0/files/logos`. Then pass the returned path in `tmpFile`. An empty `tmpFile`  changes nothing. Use `x`, `y`, `width`, and `height` to crop the image. A position without a size returns 400,  but a size without a position works. The logo hides the cover of the room. If you delete the logo, the room  shows the cover again. Requires the room manager role in the room. Other callers get 403. An archived room  also returns 403. The call changes data. The portal deletes the uploaded image after this call, so a repeated  call returns 404. A path that another account uploaded returns 403. The call returns 400 for a crop outside  the image or a value out of range. If the logo does not fit the portal storage quota, the call returns 402. If  the room does not exist, the call returns 404.  Raises the `room.updated` webhook when a logo is given in `tmpFile`. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room the logo is set on. 
     - parameter logoRequest: (body) The uploaded picture and the piece of it to use. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func createRoomLogoWithRequestBuilder(id: Int, logoRequest: LogoRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/logo"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: logoRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the room logo (third-party storage)
     
     See also:
     REST API Reference for createRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-logo/
     - parameter id: (path) The room the logo is set on.      - parameter logoRequest: (body) The uploaded picture and the piece of it to use. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createRoomLogo(id: String, logoRequest: LogoRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await createRoomLogoWithRequestBuilder(id: id, logoRequest: logoRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the room logo (third-party storage)
     
     See also:
     REST API Reference for createRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-logo/
     
     - POST /api/2.0/files/rooms/{id}/logo
     - Sets an uploaded image as the room logo, and returns the room with the URLs of four logo sizes. First,  upload the image with `POST api/2.0/files/logos`. Then pass the returned path in `tmpFile`. An empty `tmpFile`  changes nothing. Use `x`, `y`, `width`, and `height` to crop the image. A position without a size returns 400,  but a size without a position works. The logo hides the cover of the room. If you delete the logo, the room  shows the cover again. Requires the room manager role in the room. Other callers get 403. An archived room  also returns 403. The call changes data. The portal deletes the uploaded image after this call, so a repeated  call returns 404. A path that another account uploaded returns 403. The call returns 400 for a crop outside  the image or a value out of range. If the logo does not fit the portal storage quota, the call returns 402. If  the room does not exist, the call returns 404.  Raises the `room.updated` webhook when a logo is given in `tmpFile`. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room the logo is set on. 
     - parameter logoRequest: (body) The uploaded picture and the piece of it to use. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func createRoomLogoWithRequestBuilder(id: String, logoRequest: LogoRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/logo"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: logoRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a room tag
     
     See also:
     REST API Reference for createRoomTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-tag/
     - parameter createTagRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createRoomTag(createTagRequestDto: CreateTagRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await createRoomTagWithRequestBuilder(createTagRequestDto: createTagRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a room tag
     
     See also:
     REST API Reference for createRoomTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-tag/
     
     - POST /api/2.0/files/tags
     - Creates a custom room tag in the portal catalog and returns its name. The tag belongs to the portal, not to the  caller. Requires a DocSpace admin or a room admin. Other callers get 403. The call changes data. If a tag with  this name exists, the call returns that tag and creates nothing. So you can repeat it with the same body. Use  the returned name in the `tags` filter of `GET api/2.0/files/rooms` and in the room tag calls. To attach the  tag to a room, use `PUT api/2.0/files/rooms/{id}/tags`. That call also creates a missing tag. To read the  catalog, use `GET api/2.0/files/tags`. The call returns 400 if the name is missing, empty, has only spaces, or  is too long.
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
     - parameter createTagRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func createRoomTagWithRequestBuilder(createTagRequestDto: CreateTagRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/files/tags"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createTagRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a room template
     
     See also:
     REST API Reference for createRoomTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-template/
     - parameter roomTemplateDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomTemplateStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createRoomTemplate(roomTemplateDto: RoomTemplateDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomTemplateStatusWrapper {
        return try await createRoomTemplateWithRequestBuilder(roomTemplateDto: roomTemplateDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a room template
     
     See also:
     REST API Reference for createRoomTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-template/
     
     - POST /api/2.0/files/roomtemplate
     - Starts a job that creates a room template from a room, and returns the job state. The portal saves the template  in the Templates section. The template takes the type, indexing, storage limit, lifetime, download, and  watermark settings of the room. The job copies the files and ordinary subfolders of the room, but not its  service subfolders. Requires room manager access to the source room. Other callers get 403, even a DocSpace  admin. The call queues work. Poll `GET api/2.0/files/roomtemplate/status` until `isCompleted` is true, then read  `templateId`. While a job of the caller runs, a repeated call starts nothing and returns its state. After the  job ends, a repeated call creates another template. If `public` is true, the call ignores `share` and `groups`  and shares the template with everyone. If `copyLogo` is true, the call ignores `logo`. If `roomId` is not a  room of the Rooms section, the call returns 404. The call returns 403 if the room is archived or private. It  also returns 403 if `quota` is set while room quotas are turned off. The call returns 400 if `roomId` is  missing, `title` is empty, or a value breaks its limits.  Raises the `room.created` webhook for the new template, once the queued operation builds it. Raises the `room.updated` webhook after it when `quota` is given. Raises the `agent.created` webhook instead for an AI agent template. Raises the `agent.updated` webhook instead for an AI agent template with `quota`.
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
     - parameter roomTemplateDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomTemplateStatusWrapper> 
     */
    open class func createRoomTemplateWithRequestBuilder(roomTemplateDto: RoomTemplateDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomTemplateStatusWrapper> {
        let localVariablePath = "/api/2.0/files/roomtemplate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomTemplateDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomTemplateStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a third-party room
     
     See also:
     REST API Reference for createRoomThirdParty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-third-party/
     - parameter id: (path) The identifier of the folder in the connected third-party storage that becomes the room, or receives it as a  subfolder. Folder identifiers of a connected account are strings and are returned by the folder listings of  that account.      - parameter createThirdPartyRoomRequest: (body) The settings of the room to be created out of the folder. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createRoomThirdParty(id: String, createThirdPartyRoomRequest: CreateThirdPartyRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await createRoomThirdPartyWithRequestBuilder(id: id, createThirdPartyRoomRequest: createThirdPartyRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a third-party room
     
     See also:
     REST API Reference for createRoomThirdParty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-room-third-party/
     
     - POST /api/2.0/files/rooms/thirdparty/{id}
     - Creates a room in the Rooms section from a folder of a connected third-party storage account. The files of the  room stay in that storage. First, connect the storage account for rooms with `POST api/2.0/files/thirdparty`.  Requires a DocSpace admin or a room admin who connected this storage account. Other callers get 403. The call  changes data. One storage account backs only one room. So a repeated call returns 403. With `createAsNewFolder`,  the room is a new subfolder named after `title`. Otherwise the folder from the path becomes the room, and the  call ignores `tags` and `logo`. The call ignores `indexing` and `denyDownload` in both modes. A public room and  a form filling room get a primary external link. To read it, use `GET api/2.0/files/rooms/{id}/link`. The call  returns 400 if the storage account is not connected. It returns 402 if the portal reached the room limit of its  plan. It also returns 402 if the tariff is restricted, as `restricted` of `GET api/2.0/portal/tariff` shows. It  returns 403 if the storage account was not connected for rooms. It also returns 403 for a public room while the  portal forbids external sharing. A room type of the AI rooms section also returns 403. With `createAsNewFolder`,  a subfolder that cannot be created also returns 403. If a storage other than SharePoint is full, the call can  return 400 instead. The user has to free up space there first. If `id` is not a folder of a connected storage  account, the call returns 404.  Raises the `room.created` webhook when `roomType` is not `AiRoom`. Raises the `agent.created` webhook instead when `roomType` is `AiRoom`.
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
     - parameter id: (path) The identifier of the folder in the connected third-party storage that becomes the room, or receives it as a  subfolder. Folder identifiers of a connected account are strings and are returned by the folder listings of  that account. 
     - parameter createThirdPartyRoomRequest: (body) The settings of the room to be created out of the folder. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func createRoomThirdPartyWithRequestBuilder(id: String, createThirdPartyRoomRequest: CreateThirdPartyRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/thirdparty/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createThirdPartyRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete the custom room tags
     
     See also:
     REST API Reference for deleteCustomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-custom-tags/
     - parameter batchTagsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteCustomTags(batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteCustomTagsWithRequestBuilder(batchTagsRequestDto: batchTagsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete the custom room tags
     
     See also:
     REST API Reference for deleteCustomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-custom-tags/
     
     - DELETE /api/2.0/files/tags
     - Deletes custom room tags from the portal catalog and removes them from every room. The rooms and their content  stay. Requires a DocSpace admin. Other callers get 403. A room admin can create tags but also gets 403 here. The  call cannot be undone. Creating the name again with `POST api/2.0/files/tags` restores the tag but not its  rooms. The call matches names, ignoring case on MySQL, and skips names that are not in the catalog. An empty  list changes nothing. So a success does not prove that a tag was deleted, and you can repeat the call. To check  a tag first, use `GET api/2.0/files/tags/{tagName}/haslinks`. The response has no body. To remove a tag from one  room only, use `DELETE api/2.0/files/rooms/{id}/tags`. The call returns 400 if `names` is missing, or a name is  empty, has only spaces, or is too long.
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
     - parameter batchTagsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteCustomTagsWithRequestBuilder(batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/files/tags"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: batchTagsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Remove a room
     
     See also:
     REST API Reference for deleteRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room/
     - parameter id: (path) The room to delete, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter deleteRoomRequest: (body) The body of the request. It is required even though the deletion does not depend on what it holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRoom(id: Int, deleteRoomRequest: DeleteRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationWrapper {
        return try await deleteRoomWithRequestBuilder(id: id, deleteRoomRequest: deleteRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Remove a room
     
     See also:
     REST API Reference for deleteRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room/
     
     - DELETE /api/2.0/files/rooms/{id}
     - Starts a background job that deletes a room with all its contents, and returns the job record. The job does  not move the room to Trash, so the deletion cannot be undone. An archived room is deleted the same way. Requires the right  to delete the room. Other callers get 403. The call checks the right before it queues the job. The job checks  it again, so read the `error` of the finished job. Repeat `GET api/2.0/files/fileops` until `finished` is  true. You can also read the record by its `id`. The portal keeps the record until you read it once after the  job ends. The job ignores `deleteAfter` in the body. If the room does not exist, the call returns 404. A repeat  after the job ends also returns 404. A repeat while the job runs queues a second job. If a string `id` points to  a storage account that is not connected, the call returns 400.  Raises the `room.deleted` webhook once the queued operation deletes the room. Raises the `agent.deleted` webhook instead when the room is an AI agent. Raises the `skillSet.deleted` webhook instead when the room is a skill set. Raises the `knowledgeBase.deleted` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room to delete, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter deleteRoomRequest: (body) The body of the request. It is required even though the deletion does not depend on what it holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationWrapper> 
     */
    open class func deleteRoomWithRequestBuilder(id: Int, deleteRoomRequest: DeleteRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deleteRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Remove a room (third-party storage)
     
     See also:
     REST API Reference for deleteRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room/
     - parameter id: (path) The room to delete, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter deleteRoomRequest: (body) The body of the request. It is required even though the deletion does not depend on what it holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRoom(id: String, deleteRoomRequest: DeleteRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationWrapper {
        return try await deleteRoomWithRequestBuilder(id: id, deleteRoomRequest: deleteRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Remove a room (third-party storage)
     
     See also:
     REST API Reference for deleteRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room/
     
     - DELETE /api/2.0/files/rooms/{id}
     - Starts a background job that deletes a room with all its contents, and returns the job record. The job does  not move the room to Trash, so the deletion cannot be undone. An archived room is deleted the same way. Requires the right  to delete the room. Other callers get 403. The call checks the right before it queues the job. The job checks  it again, so read the `error` of the finished job. Repeat `GET api/2.0/files/fileops` until `finished` is  true. You can also read the record by its `id`. The portal keeps the record until you read it once after the  job ends. The job ignores `deleteAfter` in the body. If the room does not exist, the call returns 404. A repeat  after the job ends also returns 404. A repeat while the job runs queues a second job. If a string `id` points to  a storage account that is not connected, the call returns 400.  Raises the `room.deleted` webhook once the queued operation deletes the room. Raises the `agent.deleted` webhook instead when the room is an AI agent. Raises the `skillSet.deleted` webhook instead when the room is a skill set. Raises the `knowledgeBase.deleted` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room to delete, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter deleteRoomRequest: (body) The body of the request. It is required even though the deletion does not depend on what it holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationWrapper> 
     */
    open class func deleteRoomWithRequestBuilder(id: String, deleteRoomRequest: DeleteRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deleteRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Remove a room logo
     
     See also:
     REST API Reference for deleteRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-logo/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRoomLogo(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await deleteRoomLogoWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Remove a room logo
     
     See also:
     REST API Reference for deleteRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-logo/
     
     - DELETE /api/2.0/files/rooms/{id}/logo
     - Deletes the logo of a room and returns the room with empty logo URLs. The room then shows its cover and color  again. To change the cover, use `POST api/2.0/files/rooms/{id}/cover`. The call changes nothing else in the  room. Requires the room manager role in the room. Other callers get 403. An editor of the room also gets 403.  An archived room also returns 403. The call changes data, and you can repeat it. A room without a logo  returns 200. If the room does not exist or was deleted, the call returns 404. If a string `id` points to a  storage account that is not connected, the call returns 400. To set a new logo, use  `POST api/2.0/files/logos`, then `POST api/2.0/files/rooms/{id}/logo`.  Raises the `room.updated` webhook when the room had a logo. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func deleteRoomLogoWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/logo"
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

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Remove a room logo (third-party storage)
     
     See also:
     REST API Reference for deleteRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-logo/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRoomLogo(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await deleteRoomLogoWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Remove a room logo (third-party storage)
     
     See also:
     REST API Reference for deleteRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-logo/
     
     - DELETE /api/2.0/files/rooms/{id}/logo
     - Deletes the logo of a room and returns the room with empty logo URLs. The room then shows its cover and color  again. To change the cover, use `POST api/2.0/files/rooms/{id}/cover`. The call changes nothing else in the  room. Requires the room manager role in the room. Other callers get 403. An editor of the room also gets 403.  An archived room also returns 403. The call changes data, and you can repeat it. A room without a logo  returns 200. If the room does not exist or was deleted, the call returns 404. If a string `id` points to a  storage account that is not connected, the call returns 400. To set a new logo, use  `POST api/2.0/files/logos`, then `POST api/2.0/files/rooms/{id}/logo`.  Raises the `room.updated` webhook when the room had a logo. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func deleteRoomLogoWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/logo"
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

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Detach tags from a room
     
     See also:
     REST API Reference for deleteRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-tags/
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRoomTags(id: Int, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await deleteRoomTagsWithRequestBuilder(id: id, batchTagsRequestDto: batchTagsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Detach tags from a room
     
     See also:
     REST API Reference for deleteRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-tags/
     
     - DELETE /api/2.0/files/rooms/{id}/tags
     - Removes tags from a room and returns the room with its other tags. The tags stay in the portal and on other  rooms, even a tag that has no rooms left. To delete a tag from the portal, use `DELETE api/2.0/files/tags`.  Requires the room manager role in the room, or a DocSpace admin. Other callers get 403. An archived room also  returns 403. The call changes data, and you can repeat it with the same body. It skips names that the portal  or the room does not have. So check the returned tags to see what changed. An empty list changes nothing. The  call returns 400 for a null, blank, or too long name. If the room does not exist, the call returns 404.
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
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func deleteRoomTagsWithRequestBuilder(id: Int, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/tags"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: batchTagsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Detach tags from a room (third-party storage)
     
     See also:
     REST API Reference for deleteRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-tags/
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRoomTags(id: String, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await deleteRoomTagsWithRequestBuilder(id: id, batchTagsRequestDto: batchTagsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Detach tags from a room (third-party storage)
     
     See also:
     REST API Reference for deleteRoomTags Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-room-tags/
     
     - DELETE /api/2.0/files/rooms/{id}/tags
     - Removes tags from a room and returns the room with its other tags. The tags stay in the portal and on other  rooms, even a tag that has no rooms left. To delete a tag from the portal, use `DELETE api/2.0/files/tags`.  Requires the room manager role in the room, or a DocSpace admin. Other callers get 403. An archived room also  returns 403. The call changes data, and you can repeat it with the same body. It skips names that the portal  or the room does not have. So check the returned tags to see what changed. An empty list changes nothing. The  call returns 400 for a null, blank, or too long name. If the room does not exist, the call returns 404.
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
     - parameter id: (path) The room whose tags are changed, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter batchTagsRequestDto: (body) The names to attach or to detach. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func deleteRoomTagsWithRequestBuilder(id: String, batchTagsRequestDto: BatchTagsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/tags"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: batchTagsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get external DB sync status
     
     See also:
     REST API Reference for getExternalDbSyncStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-external-db-sync-status/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ExternalDbSyncTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getExternalDbSyncStatus(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ExternalDbSyncTaskWrapper {
        return try await getExternalDbSyncStatusWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get external DB sync status
     
     See also:
     REST API Reference for getExternalDbSyncStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-external-db-sync-status/
     
     - GET /api/2.0/files/rooms/{id}/externaldbsync
     - Returns the record of the job that exports form data of a form filling room to the external database. Requires  editing access to a form filling room. Other callers get 403. Any other room also returns 403. The call is  read-only. This is the call to poll after `POST api/2.0/files/rooms/{id}/externaldbsync`. Repeat it until  `isCompleted` is true. Then read the result of each form in `forms`. The body is empty if the room has no job.  The record belongs to the room, so every member with editing access sees the same job. If the room does not  exist, the call returns 404.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ExternalDbSyncTaskWrapper> 
     */
    open class func getExternalDbSyncStatusWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ExternalDbSyncTaskWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/externaldbsync"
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

        let localVariableRequestBuilder: RequestBuilder<ExternalDbSyncTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get new items in a room
     
     See also:
     REST API Reference for getNewRoomItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-room-items/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: NewItemsFileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getNewRoomItems(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> NewItemsFileEntryBaseArrayWrapper {
        return try await getNewRoomItemsWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get new items in a room
     
     See also:
     REST API Reference for getNewRoomItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-room-items/
     
     - GET /api/2.0/files/rooms/{id}/news
     - Returns the files of a room that are new for the caller, grouped by the day of the last change. The newest  day comes first, and in each day the newest file comes first. The list has only files, including files in  subfolders at any depth. A new folder is not an entry. Changes of the caller are never new for the caller. A  deleted file leaves the list. Requires read access to the room. Other callers get 403. The call is read-only  and keeps the new-item marks. Opening the room with `GET api/2.0/files/rooms/{id}` clears them, so call this  one first. An empty array means that nothing is new. A folder in Trash returns 403. If the room does not  exist or was deleted, the call returns 404. If a string `id` points to a storage account that is not  connected, the call returns 400. To read the new items of all rooms, use `GET api/2.0/files/rooms/news`.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<NewItemsFileEntryBaseArrayWrapper> 
     */
    open class func getNewRoomItemsWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<NewItemsFileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/news"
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

        let localVariableRequestBuilder: RequestBuilder<NewItemsFileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get new items in a room (third-party storage)
     
     See also:
     REST API Reference for getNewRoomItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-room-items/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: NewItemsFileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getNewRoomItems(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> NewItemsFileEntryBaseArrayWrapper {
        return try await getNewRoomItemsWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get new items in a room (third-party storage)
     
     See also:
     REST API Reference for getNewRoomItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-room-items/
     
     - GET /api/2.0/files/rooms/{id}/news
     - Returns the files of a room that are new for the caller, grouped by the day of the last change. The newest  day comes first, and in each day the newest file comes first. The list has only files, including files in  subfolders at any depth. A new folder is not an entry. Changes of the caller are never new for the caller. A  deleted file leaves the list. Requires read access to the room. Other callers get 403. The call is read-only  and keeps the new-item marks. Opening the room with `GET api/2.0/files/rooms/{id}` clears them, so call this  one first. An empty array means that nothing is new. A folder in Trash returns 403. If the room does not  exist or was deleted, the call returns 404. If a string `id` points to a storage account that is not  connected, the call returns 400. To read the new items of all rooms, use `GET api/2.0/files/rooms/news`.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<NewItemsFileEntryBaseArrayWrapper> 
     */
    open class func getNewRoomItemsWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<NewItemsFileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/news"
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

        let localVariableRequestBuilder: RequestBuilder<NewItemsFileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get room template public access
     
     See also:
     REST API Reference for getPublicSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-public-settings/
     - parameter id: (path) The identifier of the room template. Take it from `templateId` of `GET api/2.0/files/roomtemplate/status`, or  from the folder list of `GET api/2.0/files/rooms` called with `searchArea` set to 4; an identifier of an  ordinary room is not accepted. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPublicSettings(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await getPublicSettingsWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get room template public access
     
     See also:
     REST API Reference for getPublicSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-public-settings/
     
     - GET /api/2.0/files/roomtemplate/{id}/public
     - Returns whether a room template is shared with everyone. If `true`, the Everyone group has read access. Then any  user who can create rooms can use the template with `POST api/2.0/files/rooms/fromtemplate`. If `false`, only  the owner of the template and the users it is shared with can use it. Requires read access to the template.  Other callers get 403, even a DocSpace admin. The user types user and guest always get 403. The call is  read-only. It returns 404 if `id` is an ordinary room, a deleted template, or unknown. If `id` is less than 1,  the call returns 400. To change the setting, use `PUT api/2.0/files/roomtemplate/public`.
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
     - parameter id: (path) The identifier of the room template. Take it from `templateId` of `GET api/2.0/files/roomtemplate/status`, or  from the folder list of `GET api/2.0/files/rooms` called with `searchArea` set to 4; an identifier of an  ordinary room is not accepted. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func getPublicSettingsWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/files/roomtemplate/{id}/public"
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

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the skills folder of an Instructions room
     
     See also:
     REST API Reference for getRoomAiFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-ai-folder/
     - parameter id: (path) The Instructions room whose skills are listed, named by the identifier that `GET api/2.0/files/rooms` reports  for it.      - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, spreadsheets or images. Omit it to list every  kind the folder holds. (optional)     - parameter count: (query) The size of one page of the listing. Pair it with `startIndex` to walk through the result, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields,  such as `DateAndTime`, `AZ`, `Size` or `Type`. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The search string the listing is filtered by: it is matched as a substring of entry titles. Omit it to list  the folder unfiltered. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomAiFolder(id: Int, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getRoomAiFolderWithRequestBuilder(id: id, filterType: filterType, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the skills folder of an Instructions room
     
     See also:
     REST API Reference for getRoomAiFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-ai-folder/
     
     - GET /api/2.0/files/rooms/{id}/ai
     - Returns one page of the root folder of an Instructions room. Its Markdown files are the skills of the AI chat.  The response has the same shape as `GET api/2.0/files/{folderId}`. Requires read access to the room. Other  callers get 403. The call is read-only. To find Instructions rooms, use the `withAiFolder` filter of  `GET api/2.0/files/rooms`. The call returns 404 if the room does not exist or is not an Instructions room. It  returns 400 if `count` is out of range or `startIndex` is negative.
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
     - parameter id: (path) The Instructions room whose skills are listed, named by the identifier that `GET api/2.0/files/rooms` reports  for it. 
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, spreadsheets or images. Omit it to list every  kind the folder holds. (optional)
     - parameter count: (query) The size of one page of the listing. Pair it with `startIndex` to walk through the result, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields,  such as `DateAndTime`, `AZ`, `Size` or `Type`. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The search string the listing is filtered by: it is matched as a substring of entry titles. Omit it to list  the folder unfiltered. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getRoomAiFolderWithRequestBuilder(id: Int, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/ai"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderContentWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get room cover gallery
     
     See also:
     REST API Reference for getRoomCovers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-covers/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: CoversResultArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomCovers(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CoversResultArrayWrapper {
        return try await getRoomCoversWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get room cover gallery
     
     See also:
     REST API Reference for getRoomCovers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-covers/
     
     - GET /api/2.0/files/rooms/covers
     - Returns the built-in cover images for rooms. Each entry has the ID for `POST api/2.0/files/rooms/{id}/cover` and  the image as vector markup. The list is the same for all portals, rooms, accounts, and languages. The IDs do  not change, so you can store them. The images can change between product versions. Any signed-in user can  call it. A guest who has nothing shared on the portal gets 403. The call is read-only. Only the IDs of this  list are valid covers when you create or change a room.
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
     - returns: RequestBuilder<CoversResultArrayWrapper> 
     */
    open class func getRoomCoversWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CoversResultArrayWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/covers"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CoversResultArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room creation progress
     
     See also:
     REST API Reference for getRoomCreatingStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-creating-status/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomFromTemplateStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomCreatingStatus(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomFromTemplateStatusWrapper {
        return try await getRoomCreatingStatusWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room creation progress
     
     See also:
     REST API Reference for getRoomCreatingStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-creating-status/
     
     - GET /api/2.0/files/rooms/fromtemplate/status
     - Returns the progress of the job that `POST api/2.0/files/rooms/fromtemplate` started for your account. Any  signed-in user can call it. The call shows only the job of your own account. The call is read-only. This is  the call to poll. Repeat it until `isCompleted` is true. Then pass `roomId` to `GET api/2.0/files/rooms/{id}`  to read the room. The record stays after the job ends, until you start the next job. The body is empty if  your account has no record. It is also empty if the portal cannot read the job queue. So an empty body does  not prove that no job was started.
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
     - returns: RequestBuilder<RoomFromTemplateStatusWrapper> 
     */
    open class func getRoomCreatingStatusWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomFromTemplateStatusWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/fromtemplate/status"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomFromTemplateStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room index export
     
     See also:
     REST API Reference for getRoomIndexExport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-index-export/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomIndexExport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getRoomIndexExportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room index export
     
     See also:
     REST API Reference for getRoomIndexExport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-index-export/
     
     - GET /api/2.0/files/rooms/indexexport
     - Returns the room index export job of the caller, started with `POST api/2.0/files/rooms/{id}/indexexport`.  Each account has at most one job, whatever room it exports. Any signed-in user can call it. The call is  read-only. This is the call to poll. Repeat it until `isCompleted` is true. The `isCompleted` field is also true  for a failed or cancelled job. So read `status` for the result and `error` for the message. The `percentage`  field changes in large steps and does not show the remaining time. After a successful export, `resultFileId`,  `resultFileName`, and `resultFileUrl` point to the spreadsheet in the My documents section of the caller. If the  account has no job or cancelled it, the response body is null. The job stays after completion until the next  export replaces it.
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
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getRoomIndexExportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/indexexport"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get room information
     
     See also:
     REST API Reference for getRoomInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-info/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomInfo(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await getRoomInfoWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get room information
     
     See also:
     REST API Reference for getRoomInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-info/
     
     - GET /api/2.0/files/rooms/{id}
     - Returns one room with its settings and the access level of the caller. Requires read access to the room. Other  callers get 403. A DocSpace admin can read any room without an invitation, except a private room. An anonymous  caller needs a valid external link to the room. Without one, the call returns 401. The call is read-only, except  for the new-item marks. It clears the marks of the caller in this room, so `newForMe` becomes 0. To read the new  items first, use `GET api/2.0/files/rooms/{id}/news`. The call also returns archived rooms. Their root section,  not a flag, shows that they are archived. The call returns 404 for a deleted or unknown room, or a room in a  section the caller cannot see. If a string `id` points to a storage account that is not connected, the call  returns 400. To find room IDs, use `GET api/2.0/files/rooms`.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func getRoomInfoWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}"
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

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get room information (third-party storage)
     
     See also:
     REST API Reference for getRoomInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-info/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomInfo(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await getRoomInfoWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get room information (third-party storage)
     
     See also:
     REST API Reference for getRoomInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-info/
     
     - GET /api/2.0/files/rooms/{id}
     - Returns one room with its settings and the access level of the caller. Requires read access to the room. Other  callers get 403. A DocSpace admin can read any room without an invitation, except a private room. An anonymous  caller needs a valid external link to the room. Without one, the call returns 401. The call is read-only, except  for the new-item marks. It clears the marks of the caller in this room, so `newForMe` becomes 0. To read the new  items first, use `GET api/2.0/files/rooms/{id}/news`. The call also returns archived rooms. Their root section,  not a flag, shows that they are archived. The call returns 404 for a deleted or unknown room, or a room in a  section the caller cannot see. If a string `id` points to a storage account that is not connected, the call  returns 400. To find room IDs, use `GET api/2.0/files/rooms`.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func getRoomInfoWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}"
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

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room links
     
     See also:
     REST API Reference for getRoomLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-links/
     - parameter id: (path) The room whose links are listed, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter type: (query) Narrows the answer to one kind of link: invitation links, which turn whoever opens them into a member, or  external links, which open the room without an account. Leaving it out returns both kinds together. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomLinks(id: Int, type: LinkType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getRoomLinksWithRequestBuilder(id: id, type: type, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room links
     
     See also:
     REST API Reference for getRoomLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-links/
     
     - GET /api/2.0/files/rooms/{id}/links
     - Returns the links of a room. If `type` is set, the list has only links of this type. Otherwise, it has  invitation and external links together. Each entry has the address, title, access, expiration, and the flag of the primary external link.  Invitation links also show how many uses are left. Public and form-filling rooms get an external link when  they are created. So an empty list there means that the link was revoked. Other rooms start with no links.  Collaboration and virtual data rooms can have only an invitation link. Requires read access to the room.  Other callers get 403. A member without the right to see the links gets an empty list. The call is  read-only. It returns at most the first 100 links and ignores paging parameters. The count in the response is  the number of entries sent. If the room does not exist, the call returns 404. If a string `id` points to a  storage account that is not connected, the call returns 400.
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
     - parameter id: (path) The room whose links are listed, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter type: (query) Narrows the answer to one kind of link: invitation links, which turn whoever opens them into a member, or  external links, which open the room without an account. Leaving it out returns both kinds together. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getRoomLinksWithRequestBuilder(id: Int, type: LinkType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "type": (wrappedValue: type?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room links (third-party storage)
     
     See also:
     REST API Reference for getRoomLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-links/
     - parameter id: (path) The room whose links are listed, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter type: (query) Narrows the answer to one kind of link: invitation links, which turn whoever opens them into a member, or  external links, which open the room without an account. Leaving it out returns both kinds together. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomLinks(id: String, type: LinkType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getRoomLinksWithRequestBuilder(id: id, type: type, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room links (third-party storage)
     
     See also:
     REST API Reference for getRoomLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-links/
     
     - GET /api/2.0/files/rooms/{id}/links
     - Returns the links of a room. If `type` is set, the list has only links of this type. Otherwise, it has  invitation and external links together. Each entry has the address, title, access, expiration, and the flag of the primary external link.  Invitation links also show how many uses are left. Public and form-filling rooms get an external link when  they are created. So an empty list there means that the link was revoked. Other rooms start with no links.  Collaboration and virtual data rooms can have only an invitation link. Requires read access to the room.  Other callers get 403. A member without the right to see the links gets an empty list. The call is  read-only. It returns at most the first 100 links and ignores paging parameters. The count in the response is  the number of entries sent. If the room does not exist, the call returns 404. If a string `id` points to a  storage account that is not connected, the call returns 400.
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
     - parameter id: (path) The room whose links are listed, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter type: (query) Narrows the answer to one kind of link: invitation links, which turn whoever opens them into a member, or  external links, which open the room without an account. Leaving it out returns both kinds together. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getRoomLinksWithRequestBuilder(id: String, type: LinkType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "type": (wrappedValue: type?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room access rights
     
     See also:
     REST API Reference for getRoomSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-security-info/
     - parameter id: (path) The room whose access list is read, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter filterType: (query) What kind of access entries to list. The default covers accounts and groups and leaves the sharing links of  the room out; those are read with `GET api/2.0/files/rooms/{id}/links`. (optional)     - parameter count: (query) How many entries to return in one answer. The total number of matching entries comes back in the response  headers, so it is what tells the caller whether another page is needed. (optional)     - parameter startIndex: (query) How many matching entries to skip before the page starts. Together with the page size it walks the list, which  is ordered by role and then by name and is therefore stable between calls. (optional)     - parameter filterValue: (query) Keeps only the entries whose displayed name contains this text. An invitation that has not been accepted yet  is listed under the email address it was sent to, so that is what has to be searched for. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomSecurityInfo(id: Int, filterType: ShareFilterType? = nil, count: Int? = nil, startIndex: Int? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getRoomSecurityInfoWithRequestBuilder(id: id, filterType: filterType, count: count, startIndex: startIndex, filterValue: filterValue, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room access rights
     
     See also:
     REST API Reference for getRoomSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-security-info/
     
     - GET /api/2.0/files/rooms/{id}/share
     - Returns one page of the members of a room with their access. The list starts with the owner, then room  managers, groups, other members, guests, and pending invitations. Use `filterType` to select what the call  lists. By default, it lists accounts and groups, without links. To read the links, use  `GET api/2.0/files/rooms/{id}/links`. Use `filterValue` to match the display name. A pending invitation  matches by its email. Requires read access to the room. Other callers get 403. A DocSpace admin can read the  list of any room. The call is read-only. Use `startIndex` and `count` to page through the list. The order  stays the same between calls. The response headers carry the total. To list links here, the caller needs the  right to see the links. Without it, the call returns an empty page. A `count` out of range returns 400. If the  room does not exist, the call returns 404.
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
     - parameter id: (path) The room whose access list is read, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter filterType: (query) What kind of access entries to list. The default covers accounts and groups and leaves the sharing links of  the room out; those are read with `GET api/2.0/files/rooms/{id}/links`. (optional)
     - parameter count: (query) How many entries to return in one answer. The total number of matching entries comes back in the response  headers, so it is what tells the caller whether another page is needed. (optional)
     - parameter startIndex: (query) How many matching entries to skip before the page starts. Together with the page size it walks the list, which  is ordered by role and then by name and is therefore stable between calls. (optional)
     - parameter filterValue: (query) Keeps only the entries whose displayed name contains this text. An invitation that has not been accepted yet  is listed under the email address it was sent to, so that is what has to be searched for. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getRoomSecurityInfoWithRequestBuilder(id: Int, filterType: ShareFilterType? = nil, count: Int? = nil, startIndex: Int? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/share"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room access rights (third-party storage)
     
     See also:
     REST API Reference for getRoomSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-security-info/
     - parameter id: (path) The room whose access list is read, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter filterType: (query) What kind of access entries to list. The default covers accounts and groups and leaves the sharing links of  the room out; those are read with `GET api/2.0/files/rooms/{id}/links`. (optional)     - parameter count: (query) How many entries to return in one answer. The total number of matching entries comes back in the response  headers, so it is what tells the caller whether another page is needed. (optional)     - parameter startIndex: (query) How many matching entries to skip before the page starts. Together with the page size it walks the list, which  is ordered by role and then by name and is therefore stable between calls. (optional)     - parameter filterValue: (query) Keeps only the entries whose displayed name contains this text. An invitation that has not been accepted yet  is listed under the email address it was sent to, so that is what has to be searched for. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomSecurityInfo(id: String, filterType: ShareFilterType? = nil, count: Int? = nil, startIndex: Int? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getRoomSecurityInfoWithRequestBuilder(id: id, filterType: filterType, count: count, startIndex: startIndex, filterValue: filterValue, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room access rights (third-party storage)
     
     See also:
     REST API Reference for getRoomSecurityInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-security-info/
     
     - GET /api/2.0/files/rooms/{id}/share
     - Returns one page of the members of a room with their access. The list starts with the owner, then room  managers, groups, other members, guests, and pending invitations. Use `filterType` to select what the call  lists. By default, it lists accounts and groups, without links. To read the links, use  `GET api/2.0/files/rooms/{id}/links`. Use `filterValue` to match the display name. A pending invitation  matches by its email. Requires read access to the room. Other callers get 403. A DocSpace admin can read the  list of any room. The call is read-only. Use `startIndex` and `count` to page through the list. The order  stays the same between calls. The response headers carry the total. To list links here, the caller needs the  right to see the links. Without it, the call returns an empty page. A `count` out of range returns 400. If the  room does not exist, the call returns 404.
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
     - parameter id: (path) The room whose access list is read, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter filterType: (query) What kind of access entries to list. The default covers accounts and groups and leaves the sharing links of  the room out; those are read with `GET api/2.0/files/rooms/{id}/links`. (optional)
     - parameter count: (query) How many entries to return in one answer. The total number of matching entries comes back in the response  headers, so it is what tells the caller whether another page is needed. (optional)
     - parameter startIndex: (query) How many matching entries to skip before the page starts. Together with the page size it walks the list, which  is ordered by role and then by name and is therefore stable between calls. (optional)
     - parameter filterValue: (query) Keeps only the entries whose displayed name contains this text. An invitation that has not been accepted yet  is listed under the email address it was sent to, so that is what has to be searched for. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getRoomSecurityInfoWithRequestBuilder(id: String, filterType: ShareFilterType? = nil, count: Int? = nil, startIndex: Int? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/share"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get available room tags
     
     See also:
     REST API Reference for getRoomTagsInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-tags-info/
     - parameter count: (query) How many tag names one page may carry. The answer reports no total, so a page shorter than this is the sign  that the list is exhausted. (optional)     - parameter startIndex: (query) How many tag names to skip before the page begins. Raise it by the number of names already received to read  the next page. (optional)     - parameter filterValue: (query) Keeps only the tag names that contain this text, ignoring case. It is a substring match, so a fragment from  the middle of a name is enough. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomTagsInfo(count: Int? = nil, startIndex: Int? = nil, filterValue: String? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper {
        return try await getRoomTagsInfoWithRequestBuilder(count: count, startIndex: startIndex, filterValue: filterValue, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get available room tags
     
     See also:
     REST API Reference for getRoomTagsInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-tags-info/
     
     - GET /api/2.0/files/tags
     - Returns the names of the custom room tags that the caller can see, as an array of strings. Any signed-in user  can call it. A DocSpace admin gets the whole catalog, including tags that no room has. Any other caller gets  only the tags of the active rooms that it can see, without repeats. So an empty list  means that the caller sees no tagged room. The call is read-only. The list has no total, so a page shorter than  `count` is the last one. Use these names in the `tags` filter of `GET api/2.0/files/rooms` and in the room tag  calls. To create a tag, use `POST api/2.0/files/tags`. To check whether a tag is in use, use  `GET api/2.0/files/tags/{tagName}/haslinks`. The call returns 400 if `count` or `startIndex` is out of range.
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
     - parameter count: (query) How many tag names one page may carry. The answer reports no total, so a page shorter than this is the sign  that the list is exhausted. (optional)
     - parameter startIndex: (query) How many tag names to skip before the page begins. Raise it by the number of names already received to read  the next page. (optional)
     - parameter filterValue: (query) Keeps only the tag names that contain this text, ignoring case. It is a substring match, so a fragment from  the middle of a name is enough. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringArrayWrapper> 
     */
    open class func getRoomTagsInfoWithRequestBuilder(count: Int? = nil, startIndex: Int? = nil, filterValue: String? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringArrayWrapper> {
        let localVariablePath = "/api/2.0/files/tags"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "fields": fields,
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get room template creation status
     
     See also:
     REST API Reference for getRoomTemplateCreatingStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-template-creating-status/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomTemplateStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomTemplateCreatingStatus(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomTemplateStatusWrapper {
        return try await getRoomTemplateCreatingStatusWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get room template creation status
     
     See also:
     REST API Reference for getRoomTemplateCreatingStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-template-creating-status/
     
     - GET /api/2.0/files/roomtemplate/status
     - Returns the state of the room template job that the caller started with `POST api/2.0/files/roomtemplate`. Any  signed-in user can call it. The call is read-only and reports only the jobs of the caller. If the caller has  started none, the call returns no status object. This is the call to poll. Repeat it until `isCompleted` is  true, then read `templateId`. Use `isCompleted`, not `progress`, as the end signal. After the job ends, the call  returns the same state until the caller starts another job.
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
     - returns: RequestBuilder<RoomTemplateStatusWrapper> 
     */
    open class func getRoomTemplateCreatingStatusWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomTemplateStatusWrapper> {
        let localVariablePath = "/api/2.0/files/roomtemplate/status"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomTemplateStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get rooms
     
     See also:
     REST API Reference for getRoomsFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-folder/
     - parameter type: (query) Keeps only the rooms of the listed kinds. Repeat the parameter to pass more than one value; they are combined  with OR, and omitting it returns the rooms of every kind. (optional)     - parameter subjectId: (query) Keeps only the rooms this account or group has access to, which is how the rooms of one member are listed. The  identifier comes from the portal people and group listings, and the exclude flag turns the filter into its  opposite. (optional)     - parameter subjectOwnerId: (query) Keeps only the rooms created by this account, regardless of who else was invited to them. The identifier comes  from the portal people listing, and the exclude flag turns the filter into its opposite. (optional)     - parameter searchArea: (query) The section to list. Every section is a separate root and a room belongs to exactly one of them at a time, so  archiving a room moves it out of the active section. The default is the active section, which leaves the  form-filling rooms to their own value. (optional)     - parameter withoutTags: (query) When true, keeps only the rooms that carry no tag at all, which is the complement of the tag filter. When  false or omitted, tags play no part in the selection. (optional)     - parameter tags: (query) A JSON array of tag names serialized into a single query value, for example [Important,Legal]. A room  matches when it carries any one of them. Take the names from `GET api/2.0/files/tags`; a name that is not in  the catalog simply matches nothing. (optional)     - parameter excludeSubject: (query) Inverts the two subject filters: when true, the rooms of the named account are the ones left out of the answer  instead of the only ones kept. It does nothing on its own. (optional)     - parameter provider: (query) Keeps only the rooms whose content lives in the named third-party service, for portals where rooms may be  connected to external storage. The default keeps rooms of every origin. (optional)     - parameter quotaFilter: (query) Splits the rooms by whether a storage quota was set on the room itself or it follows the portal default, which  is how rooms with a custom limit are found. (optional)     - parameter storageFilter: (query) Splits the rooms by where their content is stored, in the portal itself or in a connected third-party account.  It is the coarse form of the provider filter. (optional)     - parameter privacyFilter: (query) Splits the rooms by whether they are private, that is encrypted rooms whose content the portal cannot read.  Omitting it returns both kinds, except in the active rooms, which leave private rooms out. (optional)     - parameter withAiFolder: (query) Keeps only the rooms that provide skills to the AI chat: Instructions rooms, whose Markdown files are read  with `GET api/2.0/files/rooms/{id}/ai`. Omitting it returns rooms of every type. (optional)     - parameter count: (query) How many rooms one page may carry. Ask for the next page by raising the start index by the number of rooms  already received. (optional)     - parameter startIndex: (query) How many matching rooms to skip before the page begins. Page through the answer until the skip plus the rooms  received reaches the total it reports. (optional)     - parameter sortBy: (query) The field to order the rooms by, named as in the file listings: `AZ` for the title, `DateAndTime` for the last  change, `DateAndTimeCreation`, `Author`, `Size`, `Type`, `RoomType`, `Tags`, `UsedSpace`, `LastOpened`. The  name is matched ignoring case, an unknown one is rejected rather than ignored, and the accepted one, other  than `CustomOrder`, also becomes this account's stored order. (optional)     - parameter sortOrder: (query) The direction of the order chosen by the sort field. It has no effect when no sort field is given and the  stored order of the account is used. (optional)     - parameter filterValue: (query) Keeps only the rooms whose title contains this text, ignoring case. It is a substring match over the title  alone: room content and tags are not searched. (optional)     - parameter groupId: (query) Keeps only the rooms that belong to this room group. The identifier comes from `GET api/2.0/files/group`; the  groups of portal members are a different concept and their identifiers do not match here. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq (the whole value) or contains (a part of it); a number or a date field takes range with inclusive bounds,  or gt, gte, lt, lte with the single bound in value; a choice field takes in. A date-only bound covers the whole day,  so to:2026-06-30 includes the values stored on 30 June and gt:2026-06-30 starts after it.  A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}.  The same filter is taken as a typed request body by POST api/2.0/files/rooms/search. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomsFolder(type: [RoomType]? = nil, subjectId: UUID? = nil, subjectOwnerId: UUID? = nil, searchArea: SearchArea? = nil, withoutTags: Bool? = nil, tags: String? = nil, excludeSubject: Bool? = nil, provider: ProviderFilter? = nil, quotaFilter: QuotaFilter? = nil, storageFilter: StorageFilter? = nil, privacyFilter: RoomPrivacyFilter? = nil, withAiFolder: Bool? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, groupId: Int? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getRoomsFolderWithRequestBuilder(type: type, subjectId: subjectId, subjectOwnerId: subjectOwnerId, searchArea: searchArea, withoutTags: withoutTags, tags: tags, excludeSubject: excludeSubject, provider: provider, quotaFilter: quotaFilter, storageFilter: storageFilter, privacyFilter: privacyFilter, withAiFolder: withAiFolder, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, groupId: groupId, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get rooms
     
     See also:
     REST API Reference for getRoomsFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-folder/
     
     - GET /api/2.0/files/rooms
     - Returns one page of the rooms of a portal section. The `searchArea` parameter picks the section, by default the  active rooms. The other parameters filter the rooms by type, title, tags, member, owner, storage, quota,  privacy, and metadata. A room must match all filters. Any signed-in user can call it. If the caller cannot read  the section, the call returns 403. A caller sees only the rooms they created or were invited to. A DocSpace  admin sees all rooms but the private rooms they are not in. While the encrypted rooms app is off, the list has  no private room. So an empty list means that the caller sees no matching room. The call is read-only, except  that it stores a `sortBy` value as the default sort order of the account. The `CustomOrder` value is not saved.  Without `sortBy`, the call uses the stored order. The rooms come in `folders`, and `files` stays empty. The  `current` field describes the section, and `total` counts all matching rooms before paging. To read one room,  use `GET api/2.0/files/rooms/{id}`. The call returns 400 if `tags` is not a JSON array, `sortBy` is unknown, or  the metadata filter is invalid.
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
     - parameter type: (query) Keeps only the rooms of the listed kinds. Repeat the parameter to pass more than one value; they are combined  with OR, and omitting it returns the rooms of every kind. (optional)
     - parameter subjectId: (query) Keeps only the rooms this account or group has access to, which is how the rooms of one member are listed. The  identifier comes from the portal people and group listings, and the exclude flag turns the filter into its  opposite. (optional)
     - parameter subjectOwnerId: (query) Keeps only the rooms created by this account, regardless of who else was invited to them. The identifier comes  from the portal people listing, and the exclude flag turns the filter into its opposite. (optional)
     - parameter searchArea: (query) The section to list. Every section is a separate root and a room belongs to exactly one of them at a time, so  archiving a room moves it out of the active section. The default is the active section, which leaves the  form-filling rooms to their own value. (optional)
     - parameter withoutTags: (query) When true, keeps only the rooms that carry no tag at all, which is the complement of the tag filter. When  false or omitted, tags play no part in the selection. (optional)
     - parameter tags: (query) A JSON array of tag names serialized into a single query value, for example [Important,Legal]. A room  matches when it carries any one of them. Take the names from `GET api/2.0/files/tags`; a name that is not in  the catalog simply matches nothing. (optional)
     - parameter excludeSubject: (query) Inverts the two subject filters: when true, the rooms of the named account are the ones left out of the answer  instead of the only ones kept. It does nothing on its own. (optional)
     - parameter provider: (query) Keeps only the rooms whose content lives in the named third-party service, for portals where rooms may be  connected to external storage. The default keeps rooms of every origin. (optional)
     - parameter quotaFilter: (query) Splits the rooms by whether a storage quota was set on the room itself or it follows the portal default, which  is how rooms with a custom limit are found. (optional)
     - parameter storageFilter: (query) Splits the rooms by where their content is stored, in the portal itself or in a connected third-party account.  It is the coarse form of the provider filter. (optional)
     - parameter privacyFilter: (query) Splits the rooms by whether they are private, that is encrypted rooms whose content the portal cannot read.  Omitting it returns both kinds, except in the active rooms, which leave private rooms out. (optional)
     - parameter withAiFolder: (query) Keeps only the rooms that provide skills to the AI chat: Instructions rooms, whose Markdown files are read  with `GET api/2.0/files/rooms/{id}/ai`. Omitting it returns rooms of every type. (optional)
     - parameter count: (query) How many rooms one page may carry. Ask for the next page by raising the start index by the number of rooms  already received. (optional)
     - parameter startIndex: (query) How many matching rooms to skip before the page begins. Page through the answer until the skip plus the rooms  received reaches the total it reports. (optional)
     - parameter sortBy: (query) The field to order the rooms by, named as in the file listings: `AZ` for the title, `DateAndTime` for the last  change, `DateAndTimeCreation`, `Author`, `Size`, `Type`, `RoomType`, `Tags`, `UsedSpace`, `LastOpened`. The  name is matched ignoring case, an unknown one is rejected rather than ignored, and the accepted one, other  than `CustomOrder`, also becomes this account's stored order. (optional)
     - parameter sortOrder: (query) The direction of the order chosen by the sort field. It has no effect when no sort field is given and the  stored order of the account is used. (optional)
     - parameter filterValue: (query) Keeps only the rooms whose title contains this text, ignoring case. It is a substring match over the title  alone: room content and tags are not searched. (optional)
     - parameter groupId: (query) Keeps only the rooms that belong to this room group. The identifier comes from `GET api/2.0/files/group`; the  groups of portal members are a different concept and their identifiers do not match here. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq (the whole value) or contains (a part of it); a number or a date field takes range with inclusive bounds,  or gt, gte, lt, lte with the single bound in value; a choice field takes in. A date-only bound covers the whole day,  so to:2026-06-30 includes the values stored on 30 June and gt:2026-06-30 starts after it.  A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}.  The same filter is taken as a typed request body by POST api/2.0/files/rooms/search. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getRoomsFolderWithRequestBuilder(type: [RoomType]? = nil, subjectId: UUID? = nil, subjectOwnerId: UUID? = nil, searchArea: SearchArea? = nil, withoutTags: Bool? = nil, tags: String? = nil, excludeSubject: Bool? = nil, provider: ProviderFilter? = nil, quotaFilter: QuotaFilter? = nil, storageFilter: StorageFilter? = nil, privacyFilter: RoomPrivacyFilter? = nil, withAiFolder: Bool? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, groupId: Int? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/rooms"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "type": (wrappedValue: type?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "subjectId": (wrappedValue: subjectId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "subjectOwnerId": (wrappedValue: subjectOwnerId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "searchArea": (wrappedValue: searchArea?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "withoutTags": (wrappedValue: withoutTags?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "tags": (wrappedValue: tags?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "excludeSubject": (wrappedValue: excludeSubject?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "provider": (wrappedValue: provider?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "quotaFilter": (wrappedValue: quotaFilter?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "storageFilter": (wrappedValue: storageFilter?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "privacyFilter": (wrappedValue: privacyFilter?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "withAiFolder": (wrappedValue: withAiFolder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "groupId": (wrappedValue: groupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadataTemplateId": (wrappedValue: metadataTemplateId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadataFilters": (wrappedValue: metadataFilters?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "includeHiddenMetadata": (wrappedValue: includeHiddenMetadata?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "fields": fields,
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderContentWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get new items in all rooms
     
     See also:
     REST API Reference for getRoomsNewItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-new-items/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: NewItemsRoomNewItemsArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomsNewItems(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> NewItemsRoomNewItemsArrayWrapper {
        return try await getRoomsNewItemsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get new items in all rooms
     
     See also:
     REST API Reference for getRoomsNewItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-new-items/
     
     - GET /api/2.0/files/rooms/news
     - Returns the items marked as new for the caller in all active rooms. The list is grouped by the day of the  change, then by room. Any signed-in user can call it. An item is new when another user creates or changes it in  a room that the caller has opened. So the list never has the caller's own changes. The list has only files,  including files in subfolders at any depth. A new subfolder is not an item. Days come newest first. Inside a  day, rooms and files follow the same order by change time. The call is read-only and does not clear the marks.  Opening the room with `GET api/2.0/files/rooms/{id}` clears them. An empty array means that the caller has  nothing new. To get the new items of one room, use `GET api/2.0/files/rooms/{id}/news`.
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
     - returns: RequestBuilder<NewItemsRoomNewItemsArrayWrapper> 
     */
    open class func getRoomsNewItemsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<NewItemsRoomNewItemsArrayWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/news"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<NewItemsRoomNewItemsArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room primary external link
     
     See also:
     REST API Reference for getRoomsPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-primary-external-link/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomsPrimaryExternalLink(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await getRoomsPrimaryExternalLinkWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room primary external link
     
     See also:
     REST API Reference for getRoomsPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-primary-external-link/
     
     - GET /api/2.0/files/rooms/{id}/link
     - Returns the primary external link of a room, the address for people outside the portal. Public and form-filling  rooms get this link when they are created. If the room has no primary link yet, the call creates one. Requires  read access to the room. Other callers get 403. To create the link, the caller also needs the right to manage  the links of the room. Without it, the call returns 403. The call is read-only, except when it creates the link.  A repeated call returns the same link. An archived public room still returns its link to room managers. Other  members get 403. The entry is the same as in `GET api/2.0/files/rooms/{id}/links`, with the primary flag set. It  includes the request token that must go with the address. The call also returns 403 if the room type takes no  external links. An admin rule that allows external links only in public rooms also returns 403. If the link was  revoked, the call returns 404 and creates no new link. If the room does not exist, the call also returns 404. If  a string `id` points to a storage account that is not connected, the call returns 400. For a private room, the  call returns 403 and creates no link.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func getRoomsPrimaryExternalLinkWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/link"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the room primary external link (third-party storage)
     
     See also:
     REST API Reference for getRoomsPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-primary-external-link/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomsPrimaryExternalLink(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await getRoomsPrimaryExternalLinkWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the room primary external link (third-party storage)
     
     See also:
     REST API Reference for getRoomsPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-primary-external-link/
     
     - GET /api/2.0/files/rooms/{id}/link
     - Returns the primary external link of a room, the address for people outside the portal. Public and form-filling  rooms get this link when they are created. If the room has no primary link yet, the call creates one. Requires  read access to the room. Other callers get 403. To create the link, the caller also needs the right to manage  the links of the room. Without it, the call returns 403. The call is read-only, except when it creates the link.  A repeated call returns the same link. An archived public room still returns its link to room managers. Other  members get 403. The entry is the same as in `GET api/2.0/files/rooms/{id}/links`, with the primary flag set. It  includes the request token that must go with the address. The call also returns 403 if the room type takes no  external links. An admin rule that allows external links only in public rooms also returns 403. If the link was  revoked, the call returns 404 and creates no new link. If the room does not exist, the call also returns 404. If  a string `id` points to a storage account that is not connected, the call returns 400. For a private room, the  call returns 403 and creates no link.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func getRoomsPrimaryExternalLinkWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/link"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check room tag usage
     
     See also:
     REST API Reference for hasTagLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/has-tag-links/
     - parameter tagName2: (path) The tag being checked. Send the same value as the `tagName` query parameter, which is the one the handler reads.      - parameter tagName: (query) The tag to check, spelled exactly as it is stored in the catalog. This query value is the one the handler  reads, so the path segment of the same name has to repeat it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func hasTagLinks(tagName2: String, tagName: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await hasTagLinksWithRequestBuilder(tagName2: tagName2, tagName: tagName, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check room tag usage
     
     See also:
     REST API Reference for hasTagLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/has-tag-links/
     
     - GET /api/2.0/files/tags/{tagName}/haslinks
     - Returns whether any room still has the named tag. Run it before you delete the tag from the catalog. Requires a  DocSpace admin. Other callers get 403. The call is read-only. It returns `true` if at least one active or  archived room has the tag. Then `DELETE api/2.0/files/tags` would remove the tag from those rooms. After you  remove the tag from its last room, the call returns `false`. If the last room with the tag is deleted, the  portal deletes the tag too. Then the call returns 404. Send the name in the path and also as the `tagName` query  parameter. The call reads only the query value. On MySQL, the name match ignores case. If no tag has this name,  or the query has no `tagName`, the call returns 404.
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
     - parameter tagName2: (path) The tag being checked. Send the same value as the `tagName` query parameter, which is the one the handler reads. 
     - parameter tagName: (query) The tag to check, spelled exactly as it is stored in the catalog. This query value is the one the handler  reads, so the path segment of the same name has to repeat it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func hasTagLinksWithRequestBuilder(tagName2: String, tagName: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/files/tags/{tagName}/haslinks"
        let tagName2PreEscape = "\(APIHelper.mapValueToPathItem(tagName2))"
        let tagName2PostEscape = tagName2PreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{tagName}", with: tagName2PostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "tagName": (wrappedValue: tagName?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Pin a room
     
     See also:
     REST API Reference for pinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/pin-room/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func pinRoom(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await pinRoomWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Pin a room
     
     See also:
     REST API Reference for pinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/pin-room/
     
     - PUT /api/2.0/files/rooms/{id}/pin
     - Pins a room to the top of the room list of the caller, and returns the room. Other members do not see the pin.  Pinned rooms stay above other rooms with any sort or filter. Their order among themselves stays the same.  Archiving removes the pin, so pin an unarchived room again. Requires read access to the room. Other callers  get 403. A guest and a DocSpace admin without an invitation can also pin it. The call changes data, and you can  repeat it. By default, an account can pin up to 10 rooms. AI agents and AI rooms have their own limits. Over  the limit, the call returns 403. To free a place, use `PUT api/2.0/files/rooms/{id}/unpin`. An archived room  or a folder that is not a room also returns 403. If the room does not exist, the call returns 404. If a  string `id` points to a storage account that is not connected, the call returns 400.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func pinRoomWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/pin"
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

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Pin a room (third-party storage)
     
     See also:
     REST API Reference for pinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/pin-room/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func pinRoom(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await pinRoomWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Pin a room (third-party storage)
     
     See also:
     REST API Reference for pinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/pin-room/
     
     - PUT /api/2.0/files/rooms/{id}/pin
     - Pins a room to the top of the room list of the caller, and returns the room. Other members do not see the pin.  Pinned rooms stay above other rooms with any sort or filter. Their order among themselves stays the same.  Archiving removes the pin, so pin an unarchived room again. Requires read access to the room. Other callers  get 403. A guest and a DocSpace admin without an invitation can also pin it. The call changes data, and you can  repeat it. By default, an account can pin up to 10 rooms. AI agents and AI rooms have their own limits. Over  the limit, the call returns 403. To free a place, use `PUT api/2.0/files/rooms/{id}/unpin`. An archived room  or a folder that is not a room also returns 403. If the room does not exist, the call returns 404. If a  string `id` points to a storage account that is not connected, the call returns 400.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func pinRoomWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/pin"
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

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Reorder room contents
     
     See also:
     REST API Reference for reorderRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reorder-room/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func reorderRoom(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await reorderRoomWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Reorder room contents
     
     See also:
     REST API Reference for reorderRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reorder-room/
     
     - PUT /api/2.0/files/rooms/{id}/reorder
     - Renumbers the items directly in a room from 1, without gaps or repeats, and returns the room. The items keep  their order. The call moves, renames, copies, or deletes nothing. Files and folders share one sequence. The  call does not change the numbers inside subfolders. The call is meant for rooms with `indexing` turned on,  where lists follow this order. A room without indexing also accepts it. Requires the room manager role in the  room. Other callers get 403. An archived room also returns 403. The call changes data, and you can repeat it.  A second call changes nothing. If the room does not exist or was deleted, the call returns 404. If a string  `id` points to a storage account that is not connected, the call returns 400.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func reorderRoomWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/reorder"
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

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Reorder room contents (third-party storage)
     
     See also:
     REST API Reference for reorderRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reorder-room/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func reorderRoom(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await reorderRoomWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Reorder room contents (third-party storage)
     
     See also:
     REST API Reference for reorderRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reorder-room/
     
     - PUT /api/2.0/files/rooms/{id}/reorder
     - Renumbers the items directly in a room from 1, without gaps or repeats, and returns the room. The items keep  their order. The call moves, renames, copies, or deletes nothing. Files and folders share one sequence. The  call does not change the numbers inside subfolders. The call is meant for rooms with `indexing` turned on,  where lists follow this order. A room without indexing also accepts it. Requires the room manager role in the  room. Other callers get 403. An archived room also returns 403. The call changes data, and you can repeat it.  A second call changes nothing. If the room does not exist or was deleted, the call returns 404. If a string  `id` points to a storage account that is not connected, the call returns 400.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func reorderRoomWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/reorder"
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

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Resend the room invitations
     
     See also:
     REST API Reference for resendEmailInvitations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/resend-email-invitations/
     - parameter id: (path) The room whose invitations are resent, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter userInvitation: (body) Which pending invitations to send again. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func resendEmailInvitations(id: Int, userInvitation: UserInvitation, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await resendEmailInvitationsWithRequestBuilder(id: id, userInvitation: userInvitation, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Resend the room invitations
     
     See also:
     REST API Reference for resendEmailInvitations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/resend-email-invitations/
     
     - POST /api/2.0/files/rooms/{id}/resend
     - Sends the room invitation email again to invited members. If `resendAll` is true, the call sends it to every  pending invitation of the room and ignores `usersIds`. Otherwise, it sends it only to the accounts in  `usersIds`. The call skips accounts that are not room members or that the caller cannot see. If `resendAll` is  false and `usersIds` is empty, the call does nothing. So a 200 does not prove that an email was sent. Requires  the room manager role in the room. Other callers get 403. An archived room also returns 403. The call changes no  data. Do not repeat it. By default, a member who got this invitation in the last 10 minutes gets no new email.  After that, each call sends the email again. The link in the earlier email stays valid. The response has no  body. A body that cannot be read returns 400. If the room does not exist or is a room template, the call returns  404.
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
     - parameter id: (path) The room whose invitations are resent, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter userInvitation: (body) Which pending invitations to send again. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func resendEmailInvitationsWithRequestBuilder(id: Int, userInvitation: UserInvitation, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/resend"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: userInvitation, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Resend the room invitations (third-party storage)
     
     See also:
     REST API Reference for resendEmailInvitations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/resend-email-invitations/
     - parameter id: (path) The room whose invitations are resent, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter userInvitation: (body) Which pending invitations to send again. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func resendEmailInvitations(id: String, userInvitation: UserInvitation, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await resendEmailInvitationsWithRequestBuilder(id: id, userInvitation: userInvitation, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Resend the room invitations (third-party storage)
     
     See also:
     REST API Reference for resendEmailInvitations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/resend-email-invitations/
     
     - POST /api/2.0/files/rooms/{id}/resend
     - Sends the room invitation email again to invited members. If `resendAll` is true, the call sends it to every  pending invitation of the room and ignores `usersIds`. Otherwise, it sends it only to the accounts in  `usersIds`. The call skips accounts that are not room members or that the caller cannot see. If `resendAll` is  false and `usersIds` is empty, the call does nothing. So a 200 does not prove that an email was sent. Requires  the room manager role in the room. Other callers get 403. An archived room also returns 403. The call changes no  data. Do not repeat it. By default, a member who got this invitation in the last 10 minutes gets no new email.  After that, each call sends the email again. The link in the earlier email stays valid. The response has no  body. A body that cannot be read returns 400. If the room does not exist or is a room template, the call returns  404.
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
     - parameter id: (path) The room whose invitations are resent, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter userInvitation: (body) Which pending invitations to send again. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func resendEmailInvitationsWithRequestBuilder(id: String, userInvitation: UserInvitation, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/resend"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: userInvitation, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Search the rooms by metadata
     
     See also:
     REST API Reference for searchRooms Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/search-rooms/
     - parameter roomsMetadataSearchRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func searchRooms(roomsMetadataSearchRequestDto: RoomsMetadataSearchRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await searchRoomsWithRequestBuilder(roomsMetadataSearchRequestDto: roomsMetadataSearchRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Search the rooms by metadata
     
     See also:
     REST API Reference for searchRooms Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/search-rooms/
     
     - POST /api/2.0/files/rooms/search
     - Returns one page of the rooms of a portal section that match a metadata filter. The `searchArea` field picks  the section, by default the active rooms, and `type` limits the room types. The `searchArea` field can also  pick the private rooms section. The active rooms do not include private rooms. With only `metadataTemplateId`,  the call keeps the rooms that have this template. A room must match every condition of `metadataFilters`. The  call searches the `filterValue` text in room titles and metadata values. All given filters combine, and a body  without them lists the whole section. Take the template and field IDs from  `GET api/2.0/files/metadata/templates`. Any signed-in user can call it. If the caller cannot read the section,  the call returns 403. A caller sees only the rooms they created or were invited to. A DocSpace admin sees all  rooms. So an empty list means that the caller sees no matching room. The call is read-only, except that it  stores a `sortBy` value as the default sort order of the account. The `CustomOrder` value is not saved. Without  `sortBy`, the call uses the stored order. You can repeat it with the same body. The rooms come in `folders`, and  `files` stays empty. The `total` field counts all matching rooms before paging. To filter by tags, member,  owner, storage, quota, or privacy, use `GET api/2.0/files/rooms`. The call returns 400 for an unknown template  or field, a field outside the template, or more than 20 conditions. It also returns 400 for an unknown `sortBy`.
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
     - parameter roomsMetadataSearchRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func searchRoomsWithRequestBuilder(roomsMetadataSearchRequestDto: RoomsMetadataSearchRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/search"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomsMetadataSearchRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderContentWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set room template public access
     
     See also:
     REST API Reference for setPublicSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-public-settings/
     - parameter setPublicDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setPublicSettings(setPublicDto: SetPublicDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await setPublicSettingsWithRequestBuilder(setPublicDto: setPublicDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set room template public access
     
     See also:
     REST API Reference for setPublicSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-public-settings/
     
     - PUT /api/2.0/files/roomtemplate/public
     - Changes whether a room template is shared with everyone. If `public` is true, the Everyone group gets read  access. Then any user who can create rooms can use the template with `POST api/2.0/files/rooms/fromtemplate`.  If `public` is false, the Everyone group loses access. In both cases, the call removes access for all other  users and groups of the template. This includes the users from `share` at creation. So you cannot add one  recipient with this call. Only the owner of the template can call it. Other callers get 403, even the portal  owner. The call changes data and returns nothing. You can repeat it with the same body. The call returns 404 if  `id` is an ordinary room or unknown. It returns 400 if the body has no `id` or `id` is less than 1. To read the  setting, use `GET api/2.0/files/roomtemplate/{id}/public`.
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
     - parameter setPublicDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func setPublicSettingsWithRequestBuilder(setPublicDto: SetPublicDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/files/roomtemplate/public"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setPublicDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the room external or invitation link
     
     See also:
     REST API Reference for setRoomLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-link/
     - parameter id: (path) The room the link belongs to, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter roomLinkRequest: (body) The link to create, change or revoke. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setRoomLink(id: Int, roomLinkRequest: RoomLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await setRoomLinkWithRequestBuilder(id: id, roomLinkRequest: roomLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the room external or invitation link
     
     See also:
     REST API Reference for setRoomLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-link/
     
     - PUT /api/2.0/files/rooms/{id}/links
     - Sets one link of a room and returns it. The call creates, changes, or deletes the link. The `linkType` field  selects the type. An invitation link makes each person who opens it a member with `access`. An external link  opens the room without an account. Without `linkId`, the call creates a link. With the ID of a link, it changes  that link. An unknown ID creates a link with this ID. A change replaces all settings, so send every field to  keep. A change keeps the link type. An `access` of `None` deletes the link. Deleting the primary external link  of a public or form-filling room creates and returns a new one. After any other deletion, the body is empty.  Requires the right to manage the links of the room. Other callers get 403. The call changes data. You can repeat  a call with `linkId`, but each call without it creates another link. The `password`, `denyDownload`, and  `internal` fields apply only to external links, and `maxUseCount` only to invitation links. Without `linkId`, an  `internal` of false gives the portal default. In a public room, external links are never internal. There, a  change with `internal` true saves nothing. A past `expirationDate` of an external link leaves its date as it is.  It ignores the date for the primary link of a public or form-filling room. For an invitation link, a past date  returns 400. Only custom, public, and form-filling rooms take external links, and a form-filling room only its  primary one. A room has at most one invitation link, and a second one returns 403. While an admin restricts  external links, the call makes each external link it sets internal. Then, setting an external link in a public  room or deleting its primary link returns 403. Deleting the primary link of a form-filling room also returns 403  if that link is not internal. The call also returns 403 for an invitation link of a private room, a room  template, or too many links. It also returns 403 for a link type or access level the room does not take. The  call returns 400 for a too long title or password, a weak password, or an invalid `maxUseCount` or  `expirationDate`. It also returns 400 if the `linkId` of an invitation link is the ID of an account. If the room  does not exist, the call returns 404. On an item of a private room, a new link needs `linkPublicKey`,  `linkPrivateKeyEnc`, and `linkProofHash`. A change of a link may leave them out. It may send only  `linkSecretWraps`, to add a manager's wrap of the link's secret. A new password sends a new `linkPrivateKeyEnc`  and `linkProofHash` with the same `linkPublicKey`. Such a link reads only and takes `passwordRequired` instead  of `password`. A new link without `passwordRequired` asks for a password. A changed link keeps its value, and  only new key fields may change it. Only a file link with `expirationDate` may set `passwordRequired` to false.  On other items, the call ignores `passwordRequired`, `linkSecretWraps`, and the key fields. A visitor opens such  a link only with its proof, through `POST api/2.0/files/share/{key}/password`. In a private room, only the room  owner and room managers set and revoke links. Other callers get 403. A new such link without key fields also  returns 403. One with other access or with `denyDownload` also returns 403. It also returns 403 if  `passwordRequired` is false on any other link. Such links are closed while the portal setting for them or the  encrypted rooms app is off. An archived room and a Virtual Data Room that restricts downloading also close them.  Then setting a link returns 403. Revoking returns 403 too in an archived room and while the app is off. It  returns 400 if `linkPublicKey` or `linkProofHash` is not base64 of 32 bytes. An empty or too long  `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A wrap in `linkSecretWraps` for  anybody but the room owner and room managers also returns 400. A new `linkId` that belongs to a user, a group,  or another link also returns 400. A changed link with another `linkPublicKey` also returns 400. A changed  `passwordRequired` without new key fields also returns 400. A change that meets a revocation of the link under  way returns 404. A change sent after the revocation sets a new link under that id.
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
     - parameter id: (path) The room the link belongs to, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter roomLinkRequest: (body) The link to create, change or revoke. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func setRoomLinkWithRequestBuilder(id: Int, roomLinkRequest: RoomLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the room external or invitation link (third-party storage)
     
     See also:
     REST API Reference for setRoomLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-link/
     - parameter id: (path) The room the link belongs to, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter roomLinkRequest: (body) The link to create, change or revoke. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setRoomLink(id: String, roomLinkRequest: RoomLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await setRoomLinkWithRequestBuilder(id: id, roomLinkRequest: roomLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the room external or invitation link (third-party storage)
     
     See also:
     REST API Reference for setRoomLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-link/
     
     - PUT /api/2.0/files/rooms/{id}/links
     - Sets one link of a room and returns it. The call creates, changes, or deletes the link. The `linkType` field  selects the type. An invitation link makes each person who opens it a member with `access`. An external link  opens the room without an account. Without `linkId`, the call creates a link. With the ID of a link, it changes  that link. An unknown ID creates a link with this ID. A change replaces all settings, so send every field to  keep. A change keeps the link type. An `access` of `None` deletes the link. Deleting the primary external link  of a public or form-filling room creates and returns a new one. After any other deletion, the body is empty.  Requires the right to manage the links of the room. Other callers get 403. The call changes data. You can repeat  a call with `linkId`, but each call without it creates another link. The `password`, `denyDownload`, and  `internal` fields apply only to external links, and `maxUseCount` only to invitation links. Without `linkId`, an  `internal` of false gives the portal default. In a public room, external links are never internal. There, a  change with `internal` true saves nothing. A past `expirationDate` of an external link leaves its date as it is.  It ignores the date for the primary link of a public or form-filling room. For an invitation link, a past date  returns 400. Only custom, public, and form-filling rooms take external links, and a form-filling room only its  primary one. A room has at most one invitation link, and a second one returns 403. While an admin restricts  external links, the call makes each external link it sets internal. Then, setting an external link in a public  room or deleting its primary link returns 403. Deleting the primary link of a form-filling room also returns 403  if that link is not internal. The call also returns 403 for an invitation link of a private room, a room  template, or too many links. It also returns 403 for a link type or access level the room does not take. The  call returns 400 for a too long title or password, a weak password, or an invalid `maxUseCount` or  `expirationDate`. It also returns 400 if the `linkId` of an invitation link is the ID of an account. If the room  does not exist, the call returns 404. On an item of a private room, a new link needs `linkPublicKey`,  `linkPrivateKeyEnc`, and `linkProofHash`. A change of a link may leave them out. It may send only  `linkSecretWraps`, to add a manager's wrap of the link's secret. A new password sends a new `linkPrivateKeyEnc`  and `linkProofHash` with the same `linkPublicKey`. Such a link reads only and takes `passwordRequired` instead  of `password`. A new link without `passwordRequired` asks for a password. A changed link keeps its value, and  only new key fields may change it. Only a file link with `expirationDate` may set `passwordRequired` to false.  On other items, the call ignores `passwordRequired`, `linkSecretWraps`, and the key fields. A visitor opens such  a link only with its proof, through `POST api/2.0/files/share/{key}/password`. In a private room, only the room  owner and room managers set and revoke links. Other callers get 403. A new such link without key fields also  returns 403. One with other access or with `denyDownload` also returns 403. It also returns 403 if  `passwordRequired` is false on any other link. Such links are closed while the portal setting for them or the  encrypted rooms app is off. An archived room and a Virtual Data Room that restricts downloading also close them.  Then setting a link returns 403. Revoking returns 403 too in an archived room and while the app is off. It  returns 400 if `linkPublicKey` or `linkProofHash` is not base64 of 32 bytes. An empty or too long  `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A wrap in `linkSecretWraps` for  anybody but the room owner and room managers also returns 400. A new `linkId` that belongs to a user, a group,  or another link also returns 400. A changed link with another `linkPublicKey` also returns 400. A changed  `passwordRequired` without new key fields also returns 400. A change that meets a revocation of the link under  way returns 404. A change sent after the revocation sets a new link under that id.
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
     - parameter id: (path) The room the link belongs to, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter roomLinkRequest: (body) The link to create, change or revoke. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func setRoomLinkWithRequestBuilder(id: String, roomLinkRequest: RoomLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the room access rights
     
     See also:
     REST API Reference for setRoomSecurity Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-security/
     - parameter id: (path) The room whose membership changes, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter roomInvitationRequest: (body) The membership changes to apply, together with how the people concerned are notified. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomSecurityWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setRoomSecurity(id: Int, roomInvitationRequest: RoomInvitationRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomSecurityWrapper {
        return try await setRoomSecurityWithRequestBuilder(id: id, roomInvitationRequest: roomInvitationRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the room access rights
     
     See also:
     REST API Reference for setRoomSecurity Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-security/
     
     - PUT /api/2.0/files/rooms/{id}/share
     - Changes the members of a room in one call, and returns the access of the listed subjects. The call can add,  change, and remove members. Each entry names an account, a group, or the email of a person without an account.  An `access` of `None` removes the subject from the room. A member removed from an AI project also loses the chat  threads they created there, with their files. Requires the room manager role in the room. Other  callers get 403. The call changes data, and you can repeat it with the same body. It skips a subject that  already has the listed access, so a repeat sends no email. If `notify` is true, the portal emails the invitation  with `message`. A person who got the same invitation or access email for this room recently gets no new one. A  new `message` does not change this. The call ignores an entry without an access level. If a subject is listed  twice, the last level wins. An empty list changes nothing. The call skips subjects that the caller cannot see,  except current members that the room owner changes. So compare the answer with the request. Without `force`, the  call does not remove a member who has a form role. It reports this in `error` instead. The answer can also carry  a `warning`. The call returns 400 for an invalid or too long `email`, too many email invitations, or an invalid  `culture`. It returns 403 if an entry has an email and the portal forbids guest invitations. It also returns 403  if a subject cannot get the access, such as a user or guest as room manager. In a private room, a new member  without encryption keys also returns 403. A group also returns 403 there, but removing a group works. Such a  refusal changes nothing. If the room does not exist, the call returns 404.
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
     - parameter id: (path) The room whose membership changes, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter roomInvitationRequest: (body) The membership changes to apply, together with how the people concerned are notified. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomSecurityWrapper> 
     */
    open class func setRoomSecurityWithRequestBuilder(id: Int, roomInvitationRequest: RoomInvitationRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomSecurityWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/share"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomInvitationRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomSecurityWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the room access rights (third-party storage)
     
     See also:
     REST API Reference for setRoomSecurity Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-security/
     - parameter id: (path) The room whose membership changes, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter roomInvitationRequest: (body) The membership changes to apply, together with how the people concerned are notified. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RoomSecurityWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setRoomSecurity(id: String, roomInvitationRequest: RoomInvitationRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> RoomSecurityWrapper {
        return try await setRoomSecurityWithRequestBuilder(id: id, roomInvitationRequest: roomInvitationRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the room access rights (third-party storage)
     
     See also:
     REST API Reference for setRoomSecurity Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-room-security/
     
     - PUT /api/2.0/files/rooms/{id}/share
     - Changes the members of a room in one call, and returns the access of the listed subjects. The call can add,  change, and remove members. Each entry names an account, a group, or the email of a person without an account.  An `access` of `None` removes the subject from the room. A member removed from an AI project also loses the chat  threads they created there, with their files. Requires the room manager role in the room. Other  callers get 403. The call changes data, and you can repeat it with the same body. It skips a subject that  already has the listed access, so a repeat sends no email. If `notify` is true, the portal emails the invitation  with `message`. A person who got the same invitation or access email for this room recently gets no new one. A  new `message` does not change this. The call ignores an entry without an access level. If a subject is listed  twice, the last level wins. An empty list changes nothing. The call skips subjects that the caller cannot see,  except current members that the room owner changes. So compare the answer with the request. Without `force`, the  call does not remove a member who has a form role. It reports this in `error` instead. The answer can also carry  a `warning`. The call returns 400 for an invalid or too long `email`, too many email invitations, or an invalid  `culture`. It returns 403 if an entry has an email and the portal forbids guest invitations. It also returns 403  if a subject cannot get the access, such as a user or guest as room manager. In a private room, a new member  without encryption keys also returns 403. A group also returns 403 there, but removing a group works. Such a  refusal changes nothing. If the room does not exist, the call returns 404.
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
     - parameter id: (path) The room whose membership changes, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter roomInvitationRequest: (body) The membership changes to apply, together with how the people concerned are notified. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<RoomSecurityWrapper> 
     */
    open class func setRoomSecurityWithRequestBuilder(id: String, roomInvitationRequest: RoomInvitationRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<RoomSecurityWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/share"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: roomInvitationRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<RoomSecurityWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start external DB sync
     
     See also:
     REST API Reference for startExternalDbSync Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-external-db-sync/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ExternalDbSyncTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startExternalDbSync(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ExternalDbSyncTaskWrapper {
        return try await startExternalDbSyncWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start external DB sync
     
     See also:
     REST API Reference for startExternalDbSync Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-external-db-sync/
     
     - POST /api/2.0/files/rooms/{id}/externaldbsync
     - Starts a job that exports the data of all original forms of a form filling room to the external  database. Requires editing access to a form filling room. Other callers get 403. Any other room also  returns 403. The call queues work and returns the job record. Repeat  `GET api/2.0/files/rooms/{id}/externaldbsync` until `isCompleted` is true. Then read `forms` for the result of each form. A form that fails does not stop  the others. It gets `success` false and its own `error`. While a job runs, a new call returns that job and  starts no second one. So you can repeat the call. After a job ends, a new call starts a new job. The new job  exports only the form data that the database does not have yet. The room keeps one job record. If no external  database is configured, the call returns 400 and queues nothing. If the room does not exist, the call returns  404.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ExternalDbSyncTaskWrapper> 
     */
    open class func startExternalDbSyncWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ExternalDbSyncTaskWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/externaldbsync"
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

        let localVariableRequestBuilder: RequestBuilder<ExternalDbSyncTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the room index export
     
     See also:
     REST API Reference for startRoomIndexExport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-room-index-export/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startRoomIndexExport(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await startRoomIndexExportWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the room index export
     
     See also:
     REST API Reference for startRoomIndexExport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-room-index-export/
     
     - POST /api/2.0/files/rooms/{id}/indexexport
     - Starts a background job that exports the index of a room to a spreadsheet, and returns the job. The room must  have indexing turned on. Requires a DocSpace admin or the room role room manager in this room. Other callers  get 403. It also returns 403 if the folder is not a room, the room is archived, or indexing is turned off. The  call queues work. Each account has one export job. If an earlier job still runs, the call returns that job and  starts nothing. So a repeated call during the export changes nothing. After the job ends, a new call replaces it  with a new job, which saves another spreadsheet. Repeat `GET api/2.0/files/rooms/indexexport` until  `isCompleted` is true. Then read `status` to tell success from failure or cancellation. The portal saves the  spreadsheet in the My documents section of the caller, not in the room. The `resultFileId` and `resultFileUrl`  fields of the job point to it. To cancel the job, use `DELETE api/2.0/files/rooms/indexexport`. If the room does  not exist or is a room template, the call returns 404.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func startRoomIndexExportWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/indexexport"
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

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the room index export
     
     See also:
     REST API Reference for terminateRoomIndexExport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-room-index-export/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateRoomIndexExport(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateRoomIndexExportWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the room index export
     
     See also:
     REST API Reference for terminateRoomIndexExport Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-room-index-export/
     
     - DELETE /api/2.0/files/rooms/indexexport
     - Cancels the room index export job of the caller and deletes the job. Any signed-in user can call it. The call  acts only on the caller's own job, so you cannot stop the job of another account. The call changes data. If the  caller has no job, the call changes nothing, so you can repeat it. The cancellation is asynchronous. A job that  is already saving the file may still finish. A spreadsheet saved before the cancellation stays in the My  documents section of the caller. After this call, `GET api/2.0/files/rooms/indexexport` returns an empty body  until a new export starts. The response has no body and does not say whether a job was running.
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
     - returns: RequestBuilder<Void> 
     */
    open class func terminateRoomIndexExportWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/files/rooms/indexexport"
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
     Unarchive a room
     
     See also:
     REST API Reference for unarchiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unarchive-room/
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unarchiveRoom(id: Int, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationWrapper {
        return try await unarchiveRoomWithRequestBuilder(id: id, archiveRoomRequest: archiveRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unarchive a room
     
     See also:
     REST API Reference for unarchiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unarchive-room/
     
     - PUT /api/2.0/files/rooms/{id}/unarchive
     - Starts a background job that moves a room from the Archive section back to Rooms, and returns the job record.  The room becomes writable again with its members, tags, logo, and links. The job does not restore the pins of  the members. To pin the room again, use `PUT api/2.0/files/rooms/{id}/pin`. Requires the room manager role in  the room. Other callers get 403. The call queues work. Repeat `GET api/2.0/files/fileops` until `finished` is  true. The room may leave the archive before `finished` becomes true. You can repeat the call. A room that is not  archived stays where it is. The `deleteAfter` field sets only how long the finished record stays. A folder that  is not a room returns 403. A room with a file that is locked or being edited also returns 403. The call returns  404 if the room does not exist, was deleted, or is a room template. If a string `id` points to a storage account  that is not connected, the call returns 400.  Raises the `room.restored` webhook once the queued operation moves the room out of the archive, for AI agents too.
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
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationWrapper> 
     */
    open class func unarchiveRoomWithRequestBuilder(id: Int, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/unarchive"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: archiveRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unarchive a room (third-party storage)
     
     See also:
     REST API Reference for unarchiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unarchive-room/
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unarchiveRoom(id: String, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationWrapper {
        return try await unarchiveRoomWithRequestBuilder(id: id, archiveRoomRequest: archiveRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unarchive a room (third-party storage)
     
     See also:
     REST API Reference for unarchiveRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unarchive-room/
     
     - PUT /api/2.0/files/rooms/{id}/unarchive
     - Starts a background job that moves a room from the Archive section back to Rooms, and returns the job record.  The room becomes writable again with its members, tags, logo, and links. The job does not restore the pins of  the members. To pin the room again, use `PUT api/2.0/files/rooms/{id}/pin`. Requires the room manager role in  the room. Other callers get 403. The call queues work. Repeat `GET api/2.0/files/fileops` until `finished` is  true. The room may leave the archive before `finished` becomes true. You can repeat the call. A room that is not  archived stays where it is. The `deleteAfter` field sets only how long the finished record stays. A folder that  is not a room returns 403. A room with a file that is locked or being edited also returns 403. The call returns  404 if the room does not exist, was deleted, or is a room template. If a string `id` points to a storage account  that is not connected, the call returns 400.  Raises the `room.restored` webhook once the queued operation moves the room out of the archive, for AI agents too.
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
     - parameter id: (path) The room to move, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter archiveRoomRequest: (body) The body of the request. It carries only the lifetime of the job record, so an empty object is a normal  request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationWrapper> 
     */
    open class func unarchiveRoomWithRequestBuilder(id: String, archiveRoomRequest: ArchiveRoomRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/unarchive"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: archiveRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unpin a room
     
     See also:
     REST API Reference for unpinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unpin-room/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unpinRoom(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await unpinRoomWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unpin a room
     
     See also:
     REST API Reference for unpinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unpin-room/
     
     - PUT /api/2.0/files/rooms/{id}/unpin
     - Unpins a room for the caller and returns the room. The call changes only the order of the room list of the  caller. The room, its members, and its contents stay the same. Unpinning frees a pin place of the account. AI  rooms have their own places. So use this call when `PUT api/2.0/files/rooms/{id}/pin` returns 403 for the  limit. Requires read access to the room. Other callers get 403. The call changes data, and you can repeat it.  A room that is not pinned returns 200 and changes nothing. So the answer does not show that the room was  pinned. An archived room or a folder that is not a room returns 403. If the room does not exist or was  deleted, the call returns 404. If a string `id` points to a storage account that is not connected, the call  returns 400.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func unpinRoomWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/unpin"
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

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unpin a room (third-party storage)
     
     See also:
     REST API Reference for unpinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unpin-room/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unpinRoom(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await unpinRoomWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unpin a room (third-party storage)
     
     See also:
     REST API Reference for unpinRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unpin-room/
     
     - PUT /api/2.0/files/rooms/{id}/unpin
     - Unpins a room for the caller and returns the room. The call changes only the order of the room list of the  caller. The room, its members, and its contents stay the same. Unpinning frees a pin place of the account. AI  rooms have their own places. So use this call when `PUT api/2.0/files/rooms/{id}/pin` returns 403 for the  limit. Requires read access to the room. Other callers get 403. The call changes data, and you can repeat it.  A room that is not pinned returns 200 and changes nothing. So the answer does not show that the room was  pinned. An archived room or a folder that is not a room returns 403. If the room does not exist or was  deleted, the call returns 404. If a string `id` points to a storage account that is not connected, the call  returns 400.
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
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func unpinRoomWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/unpin"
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

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a room
     
     See also:
     REST API Reference for updateRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room/
     - parameter id: (path) The room to update, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter updateRoomRequest: (body) The fields to change. Only the properties present in the object are applied, and a property that the object  does not define is rejected instead of being ignored. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateRoom(id: Int, updateRoomRequest: UpdateRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await updateRoomWithRequestBuilder(id: id, updateRoomRequest: updateRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a room
     
     See also:
     REST API Reference for updateRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room/
     
     - PUT /api/2.0/files/rooms/{id}
     - Changes the settings of a room and returns the whole room. The call changes only the fields in the body. An  empty body changes nothing. Requires the room manager role in the room. Other callers get 403. A DocSpace  admin without an invitation also gets 403. The call changes data, and you can repeat it with the same body.  The portal deletes an uploaded image after use. So a repeated `logo` or uploaded `watermark.imageUrl` returns  404. After each call with `lifetime`, the portal waits 6 hours by default before it deletes expired files. The  call trims a `title` and cleans it as at room creation. A blank `title` changes nothing. The `tags` array  replaces all tags of the room, and an empty array removes them. An empty `color` restores the default color. An  empty `cover` removes the cover. A `quota` of `-1` removes the custom limit. Any other negative `quota` restores  the portal default. A positive `quota` works only while the room quota feature is turned on. If you turn on  `indexing`, the call renumbers the room contents. The call returns 400 if the body has a property that the room  update does not define. It also returns 400 for `chatSettings` in a room that is not an AI room. A private room  with `indexing`, `lifetime`, or `watermark` also returns 400. If a new logo or watermark image does not fit the  portal storage quota, the call returns 402. It returns 403 for a room in Trash or in the archive, or a `quota`  over the portal limit. It also returns 403 if `logo.tmpFile` is not an image the caller uploaded. If the room or  the uploaded image does not exist, the call returns 404. To crop and set only a logo, use  `POST api/2.0/files/rooms/{id}/logo`.  Raises the `room.updated` webhook on every successful call, even one that changes nothing. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base. Raises the `folder.updated` webhook instead when the ID is a folder inside the room, not the room itself.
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
     - parameter id: (path) The room to update, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter updateRoomRequest: (body) The fields to change. Only the properties present in the object are applied, and a property that the object  does not define is rejected instead of being ignored. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func updateRoomWithRequestBuilder(id: Int, updateRoomRequest: UpdateRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a room (third-party storage)
     
     See also:
     REST API Reference for updateRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room/
     - parameter id: (path) The room to update, named by the identifier that `GET api/2.0/files/rooms` reports for it.      - parameter updateRoomRequest: (body) The fields to change. Only the properties present in the object are applied, and a property that the object  does not define is rejected instead of being ignored. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateRoom(id: String, updateRoomRequest: UpdateRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await updateRoomWithRequestBuilder(id: id, updateRoomRequest: updateRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a room (third-party storage)
     
     See also:
     REST API Reference for updateRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room/
     
     - PUT /api/2.0/files/rooms/{id}
     - Changes the settings of a room and returns the whole room. The call changes only the fields in the body. An  empty body changes nothing. Requires the room manager role in the room. Other callers get 403. A DocSpace  admin without an invitation also gets 403. The call changes data, and you can repeat it with the same body.  The portal deletes an uploaded image after use. So a repeated `logo` or uploaded `watermark.imageUrl` returns  404. After each call with `lifetime`, the portal waits 6 hours by default before it deletes expired files. The  call trims a `title` and cleans it as at room creation. A blank `title` changes nothing. The `tags` array  replaces all tags of the room, and an empty array removes them. An empty `color` restores the default color. An  empty `cover` removes the cover. A `quota` of `-1` removes the custom limit. Any other negative `quota` restores  the portal default. A positive `quota` works only while the room quota feature is turned on. If you turn on  `indexing`, the call renumbers the room contents. The call returns 400 if the body has a property that the room  update does not define. It also returns 400 for `chatSettings` in a room that is not an AI room. A private room  with `indexing`, `lifetime`, or `watermark` also returns 400. If a new logo or watermark image does not fit the  portal storage quota, the call returns 402. It returns 403 for a room in Trash or in the archive, or a `quota`  over the portal limit. It also returns 403 if `logo.tmpFile` is not an image the caller uploaded. If the room or  the uploaded image does not exist, the call returns 404. To crop and set only a logo, use  `POST api/2.0/files/rooms/{id}/logo`.  Raises the `room.updated` webhook on every successful call, even one that changes nothing. Raises the `agent.updated` webhook instead when the room is an AI agent. Raises the `skillSet.updated` webhook instead when the room is a skill set. Raises the `knowledgeBase.updated` webhook instead when the room is a knowledge base. Raises the `folder.updated` webhook instead when the ID is a folder inside the room, not the room itself.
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
     - parameter id: (path) The room to update, named by the identifier that `GET api/2.0/files/rooms` reports for it. 
     - parameter updateRoomRequest: (body) The fields to change. Only the properties present in the object are applied, and a property that the object  does not define is rejected instead of being ignored. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func updateRoomWithRequestBuilder(id: String, updateRoomRequest: UpdateRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Rename a room tag
     
     See also:
     REST API Reference for updateRoomTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room-tag/
     - parameter updateTagRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateRoomTag(updateTagRequestDto: UpdateTagRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await updateRoomTagWithRequestBuilder(updateTagRequestDto: updateTagRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Rename a room tag
     
     See also:
     REST API Reference for updateRoomTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-room-tag/
     
     - PUT /api/2.0/files/tags
     - Renames a custom room tag of the portal. Every room with this tag then shows the new name. Use the old name  exactly as `GET api/2.0/files/tags` returns it. Requires a DocSpace admin. Other callers get 403. A room admin  can create tags but also gets 403 here. The call changes data, and a repeated call returns 404. It returns the  new name. After the rename, a `tags` filter of `GET api/2.0/files/rooms` with the old name finds no rooms. If  no tag has the old name, the call returns 404. The call returns 400 if a name is empty, has only spaces, or is  too long. It also returns 400 if any tag already has the new name, even this tag. So you cannot merge two tags.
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
     - parameter updateTagRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func updateRoomTagWithRequestBuilder(updateTagRequestDto: UpdateTagRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/files/tags"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateTagRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Upload a room logo image
     
     See also:
     REST API Reference for uploadRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-room-logo/
     - parameter file: (form) The image data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: UploadResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadRoomLogo(file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> UploadResultWrapper {
        return try await uploadRoomLogoWithRequestBuilder(file: file, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Upload a room logo image
     
     See also:
     REST API Reference for uploadRoomLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-room-logo/
     
     - POST /api/2.0/files/logos
     - Saves an image in temporary storage and returns its path. This is the first step of setting a room logo, and  no room changes. Then pass the path as `tmpFile` to `POST api/2.0/files/rooms/{id}/logo` with the crop area.  Requires a DocSpace admin or a room admin. Other callers get 403. The call changes data in temporary storage  only, and each call creates a new path. So you can repeat it. Send the image as multipart form data. The call  uses the first file and ignores other parts. It converts the image to PNG and scales it down to fit 1280 by 1280  pixels. The call returns 400 if the request is not a multipart form or has no file. It also returns 400 if the  image is empty, over the size limit, or not a readable PNG or JPEG.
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
     - parameter file: (form) The image data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<UploadResultWrapper> 
     */
    open class func uploadRoomLogoWithRequestBuilder(file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<UploadResultWrapper> {
        let localVariablePath = "/api/2.0/files/logos"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "File": file?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<UploadResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
