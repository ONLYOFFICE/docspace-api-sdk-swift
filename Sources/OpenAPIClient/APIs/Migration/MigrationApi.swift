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

open class MigrationApi {

    /**
     Cancel migration
     
     See also:
     REST API Reference for cancelMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/cancel-migration/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func cancelMigration(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await cancelMigrationWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Cancel migration
     
     See also:
     REST API Reference for cancelMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/cancel-migration/
     
     - POST /api/2.0/migration/cancel
     - Stops the parse job of the portal and deletes the uploaded backup. Use it after a wrong archive or a wrong  migrator name. Requires a DocSpace admin. Other callers get 403. The call only queues the request and returns  an empty body. Soon after, `GET api/2.0/migration/status` no longer shows the parse. You cannot restore the  deleted backup. Before a new parse, upload it to `migrationFileUpload.ashx` again. You can repeat the call. With  no parse job, it still returns 200 and deletes the upload folder. The call does not stop an import. It still  deletes the backup that the import reads. To delete a finished import, use `POST api/2.0/migration/clear`.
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
    open class func cancelMigrationWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/migration/cancel"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Clear migration
     
     See also:
     REST API Reference for clearMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/clear-migration/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func clearMigration(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await clearMigrationWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Clear migration
     
     See also:
     REST API Reference for clearMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/clear-migration/
     
     - POST /api/2.0/migration/clear
     - Deletes the finished import job of the portal and the backup uploaded for it. Call it after  `GET api/2.0/migration/status` reports `isCompleted` for a job whose `parseResult.operation` is `migration`.  Requires a DocSpace admin. Other callers get 403. The users, groups, and files already imported stay on the  portal. The call only queues the request and returns an empty body. You can repeat it. With nothing to clear,  it still returns 200. After it runs, `GET api/2.0/migration/status` returns an empty result. Also,  `GET api/2.0/migration/logs` returns 404, so download the log first. The call does not stop a running parse or  import. It still deletes the backup they read. To stop a parse, use `POST api/2.0/migration/cancel`. You do  not need this call after `POST api/2.0/migration/finish`, which does the same clean-up.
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
    open class func clearMigrationWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/migration/clear"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Finish migration
     
     See also:
     REST API Reference for finishMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/finish-migration/
     - parameter finishDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func finishMigration(finishDto: FinishDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await finishMigrationWithRequestBuilder(finishDto: finishDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Finish migration
     
     See also:
     REST API Reference for finishMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/finish-migration/
     
     - POST /api/2.0/migration/finish
     - Closes a finished import and can email the imported users their activation links. Call it after  `GET api/2.0/migration/status` reports `isCompleted` for the import. Requires a DocSpace admin. Other callers  get 403. If `isSendWelcomeEmail` is true, the call emails each imported user who is not active yet. With  `false`, it sends nothing, and you can invite these users later. Then it queues the same clean-up as  `POST api/2.0/migration/clear`. The clean-up deletes the job and the uploaded backup, and the imported data  stays. The call returns an empty body. After it, `GET api/2.0/migration/status` returns an empty result. Also,  `GET api/2.0/migration/logs` returns 404, so download the log first. You can repeat the call with `false`.  With `true`, do not repeat it. A repeat before the clean-up ends can send the emails again, and after it the  call returns 404. With `true`, the call also returns 404 if there is no job or the job ended before it imported  users. With `true`, it returns 409 while the job still runs and has not imported users yet. It returns 400 if  the body has no `isSendWelcomeEmail`.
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
     - parameter finishDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func finishMigrationWithRequestBuilder(finishDto: FinishDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/migration/finish"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: finishDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get migration logs
     
     See also:
     REST API Reference for getMigrationLogs Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-migration-logs/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getMigrationLogs(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await getMigrationLogsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get migration logs
     
     See also:
     REST API Reference for getMigrationLogs Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-migration-logs/
     
     - GET /api/2.0/migration/logs
     - Returns the log of the parse or import job of the portal as a file. The log has a timestamped line for each  step, including why the job skipped a user or file. Requires a DocSpace admin. Other callers get 403. The  call is read-only. The body is not JSON. It is `text/plain; charset=UTF-8`, sent as the attachment  `migration.log`. Each job has its own log, and the call returns the log of the job that  `GET api/2.0/migration/status` shows. The portal saves the log only when the job ends. So wait until  `isCompleted` is true, since the call fails while the job runs. If the portal has no job, the call  returns 404. This happens after `POST api/2.0/migration/clear` or `POST api/2.0/migration/finish`.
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
    open class func getMigrationLogsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/migration/logs"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get migration status
     
     See also:
     REST API Reference for getMigrationStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-migration-status/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: MigrationStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getMigrationStatus(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MigrationStatusWrapper {
        return try await getMigrationStatusWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get migration status
     
     See also:
     REST API Reference for getMigrationStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-migration-status/
     
     - GET /api/2.0/migration/status
     - Returns the progress and the result of the parse or import job of the portal. The other operations of this  group only queue work, so their outcome appears here. Requires a DocSpace admin. Other callers get 403. The  call is read-only. This is the call to poll. Repeat it until `isCompleted` is true. A failed job also sets  `isCompleted` to true, so then check `error`. If the portal has no job, the call returns 200 with an empty  result. This happens before the first parse and after `POST api/2.0/migration/finish`. To read each step of  the job, use `GET api/2.0/migration/logs`.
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
     - returns: RequestBuilder<MigrationStatusWrapper> 
     */
    open class func getMigrationStatusWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MigrationStatusWrapper> {
        let localVariablePath = "/api/2.0/migration/status"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MigrationStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get available migrators
     
