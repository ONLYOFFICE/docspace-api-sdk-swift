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

open class PeopleUserDataApi {

    /**
     Get the personal folder deletion progress
     
     See also:
     REST API Reference for getDeletePersonalFolderProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-delete-personal-folder-progress/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TaskProgressResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getDeletePersonalFolderProgress(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper {
        return try await getDeletePersonalFolderProgressWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the personal folder deletion progress
     
     See also:
     REST API Reference for getDeletePersonalFolderProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-delete-personal-folder-progress/
     
     - GET /api/2.0/people/delete/personal/progress
     - Returns the progress of the job that deletes the personal folder of the caller.  To start the job, use `POST api/2.0/people/delete/personal/start`. Any signed-in user can call it.  The call is read-only. This is the call to poll. Repeat it until `isCompleted` is true.  If no job exists for the caller, the response has no progress object.  If the job fails, `error` holds the reason. You cannot cancel the job.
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
     - returns: RequestBuilder<TaskProgressResponseWrapper> 
     */
    open class func getDeletePersonalFolderProgressWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TaskProgressResponseWrapper> {
        let localVariablePath = "/api/2.0/people/delete/personal/progress"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TaskProgressResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the reassignment progress
     
     See also:
     REST API Reference for getReassignProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-reassign-progress/
     - parameter userId: (path) The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TaskProgressResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getReassignProgress(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper {
        return try await getReassignProgressWithRequestBuilder(userId: userId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the reassignment progress
     
     See also:
     REST API Reference for getReassignProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-reassign-progress/
     
     - GET /api/2.0/people/reassign/progress/{userId}
     - Returns the progress of the job that moves the data of a user to another user.  To start the job, use `POST api/2.0/people/reassign/start`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can read the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after a job with `deleteProfile` deleted the profile.  The call is read-only. This is the call to poll.  Repeat it until `isCompleted` is true. If no job exists for the user, the response has no progress object.  If the job fails, `error` holds the reason.  A private room that nobody with an encryption key could take stays with the source and is in `keptPrivateRoomIds`.  A DocSpace admin who is a member of such a room can give it a new owner with `POST api/2.0/files/owner`.  To cancel a running job, use `PUT api/2.0/people/reassign/terminate`.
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
     - parameter userId: (path) The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TaskProgressResponseWrapper> 
     */
    open class func getReassignProgressWithRequestBuilder(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TaskProgressResponseWrapper> {
        var localVariablePath = "/api/2.0/people/reassign/progress/{userId}"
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

        let localVariableRequestBuilder: RequestBuilder<TaskProgressResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the deletion progress
     
     See also:
     REST API Reference for getRemoveProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-remove-progress/
     - parameter userId: (path) The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TaskProgressResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRemoveProgress(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper {
        return try await getRemoveProgressWithRequestBuilder(userId: userId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the deletion progress
     
     See also:
     REST API Reference for getRemoveProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-remove-progress/
     
     - GET /api/2.0/people/remove/progress/{userId}
     - Returns the progress of the job that deletes the data of a user.  To start the job, use `POST api/2.0/people/remove/start`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can read the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after the job deleted the profile.  The call is read-only. This is the call to poll. Repeat it until `isCompleted` is true.  If no job exists for the user, the response has no progress object. If the job fails, `error` holds the reason.  A private room that nobody with an encryption key could take stays with the user and is in `keptPrivateRoomIds`.  A DocSpace admin who is a member of such a room can give it a new owner with `POST api/2.0/files/owner`.  To cancel a running job, use `PUT api/2.0/people/remove/terminate`.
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
     - parameter userId: (path) The ID of the user the operation applies to, taken from the route. For a progress operation it has to be the  same ID that was passed when the job was started. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TaskProgressResponseWrapper> 
     */
    open class func getRemoveProgressWithRequestBuilder(userId: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TaskProgressResponseWrapper> {
        var localVariablePath = "/api/2.0/people/remove/progress/{userId}"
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

        let localVariableRequestBuilder: RequestBuilder<TaskProgressResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check data for reassignment need
     
     See also:
     REST API Reference for necessaryReassign Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/necessary-reassign/
     - parameter userId: (query) The ID of the user whose rooms and shared files are checked. (optional)     - parameter type: (query) The type the user is about to be changed to, which decides what counts as data that has to be reassigned:  `RoomAdmin`, `DocSpaceAdmin` and `User` are checked for owned rooms only, while `Guest` is also checked for  files that are still shared. The default is `All`, which checks owned rooms only. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func necessaryReassign(userId: UUID? = nil, type: EmployeeType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await necessaryReassignWithRequestBuilder(userId: userId, type: type, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check data for reassignment need
     
     See also:
     REST API Reference for necessaryReassign Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/necessary-reassign/
     
     - GET /api/2.0/people/reassign/necessary
     - Returns whether a user's data must move to another user before you delete the user or change its type.  Call it before `DELETE api/2.0/people/{userId}` or a type change.  If it returns true, first move the data through `POST api/2.0/people/reassign/start`.  Requires the right to add and remove users of the type in `type`. Other callers get 403.  Only the portal owner can check a DocSpace admin. Other callers get 403 for one. The call is read-only.  It returns true if the user owns a room. If `type` is `Guest`, it also returns true for shared files.  False means that you can delete the user or change the type without moving data.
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
     - parameter userId: (query) The ID of the user whose rooms and shared files are checked. (optional)
     - parameter type: (query) The type the user is about to be changed to, which decides what counts as data that has to be reassigned:  `RoomAdmin`, `DocSpaceAdmin` and `User` are checked for owned rooms only, while `Guest` is also checked for  files that are still shared. The default is `All`, which checks owned rooms only. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func necessaryReassignWithRequestBuilder(userId: UUID? = nil, type: EmployeeType? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/people/reassign/necessary"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userId": (wrappedValue: userId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "type": (wrappedValue: type?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Send the deletion instructions
     
     See also:
     REST API Reference for sendInstructionsToDelete Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-instructions-to-delete/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func sendInstructionsToDelete(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await sendInstructionsToDeleteWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send the deletion instructions
     
     See also:
     REST API Reference for sendInstructionsToDelete Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/send-instructions-to-delete/
     
     - PUT /api/2.0/people/self/delete
     - Emails the caller a link that confirms the deletion of their own profile. Any signed-in user can call it. The  portal owner and LDAP accounts get 403. The call changes no data and sends an email. Within 10 minutes after the  email, a repeated call sends no new email but returns the same text. A later call emails a new link. Every link  sent stays valid for 7 days. To delete the profile, the app calls `DELETE api/2.0/people/@self` with the  confirmation token from the link. To delete another account, use `DELETE api/2.0/people/{userId}`. The call  returns a text that you can show to the user, with the email address of the link. The address is wrapped in HTML  bold tags. Remove them before you show the text outside a web page.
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
    open class func sendInstructionsToDeleteWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/people/self/delete"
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
     Delete the personal folder
     
     See also:
     REST API Reference for startDeletePersonalFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-delete-personal-folder/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TaskProgressResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startDeletePersonalFolder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper {
        return try await startDeletePersonalFolderWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete the personal folder
     
     See also:
     REST API Reference for startDeletePersonalFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-delete-personal-folder/
     
     - POST /api/2.0/people/delete/personal/start
     - Starts a job that deletes the personal folder of the caller.  Only a guest can call it. Other callers get 403. If the guest has no personal folder, the call also returns 403.  Files and folders that the caller shared from the folder move to a new folder of another member.  That member last changed the personal folder. If that member is a guest, the portal owner gets the new folder.  The call queues work, and the deletion cannot be undone. You cannot cancel the job.  Repeat `GET api/2.0/people/delete/personal/progress` until `isCompleted` is true.  While the job runs, a repeated call returns that job. After the job succeeds, a repeated call returns 403. If  the job fails and the folder remains, a repeated call starts a new job.  Raises the `folder.created` webhook when the job moves shared files of the caller to a new folder of another member.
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
     - returns: RequestBuilder<TaskProgressResponseWrapper> 
     */
    open class func startDeletePersonalFolderWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TaskProgressResponseWrapper> {
        let localVariablePath = "/api/2.0/people/delete/personal/start"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TaskProgressResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the data reassignment
     
     See also:
     REST API Reference for startReassign Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-reassign/
     - parameter startReassignRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TaskProgressResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startReassign(startReassignRequestDto: StartReassignRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper {
        return try await startReassignWithRequestBuilder(startReassignRequestDto: startReassignRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the data reassignment
     
     See also:
     REST API Reference for startReassign Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-reassign/
     
     - POST /api/2.0/people/reassign/start
     - Starts a job that moves the data of a disabled user to another user.  The job moves the rooms, third-party storage accounts, and files of the source.  A private room moves only to a recipient or, failing that, the portal owner who holds an encryption key.  Otherwise it stays with the source, and `keptPrivateRoomIds` of the progress names it.  Files and folders that the source shared from the personal section move to a new folder of the recipient.  First, disable the source account through `PUT api/2.0/people/status/{status}`.  To check whether any data needs to move, use `GET api/2.0/people/reassign/necessary`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can move the data of a DocSpace admin or People administrator.  Other callers get 400 for such a source. The call queues work.  Repeat `GET api/2.0/people/reassign/progress/{userId}` with the source ID until `isCompleted` is true.  While a job for the source runs, a repeated call returns that job and starts nothing new. After the job ends, a  repeated call starts a new job. The portal then emails the caller again. If the job deleted the source profile,  a repeated call returns 400. If `deleteProfile` is true, the job also deletes the other personal files of the  source, then the profile. It also deletes the chat threads the source created in AI projects, with their files.  This cannot be undone. Otherwise, the source keeps the personal files that it did not share. It also keeps its  chat threads in AI projects of other owners. The job deletes its threads in the AI projects that move to the  recipient. Files inside an AI project keep their creator. The portal emails the caller when the job succeeds or  fails. The call returns 400 if the recipient is  unknown or is not an active room admin or DocSpace admin. It also returns 400 if the source is unknown, a system  account, the portal owner, the caller, or not disabled.  Raises the `user.deleted` webhook when `deleteProfile` is true and the job succeeds. Raises the `folder.created` webhook when the job creates a folder for shared files, but not `room.updated` for moved rooms.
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
     - parameter startReassignRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TaskProgressResponseWrapper> 
     */
    open class func startReassignWithRequestBuilder(startReassignRequestDto: StartReassignRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TaskProgressResponseWrapper> {
        let localVariablePath = "/api/2.0/people/reassign/start"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: startReassignRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TaskProgressResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the data deletion
     
     See also:
     REST API Reference for startRemove Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-remove/
     - parameter terminateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TaskProgressResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startRemove(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper {
        return try await startRemoveWithRequestBuilder(terminateRequestDto: terminateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the data deletion
     
     See also:
     REST API Reference for startRemove Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-remove/
     
     - POST /api/2.0/people/remove/start
     - Starts a job that deletes the data and the profile of a disabled user.  The job deletes the personal files of the account. It also deletes the account's chat threads in AI projects,  with their files. It moves the rooms and third-party storage accounts to the  caller. A private room moves only to the caller or, failing that, the portal owner who holds an encryption key.  Otherwise it stays with the account, and `keptPrivateRoomIds` of the progress names it.  Files and folders that the account shared from the personal section move to a new folder of the caller.  First, disable the account through `PUT api/2.0/people/status/{status}`.  Requires a DocSpace admin or a People administrator. Other callers get 403.  A People administrator who is not a DocSpace admin cannot delete the data of a room admin.  Only the portal owner can delete the data of a DocSpace admin or People administrator.  Other callers get 403 for it.  The call queues work, and the deletion cannot be undone.  Repeat `GET api/2.0/people/remove/progress/{userId}` with the same user ID until `isCompleted` is true.  While a job for the account runs, a repeated call returns that job and starts nothing new. After the job  succeeds, a repeated call returns 400. After a failed job, a repeated call starts a new one. The portal emails  the caller when the job succeeds or fails. To cancel a running job, use `PUT api/2.0/people/remove/terminate`.  To move the data to a user you choose, use `POST api/2.0/people/reassign/start` instead. The call returns 400 if  the user is unknown, the portal owner, the caller, or not disabled.  Raises the `folder.created` webhook when the job moves shared files to a new folder of the caller, but no `user.deleted`.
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
     - parameter terminateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TaskProgressResponseWrapper> 
     */
    open class func startRemoveWithRequestBuilder(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TaskProgressResponseWrapper> {
        let localVariablePath = "/api/2.0/people/remove/start"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: terminateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TaskProgressResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the data reassignment
     
     See also:
     REST API Reference for terminateReassign Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-reassign/
     - parameter terminateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TaskProgressResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateReassign(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TaskProgressResponseWrapper {
        return try await terminateReassignWithRequestBuilder(terminateRequestDto: terminateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the data reassignment
     
     See also:
     REST API Reference for terminateReassign Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-reassign/
     
     - PUT /api/2.0/people/reassign/terminate
     - Cancels the job that moves the data of a user to another user.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can cancel the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after a job with `deleteProfile` deleted the profile.  The call changes data. It removes the job from the queue.  It does not undo the moves that the job already made. You cannot resume the job.  To start again, use `POST api/2.0/people/reassign/start`.  The returned progress has `status` `Canceled` and `isCompleted` true, even for a job that already finished.  If no job exists for the user, the response has no progress object. So you can repeat the call.  The call returns 400 if the body has no `userId`.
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
     - parameter terminateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TaskProgressResponseWrapper> 
     */
    open class func terminateReassignWithRequestBuilder(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TaskProgressResponseWrapper> {
        let localVariablePath = "/api/2.0/people/reassign/terminate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: terminateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TaskProgressResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the data deletion
     
     See also:
     REST API Reference for terminateRemove Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-remove/
     - parameter terminateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateRemove(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateRemoveWithRequestBuilder(terminateRequestDto: terminateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the data deletion
     
     See also:
     REST API Reference for terminateRemove Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-remove/
     
     - PUT /api/2.0/people/remove/terminate
     - Cancels the job that deletes the data of a user.  Requires a DocSpace admin or a People administrator. Other callers get 403.  Only the portal owner can cancel the job of a DocSpace admin or People administrator.  Other callers get 403 for it, also after the job deleted the profile.  The call changes data. It removes the job from the queue and returns no body.  It does not restore the data that the job already deleted. You cannot resume the job.  To start again, use `POST api/2.0/people/remove/start`.  If no job exists for the user, nothing changes. So you can repeat the call.  To check whether the job still runs, use `GET api/2.0/people/remove/progress/{userId}`.  The call returns 400 if the body has no `userId`.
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
     - parameter terminateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func terminateRemoveWithRequestBuilder(terminateRequestDto: TerminateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/people/remove/terminate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: terminateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
