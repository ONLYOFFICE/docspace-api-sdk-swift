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

open class RoomsAIApi {

    /**
     Create knowledge base from a room
     
     See also:
     REST API Reference for createKnowledgeBaseFromRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-knowledge-base-from-room/
     - parameter id: (path) ID of the room to take the files from, as `GET api/2.0/files/rooms` lists it.      - parameter createKnowledgeBaseFromRoomRequest: (body) The parameters of the knowledge base. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: KnowledgeBaseCreatingStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createKnowledgeBaseFromRoom(id: Int, createKnowledgeBaseFromRoomRequest: CreateKnowledgeBaseFromRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> KnowledgeBaseCreatingStatusWrapper {
        return try await createKnowledgeBaseFromRoomWithRequestBuilder(id: id, createKnowledgeBaseFromRoomRequest: createKnowledgeBaseFromRoomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create knowledge base from a room
     
     See also:
     REST API Reference for createKnowledgeBaseFromRoom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-knowledge-base-from-room/
     
     - POST /api/2.0/files/rooms/{id}/knowledgebase
     - Starts a job that makes a knowledge base from a room and returns the progress record of the job.  Requires `security.CreateKnowledgeBase` of the room to be true for the caller. Other callers get 403.  The call queues work. The knowledge base does not exist yet when the response arrives.  Pass `id` of the answer to `GET api/2.0/files/rooms/knowledgebase/status` and repeat it until `isCompleted` is true.  A non-null `error` means that the job failed or stopped. A failed job deletes its copies and the knowledge base.  It keeps the knowledge base if it holds a folder or a file the job did not copy.  The job fails if the room has no eligible file when it runs. It then creates no knowledge base.  The job copies the current version of every eligible file into the root of the knowledge base.  Folders are not kept. A copy whose name is taken gets a free name.  The source room is not changed. Its members, links, tags, logo, and settings are not carried over.  The job skips a file that it cannot copy and counts it in `skippedCount`.  Each copied file is queued for indexing.  Each call starts a new job, even while other jobs of yours are queued or running.  The job checks the AI agent limit again when it creates the knowledge base. Past the limit, it ends with an `error`.  The call returns 400 if the body cannot be read, or if `title` is missing, blank or too long.  It also returns 400 for a protected room without `confirmProtected`.  Call `GET api/2.0/files/rooms/{id}/knowledgebase/summary` first to see whether the room is protected and has eligible files.  It returns 402 if the portal reached the AI agent limit of its plan.  It also returns 402 if the tariff of the portal is restricted.  It also returns 403 if AI features are turned off on the portal.  If no room has this id, the call returns 404.  Raises the `knowledgeBase.created` webhook once the queued job creates the knowledge base. Raises the `file.copied` webhook for each file the queued job copies. Raises the `file.deleted` webhook for each copy a failed job deletes from a knowledge base it keeps. Raises the `knowledgeBase.deleted` webhook when a failed job deletes the knowledge base it created.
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
     - parameter id: (path) ID of the room to take the files from, as `GET api/2.0/files/rooms` lists it. 
     - parameter createKnowledgeBaseFromRoomRequest: (body) The parameters of the knowledge base. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<KnowledgeBaseCreatingStatusWrapper> 
     */
    open class func createKnowledgeBaseFromRoomWithRequestBuilder(id: Int, createKnowledgeBaseFromRoomRequest: CreateKnowledgeBaseFromRoomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<KnowledgeBaseCreatingStatusWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/knowledgebase"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createKnowledgeBaseFromRoomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<KnowledgeBaseCreatingStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the knowledge base creation progress
     
     See also:
     REST API Reference for getKnowledgeBaseCreatingStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-knowledge-base-creating-status/
     - parameter id: (query) The job to report on, as `id` of the answer that started it. Without it, every job of the caller is reported.  An ID that is not among the caller's jobs gives an empty list, not an error. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: KnowledgeBaseCreatingStatusArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getKnowledgeBaseCreatingStatus(id: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> KnowledgeBaseCreatingStatusArrayWrapper {
        return try await getKnowledgeBaseCreatingStatusWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the knowledge base creation progress
     
     See also:
     REST API Reference for getKnowledgeBaseCreatingStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-knowledge-base-creating-status/
     
     - GET /api/2.0/files/rooms/knowledgebase/status
     - Returns the progress of the jobs that `POST api/2.0/files/rooms/{id}/knowledgebase` started for your account.  Pass `id` to read one job. Without it, the call lists all your jobs, oldest first.  Any signed-in user can call it. The call shows only the jobs of your own account.  The call is read-only. This is the call to poll.  Repeat it until `isCompleted` is true. Then pass `roomId` to `GET api/2.0/files/rooms/{id}` to read the room.  A non-null `error` means that the job failed. The job then deletes the knowledge base and sets `roomId` to -1.  If `roomId` still names a room next to an `error`, the job kept that room.  It keeps a room it cannot delete, or one that holds a folder or a file it did not copy.  From a room it keeps, it deletes the copies it can name. A stopped job may leave some copies.  If the job fails while it creates the knowledge base, `roomId` stays -1, even if the room was saved.  If the worker stops before the job ends, the job deletes nothing. Its record is gone within about 11 minutes.  The record is kept for about 11 minutes after the job ends.  A job that waits in the queue for more than 11 minutes is missing from the list until it ends.  Read with its `id`, it is shown again once it starts.  If you have no job, or none with this `id`, the list is empty.  It returns 403 if AI features are turned off on the portal.  It also returns 402 if the tariff of the portal is restricted.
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
     - parameter id: (query) The job to report on, as `id` of the answer that started it. Without it, every job of the caller is reported.  An ID that is not among the caller's jobs gives an empty list, not an error. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<KnowledgeBaseCreatingStatusArrayWrapper> 
     */
    open class func getKnowledgeBaseCreatingStatusWithRequestBuilder(id: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<KnowledgeBaseCreatingStatusArrayWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/knowledgebase/status"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "id": (wrappedValue: id?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<KnowledgeBaseCreatingStatusArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the knowledge base source summary
     
     See also:
     REST API Reference for getKnowledgeBaseSourceSummary Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-knowledge-base-source-summary/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: KnowledgeBaseSourceSummaryWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getKnowledgeBaseSourceSummary(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> KnowledgeBaseSourceSummaryWrapper {
        return try await getKnowledgeBaseSourceSummaryWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the knowledge base source summary
     
     See also:
     REST API Reference for getKnowledgeBaseSourceSummary Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-knowledge-base-source-summary/
     
     - GET /api/2.0/files/rooms/{id}/knowledgebase/summary
     - Returns what a knowledge base made from a room would take and what it would leave out.  Requires `security.CreateKnowledgeBase` of the room to be true for the caller. Other callers get 403.  The call is read-only. Call it before `POST api/2.0/files/rooms/{id}/knowledgebase`.  It counts the files at every depth of the room.  Files in the form filling folders of a Form filling room or a Virtual Data Room are left out.  Each skipped file is counted under one reason.  A file the caller cannot read is neither counted nor listed.  If the caller may not copy or download files of the room, every readable file counts as `noAccess`.  The call reads no more than 2000 files of the room, for no more than 20 seconds.  If it stops before the last file, `complete` is false and the counts cover only the files it looked at.  The `files` list names at most 1000 of the counted files, those with the lowest IDs.  The numbers describe the room at the moment of the call. The job counts again when it copies.  It also returns 403 if AI features are turned off on the portal.  If no room has this id, the call returns 404.  It returns 402 if the tariff of the portal is restricted.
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
     - returns: RequestBuilder<KnowledgeBaseSourceSummaryWrapper> 
     */
    open class func getKnowledgeBaseSourceSummaryWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<KnowledgeBaseSourceSummaryWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/knowledgebase/summary"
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

        let localVariableRequestBuilder: RequestBuilder<KnowledgeBaseSourceSummaryWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the AI agent model
     
     See also:
     REST API Reference for getProjectModel Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-project-model/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiProjectModelWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getProjectModel(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiProjectModelWrapper {
        return try await getProjectModelWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the AI agent model
     
     See also:
     REST API Reference for getProjectModel Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-project-model/
     
     - GET /api/2.0/files/rooms/{id}/model
     - Returns the AI model selected for the chat of an AI agent, as the ID of an AI model profile.  Requires read access to the agent. Other callers get 403.  The call is read-only and returns only the agent's own choice.  If `profileId` is null, the chat uses the portal-wide model, which this call does not return.  If the ID is not an AI agent, the call returns 404.  It also returns 403 if AI features are turned off on the portal.  To change the model, use `PUT api/2.0/files/rooms/{id}/model`.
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
     - returns: RequestBuilder<AiProjectModelWrapper> 
     */
    open class func getProjectModelWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiProjectModelWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/model"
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

        let localVariableRequestBuilder: RequestBuilder<AiProjectModelWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the AI agent sources
     
     See also:
     REST API Reference for getProjectSources Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-project-sources/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiProjectSourcesWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getProjectSources(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiProjectSourcesWrapper {
        return try await getProjectSourcesWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the AI agent sources
     
     See also:
     REST API Reference for getProjectSources Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-project-sources/
     
     - GET /api/2.0/files/rooms/{id}/sources
     - Returns the skill sets and knowledge bases linked to an AI agent as its sources.  Requires read access to the agent. Other callers get 403.  The call is read-only and returns the two kinds of rooms in separate lists.  Both lists are empty when nothing is linked.  If the ID is not an AI agent, the call returns 404.  It also returns 403 if AI features are turned off on the portal.  To link sources, use `POST api/2.0/files/rooms/{id}/sources`.  To unlink them, use `DELETE api/2.0/files/rooms/{id}/sources`.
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
     - returns: RequestBuilder<AiProjectSourcesWrapper> 
     */
    open class func getProjectSourcesWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiProjectSourcesWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/sources"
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

        let localVariableRequestBuilder: RequestBuilder<AiProjectSourcesWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the AI agents of a room
     
     See also:
     REST API Reference for getRoomProjects Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-projects/
     - parameter id: (path) ID of the knowledge base or skill set. Take it from `GET api/2.0/files/rooms` with `searchArea=AiHub`.      - parameter count: (query) The size of the page: the maximum number of agents to return. (optional)     - parameter startIndex: (query) The number of agents to skip from the start of the list sorted by title. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiRoomProjectArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomProjects(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiRoomProjectArrayWrapper {
        return try await getRoomProjectsWithRequestBuilder(id: id, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the AI agents of a room
     
     See also:
     REST API Reference for getRoomProjects Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-projects/
     
     - GET /api/2.0/files/rooms/{id}/projects
     - Returns the AI agents that use a knowledge base or skill set as a source, one page at a time.  Requires read access to the room. Other callers get 403.  The call is read-only.  It lists only the agents the caller created or is a member of, for a DocSpace admin too.  So the list can be shorter than `linkedProjectsCount` of the room, which counts every agent.  The call sorts the agents by title.  The total in the answer counts the listed agents of all pages.  A room that no listed agent uses gives an empty list.  An unknown ID or another kind of room, such as an AI agent, returns 404.  The call returns 400 if `count` or `startIndex` is out of range.  It also returns 403 if AI features are turned off on the portal.  To see the sources of an agent, use `GET api/2.0/files/rooms/{id}/sources`.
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
     - parameter id: (path) ID of the knowledge base or skill set. Take it from `GET api/2.0/files/rooms` with `searchArea=AiHub`. 
     - parameter count: (query) The size of the page: the maximum number of agents to return. (optional)
     - parameter startIndex: (query) The number of agents to skip from the start of the list sorted by title. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiRoomProjectArrayWrapper> 
     */
    open class func getRoomProjectsWithRequestBuilder(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiRoomProjectArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/projects"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiRoomProjectArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the skills of an AI room
     
     See also:
     REST API Reference for getRoomSkills Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-skills/
     - parameter id: (path) The room to act on, named by the identifier that `GET api/2.0/files/rooms` reports for it. Rooms kept in the  portal itself use whole numbers, while a room backed by a connected third-party account uses the string form  of the same listing. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSkillsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomSkills(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSkillsWrapper {
        return try await getRoomSkillsWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the skills of an AI room
     
     See also:
     REST API Reference for getRoomSkills Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-room-skills/
     
     - GET /api/2.0/files/rooms/{id}/skills
     - Returns the skills of a skill set, or of the skill sets linked to an AI agent.  Requires read access to the room or the agent. Other callers get 403.  The call is read-only.  For an agent, it lists the linked skill sets but no knowledge bases.  It sorts the rooms by title, then by ID.  It sorts the skills of a room by file name, then by `id`.  The call lists a room without skills with an empty `skills` list.  An agent without linked skill sets gives an empty `rooms` list.  An unknown ID or another kind of room, such as a knowledge base, returns 404.  It also returns 403 if AI features are turned off on the portal.  To get the skills of several skill sets, use `GET api/2.0/files/rooms/skills`.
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
     - returns: RequestBuilder<AiSkillsWrapper> 
     */
    open class func getRoomSkillsWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSkillsWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/skills"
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

        let localVariableRequestBuilder: RequestBuilder<AiSkillsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the skills of skill sets
     
     See also:
     REST API Reference for getRoomsSkills Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-skills/
     - parameter roomIds: (query) IDs of the skill sets, one `roomIds` query item per room; 1 to 20 items. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSkillsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRoomsSkills(roomIds: Set<Int>? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSkillsWrapper {
        return try await getRoomsSkillsWithRequestBuilder(roomIds: roomIds, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the skills of skill sets
     
     See also:
     REST API Reference for getRoomsSkills Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-rooms-skills/
     
     - GET /api/2.0/files/rooms/skills
     - Returns the skills of several skill sets.  Any signed-in user can call it.  The call is read-only.  It returns only the skill sets that the caller can read.  It leaves out unknown IDs and other kinds of rooms without an error.  Each room appears once, even if its ID repeats.  A room without skills has an empty `skills` list.  The call returns 400 if `roomIds` is empty or has more than 20 items.  It returns 403 if AI features are turned off on the portal.  To get the skills of one room or of an AI agent, use `GET api/2.0/files/rooms/{id}/skills`.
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
     - parameter roomIds: (query) IDs of the skill sets, one `roomIds` query item per room; 1 to 20 items. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSkillsWrapper> 
     */
    open class func getRoomsSkillsWithRequestBuilder(roomIds: Set<Int>? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSkillsWrapper> {
        let localVariablePath = "/api/2.0/files/rooms/skills"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "roomIds": (wrappedValue: roomIds?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSkillsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the AI thread artifacts
     
     See also:
     REST API Reference for getThreadArtifacts Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-thread-artifacts/
     - parameter id: (path) ID of the AI agent the thread was started in. Take it from `GET api/2.0/files/rooms` with `searchArea`  set to `AiHub`, which lists the AI agents together with the other AI rooms.      - parameter threadId: (path) ID of a thread the caller started with the agent. Take it from `GET api/2.0/ai/threads/list` with `entityId`  set to the agent ID.      - parameter count: (query) The maximum number of files to return. (optional)     - parameter startIndex: (query) The number of files to skip. (optional)     - parameter sortBy: (query) The name of the field the files are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Without a recognized value the saved default order of the account applies. (optional)     - parameter sortOrder: (query) The sort order. (optional)     - parameter filterValue: (query) The text to search for in the file titles. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getThreadArtifacts(id: Int, threadId: UUID, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileArrayWrapper {
        return try await getThreadArtifactsWithRequestBuilder(id: id, threadId: threadId, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the AI thread artifacts
     
     See also:
     REST API Reference for getThreadArtifacts Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-thread-artifacts/
     
     - GET /api/2.0/files/rooms/{id}/threads/{threadId}/artifacts
     - Returns the artifacts of a thread of an AI agent, one page at a time.  They are the files that the chat tools created in the thread.  Requires read access to the agent. Other callers get 403.  Only the author of the thread sees these files.  The call is read-only.  The total in the answer counts the files of all pages.  A thread with no artifacts yet gives an empty list.  Without a valid `sortBy`, the call uses the saved default order of the account.  The call returns 404 for an unknown AI agent or thread.  A thread of another user also returns 404, even to the agent owner or a DocSpace admin.  The call returns 400 if `count` or `startIndex` is out of range.  It also returns 403 if AI features are turned off on the portal.  To get the files the user sent with the messages of the thread, use `GET api/2.0/files/rooms/{id}/threads/{threadId}/attachments`.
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
     - parameter id: (path) ID of the AI agent the thread was started in. Take it from `GET api/2.0/files/rooms` with `searchArea`  set to `AiHub`, which lists the AI agents together with the other AI rooms. 
     - parameter threadId: (path) ID of a thread the caller started with the agent. Take it from `GET api/2.0/ai/threads/list` with `entityId`  set to the agent ID. 
     - parameter count: (query) The maximum number of files to return. (optional)
     - parameter startIndex: (query) The number of files to skip. (optional)
     - parameter sortBy: (query) The name of the field the files are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Without a recognized value the saved default order of the account applies. (optional)
     - parameter sortOrder: (query) The sort order. (optional)
     - parameter filterValue: (query) The text to search for in the file titles. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileArrayWrapper> 
     */
    open class func getThreadArtifactsWithRequestBuilder(id: Int, threadId: UUID, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/threads/{threadId}/artifacts"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let threadIdPreEscape = "\(APIHelper.mapValueToPathItem(threadId))"
        let threadIdPostEscape = threadIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{threadId}", with: threadIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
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

        let localVariableRequestBuilder: RequestBuilder<FileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the AI thread attachments
     
     See also:
     REST API Reference for getThreadAttachments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-thread-attachments/
     - parameter id: (path) ID of the AI agent the thread was started in. Take it from `GET api/2.0/files/rooms` with `searchArea`  set to `AiHub`, which lists the AI agents together with the other AI rooms.      - parameter threadId: (path) ID of a thread the caller started with the agent. Take it from `GET api/2.0/ai/threads/list` with `entityId`  set to the agent ID.      - parameter count: (query) The maximum number of files to return. (optional)     - parameter startIndex: (query) The number of files to skip. (optional)     - parameter sortBy: (query) The name of the field the files are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Without a recognized value the saved default order of the account applies. (optional)     - parameter sortOrder: (query) The sort order. (optional)     - parameter filterValue: (query) The text to search for in the file titles. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getThreadAttachments(id: Int, threadId: UUID, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileArrayWrapper {
        return try await getThreadAttachmentsWithRequestBuilder(id: id, threadId: threadId, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the AI thread attachments
     
     See also:
     REST API Reference for getThreadAttachments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-thread-attachments/
     
     - GET /api/2.0/files/rooms/{id}/threads/{threadId}/attachments
     - Returns the attachments of a thread of an AI agent, one page at a time.  They are the files that the user sent with the messages of the thread.  Requires read access to the agent. Other callers get 403.  Only the author of the thread sees these files.  The call is read-only.  The total in the answer counts the files of all pages.  A thread with no attachments yet gives an empty list.  Without a valid `sortBy`, the call uses the saved default order of the account.  The call returns 404 for an unknown AI agent or thread.  A thread of another user also returns 404, even to the agent owner or a DocSpace admin.  The call returns 400 if `count` or `startIndex` is out of range.  It also returns 403 if AI features are turned off on the portal.  To get the files the chat tools created in the thread, use `GET api/2.0/files/rooms/{id}/threads/{threadId}/artifacts`.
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
     - parameter id: (path) ID of the AI agent the thread was started in. Take it from `GET api/2.0/files/rooms` with `searchArea`  set to `AiHub`, which lists the AI agents together with the other AI rooms. 
     - parameter threadId: (path) ID of a thread the caller started with the agent. Take it from `GET api/2.0/ai/threads/list` with `entityId`  set to the agent ID. 
     - parameter count: (query) The maximum number of files to return. (optional)
     - parameter startIndex: (query) The number of files to skip. (optional)
     - parameter sortBy: (query) The name of the field the files are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Without a recognized value the saved default order of the account applies. (optional)
     - parameter sortOrder: (query) The sort order. (optional)
     - parameter filterValue: (query) The text to search for in the file titles. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileArrayWrapper> 
     */
    open class func getThreadAttachmentsWithRequestBuilder(id: Int, threadId: UUID, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/threads/{threadId}/attachments"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let threadIdPreEscape = "\(APIHelper.mapValueToPathItem(threadId))"
        let threadIdPostEscape = threadIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{threadId}", with: threadIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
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

        let localVariableRequestBuilder: RequestBuilder<FileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Link sources to an AI agent
     
     See also:
     REST API Reference for linkProjectSources Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/link-project-sources/
     - parameter id: (path) ID of the agent.      - parameter linkAiProjectSourcesRequest: (body) The rooms to link. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func linkProjectSources(id: Int, linkAiProjectSourcesRequest: LinkAiProjectSourcesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await linkProjectSourcesWithRequestBuilder(id: id, linkAiProjectSourcesRequest: linkAiProjectSourcesRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Link sources to an AI agent
     
     See also:
     REST API Reference for linkProjectSources Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/link-project-sources/
     
     - POST /api/2.0/files/rooms/{id}/sources
     - Links skill sets and knowledge bases to an AI agent as its sources.  Every agent member then gets read access to these rooms.  A member with a higher role in a room keeps that role.  Requires the right to manage the agent. Other callers get 403, including members with read access only.  Each listed room must be a skill set or knowledge base the caller can read.  Read access that comes only from a membership of another agent does not count.  If any room fails this check, the call returns 400 and links nothing.  The call changes data and skips rooms that are already linked.  So you can repeat it with the same body.  It returns 400 if `roomIds` is empty or too long.  It also returns 400 if the agent would hold more than 20 rooms of one kind.  If the ID is not an AI agent, the call returns 404.  AI features turned off on the portal also return 403.  To see the linked sources, use `GET api/2.0/files/rooms/{id}/sources`.  Raises the `agent.updated` webhook for the AI agent, only when the call links a new source.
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
     - parameter id: (path) ID of the agent. 
     - parameter linkAiProjectSourcesRequest: (body) The rooms to link. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func linkProjectSourcesWithRequestBuilder(id: Int, linkAiProjectSourcesRequest: LinkAiProjectSourcesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/sources"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: linkAiProjectSourcesRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the AI agent model
     
     See also:
     REST API Reference for setProjectModel Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-project-model/
     - parameter id: (path) ID of the agent.      - parameter updateAiProjectModelRequest: (body) The model to set. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiProjectModelWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setProjectModel(id: Int, updateAiProjectModelRequest: UpdateAiProjectModelRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiProjectModelWrapper {
        return try await setProjectModelWithRequestBuilder(id: id, updateAiProjectModelRequest: updateAiProjectModelRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the AI agent model
     
     See also:
     REST API Reference for setProjectModel Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-project-model/
     
     - PUT /api/2.0/files/rooms/{id}/model
     - Selects the AI model that answers in the chat of an AI agent.  The new choice replaces the previous one for every agent member.  Requires the right to manage the agent. Other callers get 403, including members with read access only.  The call changes data, and a repeated call with the same body changes nothing.  No call clears the selection and returns the agent to the portal-wide model.  The call returns 400 for an invalid body or an unknown `profileId`.  It also returns 400 if the profile serves only other tasks, such as image generation.  If the ID is not an AI agent, the call returns 404.  AI features turned off on the portal also return 403.  Raises the `agent.updated` webhook for the AI agent, only when the call selects another model.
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
     - parameter id: (path) ID of the agent. 
     - parameter updateAiProjectModelRequest: (body) The model to set. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiProjectModelWrapper> 
     */
    open class func setProjectModelWithRequestBuilder(id: Int, updateAiProjectModelRequest: UpdateAiProjectModelRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiProjectModelWrapper> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/model"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateAiProjectModelRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiProjectModelWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unlink sources from an AI agent
     
     See also:
     REST API Reference for unlinkProjectSources Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-project-sources/
     - parameter id: (path) ID of the agent.      - parameter unlinkAiProjectSourcesRequest: (body) The rooms to unlink. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unlinkProjectSources(id: Int, unlinkAiProjectSourcesRequest: UnlinkAiProjectSourcesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await unlinkProjectSourcesWithRequestBuilder(id: id, unlinkAiProjectSourcesRequest: unlinkAiProjectSourcesRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unlink sources from an AI agent
     
     See also:
     REST API Reference for unlinkProjectSources Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unlink-project-sources/
     
     - DELETE /api/2.0/files/rooms/{id}/sources
     - Unlinks skill sets and knowledge bases from an AI agent.  Agent members then lose the read access that the link gave them.  The rooms themselves do not change.  Requires the right to manage the agent. Other callers get 403, even a manager of the listed rooms.  The call does not check rights on the rooms.  The call changes data and ignores IDs that are not linked to the agent.  So you can repeat it with the same body.  The call returns 400 if `roomIds` is empty or too long.  If the ID is not an AI agent, the call returns 404.  It also returns 403 if AI features are turned off on the portal.  To see the linked sources, use `GET api/2.0/files/rooms/{id}/sources`.  Raises the `agent.updated` webhook for the AI agent, only when the call unlinks a linked source.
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
     - parameter id: (path) ID of the agent. 
     - parameter unlinkAiProjectSourcesRequest: (body) The rooms to unlink. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func unlinkProjectSourcesWithRequestBuilder(id: Int, unlinkAiProjectSourcesRequest: UnlinkAiProjectSourcesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/rooms/{id}/sources"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: unlinkAiProjectSourcesRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
