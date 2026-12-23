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

open class BackupApi {

    /**
     Cancel the running backup
     
     See also:
     REST API Reference for cancelBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/cancel-backup/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func cancelBackup(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await cancelBackupWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Cancel the running backup
     
     See also:
     REST API Reference for cancelBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/cancel-backup/
     
     - POST /api/2.0/backup/cancelbackup
     - Cancels the backup job of the portal and removes it from the queue. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call changes  data. It returns `true` if it removed a job and `false` if there was none. A repeated call returns  `false`. After this call, `GET api/2.0/backup/getbackupprogress` returns no job, not a job with the  `Canceled` status. The call cannot cancel a restore.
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
    open class func cancelBackupWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/backup/cancelbackup"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create the backup schedule
     
     See also:
     REST API Reference for createBackupSchedule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-backup-schedule/
     - parameter createBackupScheduleRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createBackupSchedule(createBackupScheduleRequestDto: CreateBackupScheduleRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await createBackupScheduleWithRequestBuilder(createBackupScheduleRequestDto: createBackupScheduleRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create the backup schedule
     
     See also:
     REST API Reference for createBackupSchedule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-backup-schedule/
     
     - POST /api/2.0/backup/createbackupschedule
     - Creates the backup schedule of the portal, or replaces the current one. A portal has at most one  schedule. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. With `dump`, a caller without the space access permission also gets 403. The call  changes data. You can repeat it with the same body. It returns `true`. If the free backups of the month  are spent and the paid service is off, the scheduler deletes the schedule. It then sends a notice that  the scheduled backup failed. The call returns 400 if `cronParams` is missing or a value is out of range.  A weekly or monthly schedule without `day` also returns 400. It also returns 400 if `storageParams` has  no key that the storage needs, or repeats a key. An item of `storageParams` without a key or a value also  returns 400. On a portal that is not a standalone installation, `Local` storage also returns 400. It also  returns 400 for an unknown `module` or a `Documents` folder ID that is not a number. If the target folder does not exist,  the call returns 404.  It returns 403 if you cannot create files in the folder. The root folders of rooms, the archive, and  room templates also return 403. If the plan has no free backups and the paid backup service is off, the  call returns 402. It also returns 402 if the portal subscription has expired or is not paid.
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
     - parameter createBackupScheduleRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func createBackupScheduleWithRequestBuilder(createBackupScheduleRequestDto: CreateBackupScheduleRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/backup/createbackupschedule"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createBackupScheduleRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete the backup
     
     See also:
     REST API Reference for deleteBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup/
     - parameter id: (path) The ID of the backup to delete, taken from the route. It is the `id` of a record listed by  `GET api/2.0/backup/getbackuphistory`, which is also the `taskId` the backup was started with. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteBackup(id: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await deleteBackupWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete the backup
     
     See also:
     REST API Reference for deleteBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup/
     
     - DELETE /api/2.0/backup/deletebackup/{id}
     - Deletes a backup. The call first deletes its history record, then its archive in the storage. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. For a server-wide backup, a caller without the space access permission also gets 403. The call  changes data and cannot be undone. It returns `true` even if it deletes nothing, for example for a  backup of another portal or a repeated call. If the call cannot reach the storage, the archive stays  there without a record. To check what is left, use `GET api/2.0/backup/getbackuphistory`. If no backup  ever had this ID, the call returns 404. If the portal subscription has expired or is not paid, the call  returns 402.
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
     - parameter id: (path) The ID of the backup to delete, taken from the route. It is the `id` of a record listed by  `GET api/2.0/backup/getbackuphistory`, which is also the `taskId` the backup was started with. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func deleteBackupWithRequestBuilder(id: UUID, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/backup/deletebackup/{id}"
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

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete the backup history
     
     See also:
     REST API Reference for deleteBackupHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup-history/
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteBackupHistory(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await deleteBackupHistoryWithRequestBuilder(dump: dump, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete the backup history
     
     See also:
     REST API Reference for deleteBackupHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup-history/
     
     - DELETE /api/2.0/backup/deletebackuphistory
     - Deletes all backups of the portal, both the history records and the archives. The call keeps the backup  schedule. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. With `dump`, a caller without the space access permission also gets 403. The call  changes data and cannot be undone. If an archive fails to delete, the call goes on, and the archive  stays in the storage without a record. It always returns `true`, so you can repeat it. To check what is  left, use `GET api/2.0/backup/getbackuphistory`. If the portal subscription has expired or is not paid,  the call returns 402.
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
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func deleteBackupHistoryWithRequestBuilder(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/backup/deletebackuphistory"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "dump": (wrappedValue: dump?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete the backup schedule
     
     See also:
     REST API Reference for deleteBackupSchedule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup-schedule/
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteBackupSchedule(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await deleteBackupScheduleWithRequestBuilder(dump: dump, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete the backup schedule
     
     See also:
     REST API Reference for deleteBackupSchedule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-backup-schedule/
     
     - DELETE /api/2.0/backup/deletebackupschedule
     - Deletes the backup schedule of the portal, so scheduled backups stop. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. With `dump`, a  caller without the space access permission also gets 403. The call changes data. It always returns  `true`, even if there was no schedule, so you can repeat it. The call keeps the backups that the  schedule created. To delete them, use `DELETE api/2.0/backup/deletebackup/{id}`. If the portal  subscription has expired or is not paid, the call returns 402.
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
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func deleteBackupScheduleWithRequestBuilder(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/backup/deletebackupschedule"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "dump": (wrappedValue: dump?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the backup history
     
     See also:
     REST API Reference for getBackupHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-history/
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BackupHistoryRecordArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getBackupHistory(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupHistoryRecordArrayWrapper {
        return try await getBackupHistoryWithRequestBuilder(dump: dump, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the backup history
     
     See also:
     REST API Reference for getBackupHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-history/
     
     - GET /api/2.0/backup/getbackuphistory
     - Returns the backups of the portal whose archive is still in its storage. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. With `dump`, a caller  without the space access permission also gets 403. The call changes data. It deletes the record of each backup  whose archive is gone, in the Trash, or unreadable. It skips a backup only when its storage cannot be opened,  and keeps its record. You can repeat the call. The list has no set order, so sort it by `createdOn`. If the  portal subscription has expired or is not paid, the call returns 402.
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
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BackupHistoryRecordArrayWrapper> 
     */
    open class func getBackupHistoryWithRequestBuilder(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BackupHistoryRecordArrayWrapper> {
        let localVariablePath = "/api/2.0/backup/getbackuphistory"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "dump": (wrappedValue: dump?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BackupHistoryRecordArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the backup progress
     
     See also:
     REST API Reference for getBackupProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-progress/
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BackupProgressWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getBackupProgress(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper {
        return try await getBackupProgressWithRequestBuilder(dump: dump, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the backup progress
     
     See also:
     REST API Reference for getBackupProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-progress/
     
     - GET /api/2.0/backup/getbackupprogress
     - Returns the state of the backup job of the portal. A portal has at most one backup job. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  With `dump`, a caller without the space access permission also gets 403. The call is read-only. This is  the call to poll after `POST api/2.0/backup/startbackup`. Repeat it until `isCompleted` is true. If  there is no job, the call returns 200 without the `response` field.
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
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BackupProgressWrapper> 
     */
    open class func getBackupProgressWithRequestBuilder(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BackupProgressWrapper> {
        let localVariablePath = "/api/2.0/backup/getbackupprogress"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "dump": (wrappedValue: dump?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BackupProgressWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the backup schedule
     
     See also:
     REST API Reference for getBackupSchedule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-schedule/
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ScheduleWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getBackupSchedule(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ScheduleWrapper {
        return try await getBackupScheduleWithRequestBuilder(dump: dump, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the backup schedule
     
     See also:
     REST API Reference for getBackupSchedule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-schedule/
     
     - GET /api/2.0/backup/getbackupschedule
     - Returns the backup schedule of the portal. A portal has at most one schedule. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  With `dump`, a caller without the space access permission also gets 403. The call is read-only. If no  schedule is set, the call returns 200 without the `response` field. If the portal subscription has  expired or is not paid, the call returns 402. To set the schedule, use  `POST api/2.0/backup/createbackupschedule`.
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
     - parameter dump: (query) Applies the operation to the whole server rather than to the current portal, which requires the space  access permission and works on a standalone installation only. Server-wide backups and schedules are  kept apart from the ones of a portal, so the two values address different data. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ScheduleWrapper> 
     */
    open class func getBackupScheduleWithRequestBuilder(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ScheduleWrapper> {
        let localVariablePath = "/api/2.0/backup/getbackupschedule"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "dump": (wrappedValue: dump?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ScheduleWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the number of backups
     
     See also:
     REST API Reference for getBackupsCount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-count/
     - parameter from: (query) The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. (optional)     - parameter to: (query) The end of the period, in UTC and inclusive. It defaults to the moment of the call. (optional)     - parameter paid: (query) Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Int32Wrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getBackupsCount(from: Date? = nil, to: Date? = nil, paid: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> Int32Wrapper {
        return try await getBackupsCountWithRequestBuilder(from: from, to: to, paid: paid, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the number of backups
     
     See also:
     REST API Reference for getBackupsCount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-count/
     
     - GET /api/2.0/backup/getbackupscount
     - Returns how many free backups the portal created in a period, or paid ones if `paid` is true. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only. With no parameters, it returns the count that the free monthly allowance  is checked against. The count includes deleted backups. To list the stored backups, use  `GET api/2.0/backup/getbackuphistory`. The call returns 400 if `from` is later than `to` or a value  cannot be parsed.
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
     - parameter from: (query) The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. (optional)
     - parameter to: (query) The end of the period, in UTC and inclusive. It defaults to the moment of the call. (optional)
     - parameter paid: (query) Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Int32Wrapper> 
     */
    open class func getBackupsCountWithRequestBuilder(from: Date? = nil, to: Date? = nil, paid: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Int32Wrapper> {
        let localVariablePath = "/api/2.0/backup/getbackupscount"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "from": (wrappedValue: from?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "to": (wrappedValue: to?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "paid": (wrappedValue: paid?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Int32Wrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get free and paid backup counts
     
     See also:
     REST API Reference for getBackupsCounts Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-counts/
     - parameter from: (query) The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. (optional)     - parameter to: (query) The end of the period, in UTC and inclusive. It defaults to the moment of the call. (optional)     - parameter paid: (query) Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BackupsCountResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getBackupsCounts(from: Date? = nil, to: Date? = nil, paid: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupsCountResultWrapper {
        return try await getBackupsCountsWithRequestBuilder(from: from, to: to, paid: paid, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get free and paid backup counts
     
     See also:
     REST API Reference for getBackupsCounts Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-counts/
     
     - GET /api/2.0/backup/getbackupscountbypaid
     - Returns the number of free and of paid backups that the portal created in a period. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  The call is read-only. It ignores `paid` and always returns both numbers. The counts include deleted  backups. The call returns 400 if `from` is later than `to` or a value cannot be parsed.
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
     - parameter from: (query) The start of the period, in UTC and inclusive. It defaults to the first day of the current calendar  month at 00:00 UTC, and it has to be no later than `to`. (optional)
     - parameter to: (query) The end of the period, in UTC and inclusive. It defaults to the moment of the call. (optional)
     - parameter paid: (query) Counts the backups charged to the portal wallet when true, and the ones covered by the free monthly  allowance when false, which is the default. It is read only by  `GET api/2.0/backup/getbackupscount` and is ignored by  `GET api/2.0/backup/getbackupscountbypaid`, which always reports both. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BackupsCountResultWrapper> 
     */
    open class func getBackupsCountsWithRequestBuilder(from: Date? = nil, to: Date? = nil, paid: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BackupsCountResultWrapper> {
        let localVariablePath = "/api/2.0/backup/getbackupscountbypaid"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "from": (wrappedValue: from?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "to": (wrappedValue: to?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "paid": (wrappedValue: paid?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BackupsCountResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check whether backups are enabled
     
     See also:
     REST API Reference for getBackupsServiceState Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-service-state/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BackupServiceStateWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getBackupsServiceState(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupServiceStateWrapper {
        return try await getBackupsServiceStateWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check whether backups are enabled
     
     See also:
     REST API Reference for getBackupsServiceState Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backups-service-state/
     
     - GET /api/2.0/backup/getservicestate
     - Returns whether the paid backup service is on for the portal. While it is on, the portal wallet pays for  backups beyond the free monthly allowance. This is a wallet setting, not whether the backup service  works. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call is read-only. When `POST api/2.0/backup/startbackup` charges a backup to  the wallet, the portal turns the service on. While the service is off,  `POST api/2.0/backup/createbackupschedule` returns 402 on a plan without free backups. The scheduler  then also deletes the schedule after the free backups of the month are spent.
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
     - returns: RequestBuilder<BackupServiceStateWrapper> 
     */
    open class func getBackupsServiceStateWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BackupServiceStateWrapper> {
        let localVariablePath = "/api/2.0/backup/getservicestate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BackupServiceStateWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the restoring progress
     
     See also:
     REST API Reference for getRestoreProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-restore-progress/
     - parameter dump: (query) Which restoring job to look for, read as three states rather than as a flag: leave it out for  whichever job concerns this portal, including a server-wide one, send false for the job of this  portal alone, and send true for the server-wide job. On a portal that is not a standalone  installation the value is forced to false. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BackupProgressWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRestoreProgress(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper {
        return try await getRestoreProgressWithRequestBuilder(dump: dump, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the restoring progress
     
     See also:
     REST API Reference for getRestoreProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-restore-progress/
     
     - GET /api/2.0/backup/getrestoreprogress
     - Returns the state of the restore job of the portal. Anyone can call it without signing in. It also works  while the portal is being restored and other calls are refused. The call is read-only. This is the call  to poll after `POST api/2.0/backup/startrestore`. Repeat it until `isCompleted` is true. Without `dump`,  the call returns any restore job of the portal, including a server-wide one. If there is no job, the  call returns 200 without the `response` field.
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
     - parameter dump: (query) Which restoring job to look for, read as three states rather than as a flag: leave it out for  whichever job concerns this portal, including a server-wide one, send false for the job of this  portal alone, and send true for the server-wide job. On a portal that is not a standalone  installation the value is forced to false. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BackupProgressWrapper> 
     */
    open class func getRestoreProgressWithRequestBuilder(dump: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BackupProgressWrapper> {
        let localVariablePath = "/api/2.0/backup/getrestoreprogress"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "dump": (wrappedValue: dump?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BackupProgressWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the backup
     
     See also:
     REST API Reference for startBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-backup/
     - parameter startBackupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BackupProgressWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startBackup(startBackupRequestDto: StartBackupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper {
        return try await startBackupWithRequestBuilder(startBackupRequestDto: startBackupRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the backup
     
     See also:
     REST API Reference for startBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-backup/
     
     - POST /api/2.0/backup/startbackup
     - Starts a backup of the portal and returns the queued job. Requires the EditPortalSettings permission, which the  portal owner and DocSpace admins have. Other callers get 403. With `dump`, a caller without the space access  permission also gets 403. The call queues work. To follow the job, poll `GET api/2.0/backup/getbackupprogress`  until `isCompleted` is true. Do not repeat it while a backup runs. A repeat returns the running job. But after  the free backups of the month, it opens another payment session in the wallet. Once the job ends, a repeated  call makes another backup. After the portal spends its free backups of the month, the call charges each backup  to the portal wallet. It then also turns on the paid backup service. If the wallet cannot pay for the backup,  the call returns 402. It also returns 402 if a spending limit of the caller refuses the charge. It also  returns 402 for a `Documents` backup if the portal is over its storage quota. The  call returns 400 if `folderId` is missing or does not match `storageType`. It also returns 400 if an item of  `storageParams` has no key or value, or repeats a key. If `Local` storage has no `filePath`, the call also  returns 400. On a portal that is not a standalone installation, `Local` storage also returns 400. If the target  folder does not exist, the call returns 404. It returns 403 if you cannot create files in the folder. The root  folders of rooms, the archive, and room templates also return 403.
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
     - parameter startBackupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BackupProgressWrapper> 
     */
    open class func startBackupWithRequestBuilder(startBackupRequestDto: StartBackupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BackupProgressWrapper> {
        let localVariablePath = "/api/2.0/backup/startbackup"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: startBackupRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BackupProgressWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the restoring process
     
     See also:
     REST API Reference for startBackupRestore Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-backup-restore/
     - parameter startBackupRestoreRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BackupProgressWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startBackupRestore(startBackupRestoreRequestDto: StartBackupRestoreRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BackupProgressWrapper {
        return try await startBackupRestoreWithRequestBuilder(startBackupRestoreRequestDto: startBackupRestoreRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the restoring process
     
     See also:
     REST API Reference for startBackupRestore Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-backup-restore/
     
     - POST /api/2.0/backup/startrestore
     - Starts restoring the portal from a backup and returns the queued job. The restore replaces the current  data of the portal. The source is a backup from the history, or a file in `storageParams` if `backupId`  is not a GUID. An all-zero `backupId` selects no backup, so the job fails. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  With `dump`, a caller without the space access permission also gets 403. The call queues work and  cannot be undone. While the restore runs, most API calls return 403. To follow the job, poll  `GET api/2.0/backup/getrestoreprogress` until `isCompleted` is true. You cannot cancel a restore  through the API. A repeated call during the restore returns 403 or the running job. After the restore ends, a  repeated call restores the portal again. If the plan does not allow restoring, the call returns 402. The call  returns 400 if `backupId` is missing, or it is not a GUID and `storageParams` has no `filePath`. It also returns  400 if an item of `storageParams` has no key or value, or repeats a key. The call returns 404 if the backup, the  file, or its folder does not exist. For `Local` storage, a missing uploaded archive also returns 404. It returns  403 if you cannot create files in the folder of the backup file.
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
     - parameter startBackupRestoreRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BackupProgressWrapper> 
     */
    open class func startBackupRestoreWithRequestBuilder(startBackupRestoreRequestDto: StartBackupRestoreRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BackupProgressWrapper> {
        let localVariablePath = "/api/2.0/backup/startrestore"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: startBackupRestoreRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BackupProgressWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
