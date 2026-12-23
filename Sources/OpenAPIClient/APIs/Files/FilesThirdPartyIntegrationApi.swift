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

open class FilesThirdPartyIntegrationApi {

    /**
     Remove a third-party account
     
     See also:
     REST API Reference for deleteThirdParty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-third-party/
     - parameter providerId: (path) The ID of the connected third-party storage account, as `providerId` of `GET api/2.0/files/thirdparty`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteThirdParty(providerId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await deleteThirdPartyWithRequestBuilder(providerId: providerId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Remove a third-party account
     
     See also:
     REST API Reference for deleteThirdParty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-third-party/
     
     - DELETE /api/2.0/files/thirdparty/{providerId}
     - Disconnects a third-party storage account from the portal and returns the ID of its folder. The ID has the  `provider-accountId` form of third-party entries, not the numeric `providerId`. Requires the right to delete the  account folder, which the user who connected the account has. Other callers get 403. The call changes data and  cannot be undone. It deletes nothing at the storage service, and the files stay there. The portal deletes its  link to them, the stored credentials, and the sharing records and tags of its entries. If the account is the  backup storage of `POST api/2.0/files/thirdparty/backup`, the call also deletes the backup schedule. If a room  stands on the account, the call returns 403. To disconnect such an account, delete the room. If no account has  this `providerId`, the call returns 404. So a repeated call also returns 404.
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
     - parameter providerId: (path) The ID of the connected third-party storage account, as `providerId` of `GET api/2.0/files/thirdparty`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func deleteThirdPartyWithRequestBuilder(providerId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/files/thirdparty/{providerId}"
        let providerIdPreEscape = "\(APIHelper.mapValueToPathItem(providerId))"
        let providerIdPostEscape = providerIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{providerId}", with: providerIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get all third-party providers
     
     See also:
     REST API Reference for getAllProviders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-providers/
     - parameter excludewebdav: (query) Set to true to leave out the whole WebDAV family, the kDrive and Yandex presets included, and keep only the  services that authenticate through OAuth 2.0; false lists all of them. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ProviderArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAllProviders(excludewebdav: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ProviderArrayWrapper {
        return try await getAllProvidersWithRequestBuilder(excludewebdav: excludewebdav, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get all third-party providers
     
     See also:
     REST API Reference for getAllProviders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-providers/
     
     - GET /api/2.0/files/thirdparty/providers
     - Returns the third-party storage services that the portal configuration lists, with the data of a connection form.  With `excludewebdav=true`, the list has only the OAuth services. Any signed-in user can call it. A guest gets an  empty array instead of an error. The call is read-only. The array is also empty while third-party storage is turned off for  the portal. To turn it on, use `PUT api/2.0/files/thirdparty`. The list also has OAuth services whose app is not  set up, with `connected` false. To list the accounts of the caller, use `GET api/2.0/files/thirdparty`.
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
     - parameter excludewebdav: (query) Set to true to leave out the whole WebDAV family, the kDrive and Yandex presets included, and keep only the  services that authenticate through OAuth 2.0; false lists all of them. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ProviderArrayWrapper> 
     */
    open class func getAllProvidersWithRequestBuilder(excludewebdav: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ProviderArrayWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty/providers"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "excludewebdav": (wrappedValue: excludewebdav?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ProviderArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the third-party backup folder
     
     See also:
     REST API Reference for getBackupThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-third-party-account/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getBackupThirdPartyAccount(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await getBackupThirdPartyAccountWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the third-party backup folder
     
     See also:
     REST API Reference for getBackupThirdPartyAccount Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-backup-third-party-account/
     
     - GET /api/2.0/files/thirdparty/backup
     - Returns the root folder of the third-party storage account where the portal saves scheduled and manual backups.  A portal has at most one such account. A DocSpace admin connects it with `POST api/2.0/files/thirdparty/backup`.  Any signed-in user can call it. The call is read-only. The body is `null` with status 200 if no backup account is  connected or the caller cannot read its folder. The answer does not tell these cases apart. The folder operations  accept the returned `id`. The `title` is the title of the account. The list of `GET api/2.0/files/thirdparty`  does not have this account. To remove it, use `DELETE api/2.0/files/thirdparty/{providerId}`.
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
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func getBackupThirdPartyAccountWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty/backup"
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
     Get third-party provider capabilities
     
     See also:
     REST API Reference for getCapabilities Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-capabilities/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ArrayArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCapabilities(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ArrayArrayWrapper {
        return try await getCapabilitiesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get third-party provider capabilities
     
     See also:
     REST API Reference for getCapabilities Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-capabilities/
     
     - GET /api/2.0/files/thirdparty/capabilities
     - Returns the third-party storage services that the portal can connect, in a short form. Each element is an array.  Its first item is the value to send as `providerKey` to `POST api/2.0/files/thirdparty`. The OAuth services are  `Box`, `DropboxV2`, `GoogleDrive`, and `OneDrive`. Their second and third items are the OAuth client ID and redirect  URL. With them, you can build the address of the consent screen. A service that uses a login and password  (`SharePoint`, `WebDav`, `kDrive`, or `Yandex`) has a one-item array. The list has only the services turned on in  the portal configuration. It also skips an OAuth service whose app is not set up. Any signed-in user can call it.  A guest gets an empty array instead of an error. The call is read-only. The array is also empty while third-party storage is  turned off for the portal. To turn it on, use `PUT api/2.0/files/thirdparty`. For display names, WebDAV presets,  and the flags of a connection form, use `GET api/2.0/files/thirdparty/providers`.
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
     - returns: RequestBuilder<ArrayArrayWrapper> 
     */
    open class func getCapabilitiesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ArrayArrayWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty/capabilities"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ArrayArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get common third-party folders
     
     See also:
     REST API Reference for getCommonThirdPartyFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-common-third-party-folders/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCommonThirdPartyFolders(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderArrayWrapper {
        return try await getCommonThirdPartyFoldersWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get common third-party folders
     
     See also:
     REST API Reference for getCommonThirdPartyFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-common-third-party-folders/
     
     - GET /api/2.0/files/thirdparty/common
     - Returns the third-party storage accounts of the legacy Common section, as folder entries. Each entry stands for  one account, and the folder operations can browse it. Any signed-in user can call it. The call skips accounts  whose folder the caller cannot read, so the list differs between users. The call is read-only. It returns a  plain array without paging. In most portals the array is empty, and that is not an error. The reason is that  `POST api/2.0/files/thirdparty` attaches accounts to the Rooms section, not to Common. So only accounts from an  older portal appear here. The array is also empty if third-party storage is turned off or no storage service is  set up. For the caller's own accounts in any section, use `GET api/2.0/files/thirdparty`.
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
     - returns: RequestBuilder<ThirdPartyFolderArrayWrapper> 
     */
    open class func getCommonThirdPartyFoldersWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderArrayWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty/common"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the third-party accounts
     
     See also:
     REST API Reference for getThirdPartyAccounts Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-third-party-accounts/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyAccountArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getThirdPartyAccounts(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyAccountArrayWrapper {
        return try await getThirdPartyAccountsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the third-party accounts
     
     See also:
     REST API Reference for getThirdPartyAccounts Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-third-party-accounts/
     
     - GET /api/2.0/files/thirdparty
     - Returns the third-party storage accounts that the caller connected, one element per account. Any signed-in user  can call it. The list skips the accounts of other users. It also skips the backup account of  `GET api/2.0/files/thirdparty/backup`, even for a DocSpace admin. The call is read-only. It returns a plain array  without paging and in no fixed order. An empty array means that the caller connected nothing. The response has  no credentials. To browse an account, take its folder ID from `GET api/2.0/files/@root`. The answer of  `POST api/2.0/files/thirdparty` also has it.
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
     - returns: RequestBuilder<ThirdPartyAccountArrayWrapper> 
     */
    open class func getThirdPartyAccountsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyAccountArrayWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyAccountArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Connect a third-party account
     
     See also:
     REST API Reference for saveThirdParty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-third-party/
     - parameter thirdPartyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveThirdParty(thirdPartyRequestDto: ThirdPartyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await saveThirdPartyWithRequestBuilder(thirdPartyRequestDto: thirdPartyRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Connect a third-party account
     
     See also:
     REST API Reference for saveThirdParty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-third-party/
     
     - POST /api/2.0/files/thirdparty
     - Connects a third-party storage account as room storage, or re-authenticates the caller's account with  `providerId`. It returns the root folder of the account. Third-party storage must be turned on with  `PUT api/2.0/files/thirdparty`. Requires the right to create rooms. Other callers get 403. The call changes data.  It checks the credentials at the service before it saves anything. Without `providerId`, each call adds a new  account, so do not repeat it. You can repeat a re-authentication with the same body if it has no `token`. A  `token` is a one-time code of Google Drive, Box, Dropbox, or OneDrive. So the service rejects a repeat with the  same `token`. A re-authenticated room account keeps its server address. The call returns 400 if `customerTitle`  or `providerKey` is missing, or `providerKey` names no known service. For a new account, it also returns 400 if a  needed `token`, `password`, or `url` is missing. The call returns 403 if third-party storage is turned off or the  service rejects the credentials. It also returns 403 if `providerId` names the account of another user. For a new  account, a title that is empty after the call removes invalid characters also returns 403. If no account has the  `providerId`, the call returns 404. To create a room on the account, use  `POST api/2.0/files/rooms/thirdparty/{id}`. To connect backup storage, use  `POST api/2.0/files/thirdparty/backup`. If the service does not answer the check of the credentials, the call  returns 502 and saves nothing.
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
     - parameter thirdPartyRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func saveThirdPartyWithRequestBuilder(thirdPartyRequestDto: ThirdPartyRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: thirdPartyRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Connect the third-party backup storage
     
     See also:
     REST API Reference for saveThirdPartyBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-third-party-backup/
     - parameter thirdPartyBackupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveThirdPartyBackup(thirdPartyBackupRequestDto: ThirdPartyBackupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await saveThirdPartyBackupWithRequestBuilder(thirdPartyBackupRequestDto: thirdPartyBackupRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Connect the third-party backup storage
     
     See also:
     REST API Reference for saveThirdPartyBackup Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-third-party-backup/
     
     - POST /api/2.0/files/thirdparty/backup
     - Connects the third-party storage account where the portal saves backups, and returns its root folder. Third-party  storage must be turned on with `PUT api/2.0/files/thirdparty`. Requires a DocSpace admin. Other callers get 403.  The call changes data. A portal has one backup account. A second call re-authenticates and renames that account  instead of adding one. So you can repeat the call with the same body if it has no `token`. A `token` is a  one-time code of Google Drive, Box, Dropbox, or OneDrive. So the service rejects a repeat with the same `token`.  The credentials follow the rules of `POST api/2.0/files/thirdparty`. The call checks them at the service before  it saves anything. So wrong credentials leave the current account unchanged. The call returns 400 if  `providerKey` names no known service or a needed `url` is missing. While no backup account exists, a missing  `token` or `password` also returns 400. The call returns 403 if third-party storage is turned off or the service  rejects the credentials. While no backup account exists, a title that is empty after the call removes invalid  characters also returns 403. The list of `GET api/2.0/files/thirdparty` does not have this account. To read it,  use `GET api/2.0/files/thirdparty/backup`. To remove it, use `DELETE api/2.0/files/thirdparty/{providerId}`. If  the service does not answer the check of the credentials, the call returns 502 and saves nothing.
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
     - parameter thirdPartyBackupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func saveThirdPartyBackupWithRequestBuilder(thirdPartyBackupRequestDto: ThirdPartyBackupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty/backup"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: thirdPartyBackupRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