     See also:
     REST API Reference for listMigrations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/list-migrations/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func listMigrations(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper {
        return try await listMigrationsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get available migrators
     
     See also:
     REST API Reference for listMigrations Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/list-migrations/
     
     - GET /api/2.0/migration/list
     - Returns the names of the source products this installation can import a portal from. Pass a name as  `migratorName` to `POST api/2.0/migration/init/{migratorName}`, which ignores case. Requires a DocSpace admin.  Other callers get 403. The call is read-only. The names are not localized, for example `GoogleWorkspace` or  `Nextcloud`. The list keeps the order in which the installation registers its migrators. It depends on the  installation, not on the portal. The parse call does not reject a name outside this list. Instead, its job  ends with an error in `GET api/2.0/migration/status`.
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
    open class func listMigrationsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringArrayWrapper> {
        let localVariablePath = "/api/2.0/migration/list"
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
     Start migration
     
     See also:
     REST API Reference for startMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-migration/
     - parameter migrationApiInfo: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startMigration(migrationApiInfo: MigrationApiInfo? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await startMigrationWithRequestBuilder(migrationApiInfo: migrationApiInfo, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start migration
     
     See also:
     REST API Reference for startMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-migration/
     
     - POST /api/2.0/migration/migrate
     - Starts the import of the users, groups, and files selected in the body from the parsed backup. First, call  `POST api/2.0/migration/init/{migratorName}` and wait until `isCompleted` is true. Then send `parseResult`  from `GET api/2.0/migration/status` back here. Mark the users and groups to import with `shouldImport`, and  the content with the `import` flags. Requires a DocSpace admin. Other callers get 403. Only the portal owner  can import a user as `DocSpaceAdmin` who is not a DocSpace admin of this portal yet. If another admin tries  this, the call returns 403 and imports nothing. The call only queues the job and returns an empty body  immediately. Repeat `GET api/2.0/migration/status` until `isCompleted` is true. There, `successedUsers`,  `failedUsers`, and `error` show the result. The log in `GET api/2.0/migration/logs` has a line for each step.  The import changes the portal and cannot be undone. Do not repeat the call. While the job runs, a repeated  call does nothing. After the job ends, the portal deletes the backup. A repeated call then starts a job that  fails and replaces the result and the log of the import. So read them first, and upload and parse the backup  before a new import. The call returns 400 for a missing or unreadable body, an unknown `userType`, or an empty  or invalid `email`. When the import ends, close it with `POST api/2.0/migration/finish`. That call can also  email the imported users their activation links.  Raises the `room.created` webhook for every room the queued import creates, but no webhooks for imported users, groups, and files. Raises the `folder.created` webhook for every folder the queued import creates, including one per imported user for their files. Raises the `room.updated` webhook for every room the queued import moves to its owner, a room admin or DocSpace admin.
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
     - parameter migrationApiInfo: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func startMigrationWithRequestBuilder(migrationApiInfo: MigrationApiInfo? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/migration/migrate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: migrationApiInfo, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Parse migration archive
     
     See also:
     REST API Reference for uploadAndInitializeMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-and-initialize-migration/
     - parameter migratorName: (path) The migrator that knows the format of the uploaded backup. It has to be one of the names  `GET api/2.0/migration/list` reports for this installation, spelled exactly as listed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadAndInitializeMigration(migratorName: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await uploadAndInitializeMigrationWithRequestBuilder(migratorName: migratorName, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Parse migration archive
     
     See also:
     REST API Reference for uploadAndInitializeMigration Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-and-initialize-migration/
     
     - POST /api/2.0/migration/init/{migratorName}
     - Starts a job that reads the uploaded backup of the portal with the migrator named in the path. The job lists  the users, the groups, and the archives it cannot open. Users without an email and users that already exist  come in lists of their own. First, call `migrationFileUpload.ashx` with `Init=true`. This opens a new upload  folder and deletes the previous one. Then post each part of the archive to it with `Name` set to the file  name. Take `migratorName` from `GET api/2.0/migration/list`. Requires a DocSpace admin. Other callers get 403.  The call only queues the job and returns an empty body immediately. Repeat `GET api/2.0/migration/status`  until `isCompleted` is true. Then read the result from `parseResult` and any failure from `error`. The job  changes nothing on the portal. To import, edit `parseResult` and send it to `POST api/2.0/migration/migrate`.  A portal runs one job at a time. While a parse or an import runs, the call does nothing and reports nothing.  After the job ends, a repeated call starts a new parse. A failed parse deletes the backup, so upload it again  first. If the backup is larger than the storage quota of the portal, the job ends with an error.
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
     - parameter migratorName: (path) The migrator that knows the format of the uploaded backup. It has to be one of the names  `GET api/2.0/migration/list` reports for this installation, spelled exactly as listed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func uploadAndInitializeMigrationWithRequestBuilder(migratorName: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/migration/init/{migratorName}"
        let migratorNamePreEscape = "\(APIHelper.mapValueToPathItem(migratorName))"
        let migratorNamePostEscape = migratorNamePreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{migratorName}", with: migratorNamePostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
