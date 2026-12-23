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

open class FilesSettingsApi {

    /**
     Change the third-party settings access
     
     See also:
     REST API Reference for changeAccessToThirdparty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-access-to-thirdparty/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeAccessToThirdparty(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await changeAccessToThirdpartyWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the third-party settings access
     
     See also:
     REST API Reference for changeAccessToThirdparty Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-access-to-thirdparty/
     
     - PUT /api/2.0/files/thirdparty
     - Turns the connection of third-party storages on or off for the whole portal. It returns the value that is now  stored. Requires a DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with  the same body. While the setting is off, `POST api/2.0/files/thirdparty` returns 403. Reading a folder of a  connected storage also returns 403, but the connections stay. After the setting is turned on again, they work  again. To list the storages the portal offers, use `GET api/2.0/files/thirdparty/capabilities`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func changeAccessToThirdpartyWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/thirdparty"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update the trash bin auto-clearing setting
     
     See also:
     REST API Reference for changeAutomaticallyCleanUp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-automatically-clean-up/
     - parameter autoCleanupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AutoCleanUpDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeAutomaticallyCleanUp(autoCleanupRequestDto: AutoCleanupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AutoCleanUpDataWrapper {
        return try await changeAutomaticallyCleanUpWithRequestBuilder(autoCleanupRequestDto: autoCleanupRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update the trash bin auto-clearing setting
     
     See also:
     REST API Reference for changeAutomaticallyCleanUp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-automatically-clean-up/
     
     - PUT /api/2.0/files/settings/autocleanup
     - Changes the trash auto-clearing setting of the calling account. It returns the setting that is now stored. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. The call writes  `set` and `gap` together. If you omit `gap`, the call stores 0, which is not a valid interval. So send `gap`  even when `set` is false. While clearing is on, the portal deletes an item after it stays in the trash longer  than `gap`. This deletion cannot be undone. Turning clearing off keeps the items in the trash.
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
     - parameter autoCleanupRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AutoCleanUpDataWrapper> 
     */
    open class func changeAutomaticallyCleanUpWithRequestBuilder(autoCleanupRequestDto: AutoCleanupRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AutoCleanUpDataWrapper> {
        let localVariablePath = "/api/2.0/files/settings/autocleanup"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: autoCleanupRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AutoCleanUpDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the default access rights
     
     See also:
     REST API Reference for changeDefaultAccessRights Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-default-access-rights/
     - parameter defaultAccessRightsRequestDto: (body) The access rights the sharing dialog should offer by default. The array is the whole request body rather than  a field of an object, and the portal stores a normalised subset of it instead of the array as sent, so read  the answer to learn what was kept. An empty array clears the setting, after which the portal reports read  access alone. A value outside the published list is rejected as an invalid request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareResponseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeDefaultAccessRights(defaultAccessRightsRequestDto: [Int]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareResponseArrayWrapper {
        return try await changeDefaultAccessRightsWithRequestBuilder(defaultAccessRightsRequestDto: defaultAccessRightsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the default access rights
     
     See also:
     REST API Reference for changeDefaultAccessRights Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-default-access-rights/
     
     - PUT /api/2.0/files/settings/dafaultaccessrights
     - Changes the access rights that the sharing dialog offers the calling account by default. The body is an array  of access rights, not an object. Any signed-in user can call it. The call changes data, and you can repeat it  with the same body. The portal keeps `FillForms`, `CustomFilter`, and `Review` from the array. Then it adds  `ReadWrite` or `Comment`, the first one the array has. If the array has neither, it adds `Read`. So the  response can be shorter than the request and have another order. An empty array clears the setting, and the  call then returns `Read` alone. If a value is not an access right, the call returns 400. Existing shares do  not change.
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
     - parameter defaultAccessRightsRequestDto: (body) The access rights the sharing dialog should offer by default. The array is the whole request body rather than  a field of an object, and the portal stores a normalised subset of it instead of the array as sent, so read  the answer to learn what was kept. An empty array clears the setting, after which the portal reports read  access alone. A value outside the published list is rejected as an invalid request. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareResponseArrayWrapper> 
     */
    open class func changeDefaultAccessRightsWithRequestBuilder(defaultAccessRightsRequestDto: [Int]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareResponseArrayWrapper> {
        let localVariablePath = "/api/2.0/files/settings/dafaultaccessrights"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: defaultAccessRightsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareResponseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Ask for delete confirmation
     
     See also:
     REST API Reference for changeDeleteConfirm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-delete-confirm/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeDeleteConfirm(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await changeDeleteConfirmWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Ask for delete confirmation
     
     See also:
     REST API Reference for changeDeleteConfirm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-delete-confirm/
     
     - PUT /api/2.0/files/changedeleteconfrim
     - Changes whether the calling account is asked to confirm a deletion of files and folders. It returns the value  that is now stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same  body. The setting only guides the app. The delete operations under `api/2.0/files/fileops` ignore it. To read  the value, use the `confirmDelete` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func changeDeleteConfirmWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/changedeleteconfrim"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the download archive format
     
     See also:
     REST API Reference for changeDownloadZip Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-download-zip/
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ICompressWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeDownloadZip(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ICompressWrapper {
        return try await changeDownloadZipWithRequestBuilder(displayRequestDto: displayRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the download archive format
     
     See also:
     REST API Reference for changeDownloadZip Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-download-zip/
     
     - PUT /api/2.0/files/settings/downloadtargz
     - Changes the archive format of multi-item downloads for the calling account. If `set` is true, the portal packs  them as `.tar.gz`. If it is false, the portal uses `.zip`. Any signed-in user can call it. The call changes  data, and you can repeat it with the same body. The format applies to the archives that  `PUT api/2.0/files/fileops/bulkdownload` builds after this call. The response is an object without fields. To  read the format, use the `downloadTarGz` field of `GET api/2.0/files/settings`.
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
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ICompressWrapper> 
     */
    open class func changeDownloadZipWithRequestBuilder(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ICompressWrapper> {
        let localVariablePath = "/api/2.0/files/settings/downloadtargz"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: displayRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ICompressWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Configure external sharing
     
     See also:
     REST API Reference for changeExternalSharingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-external-sharing-settings/
     - parameter externalSharingSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ExternalSharingSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeExternalSharingSettings(externalSharingSettingsRequestDto: ExternalSharingSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ExternalSharingSettingsWrapper {
        return try await changeExternalSharingSettingsWithRequestBuilder(externalSharingSettingsRequestDto: externalSharingSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Configure external sharing
     
     See also:
     REST API Reference for changeExternalSharingSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-external-sharing-settings/
     
     - PUT /api/2.0/files/settings/externalsharingsettings
     - Changes the whole external sharing policy of the portal. It returns the policy that is now in force. Requires  a DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with the same body. The  call writes every field, so an omitted field becomes false. Send the whole policy, not only the changed field.  If `externalShare` is false, the portal sets `defaultShareLinkInternal` to true. It also turns off sharing on  social networks. The `blockExistingLinksOnRestrict` field decides if existing links keep working while  external sharing is off.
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
     - parameter externalSharingSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ExternalSharingSettingsWrapper> 
     */
    open class func changeExternalSharingSettingsWithRequestBuilder(externalSharingSettingsRequestDto: ExternalSharingSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ExternalSharingSettingsWrapper> {
        let localVariablePath = "/api/2.0/files/settings/externalsharingsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: externalSharingSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ExternalSharingSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the document service address
     
     See also:
     REST API Reference for checkDocServiceUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-doc-service-url/
     - parameter checkDocServiceUrlRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocServiceUrlWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkDocServiceUrl(checkDocServiceUrlRequestDto: CheckDocServiceUrlRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocServiceUrlWrapper {
        return try await checkDocServiceUrlWithRequestBuilder(checkDocServiceUrlRequestDto: checkDocServiceUrlRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the document service address
     
     See also:
     REST API Reference for checkDocServiceUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-doc-service-url/
     
     - PUT /api/2.0/files/docservice
     - Changes the ONLYOFFICE Docs connection settings of the portal and checks them on the running Document Server.  An empty address deletes the portal's own value, and the deployment default applies again. The portal adds  `http://` to an address without a scheme. Requires the EditPortalSettings permission, which the portal owner  and DocSpace admins have. Other callers get 403. The call changes data. You can repeat it with the same  body. The check calls the editor api script, the healthcheck, the converter, the command service, and the  document builder. If one fails, the portal restores all previous settings. The call then returns 502. On success,  it returns what `GET api/2.0/files/docservice` returns without `version`. The call returns 400 if an address  cannot be parsed or is an absolute address with a query string. It also returns 400 for a secret without a  header. It also returns 400 for an `http` public address on a portal served over `https`.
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
     - parameter checkDocServiceUrlRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocServiceUrlWrapper> 
     */
    open class func checkDocServiceUrlWithRequestBuilder(checkDocServiceUrlRequestDto: CheckDocServiceUrlRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocServiceUrlWrapper> {
        let localVariablePath = "/api/2.0/files/docservice"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: checkDocServiceUrlRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocServiceUrlWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Display a file extension
     
     See also:
     REST API Reference for displayFileExtension Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/display-file-extension/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func displayFileExtension(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await displayFileExtensionWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Display a file extension
     
     See also:
     REST API Reference for displayFileExtension Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/display-file-extension/
     
     - PUT /api/2.0/files/displayfileextension
     - Changes whether the calling account sees file names with their extension. It returns the value that is now  stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. The  setting only guides the app. File titles in the API always include the extension. So send the full title when  you rename or search. To read the value, use the `displayFileExtension` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func displayFileExtensionWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/displayfileextension"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Show the Recent section
     
     See also:
     REST API Reference for displayRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/display-recent/
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func displayRecent(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await displayRecentWithRequestBuilder(displayRequestDto: displayRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Show the Recent section
     
     See also:
     REST API Reference for displayRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/display-recent/
     
     - PUT /api/2.0/files/displayrecent
     - Shows or hides the Recent section for the calling account. It returns `true` if the section is shown. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. A hidden section  no longer appears in `GET api/2.0/files/@root` and in the document editor. The portal still records recent  files, and `GET api/2.0/files/recent` still returns them. To read the value, use the `recentSection` field of  `GET api/2.0/files/settings`.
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
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func displayRecentWithRequestBuilder(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/displayrecent"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: displayRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the external sharing ability
     
     See also:
     REST API Reference for externalShare Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/external-share/
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func externalShare(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await externalShareWithRequestBuilder(displayRequestDto: displayRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the external sharing ability
     
     See also:
     REST API Reference for externalShare Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/external-share/
     
     - PUT /api/2.0/files/settings/external
     - Turns external links on or off for the whole portal. It returns the value that is now stored. Requires a  DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with the same body.  Turning external links off also turns off sharing on social networks. The call does not delete existing links.  The `blockExistingLinksOnRestrict` field decides if they keep working. To set it and the rest of the sharing  policy, use `PUT api/2.0/files/settings/externalsharingsettings`.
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
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func externalShareWithRequestBuilder(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/settings/external"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: displayRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the external sharing ability on social networks
     
     See also:
     REST API Reference for externalShareSocialMedia Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/external-share-social-media/
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func externalShareSocialMedia(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await externalShareSocialMediaWithRequestBuilder(displayRequestDto: displayRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the external sharing ability on social networks
     
     See also:
     REST API Reference for externalShareSocialMedia Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/external-share-social-media/
     
     - PUT /api/2.0/files/settings/externalsocialmedia
     - Turns sharing on social networks on or off for the whole portal. It returns the value that is now in force. It  needs external links turned on with `PUT api/2.0/files/settings/external`. Requires a DocSpace admin. Other  callers get 403. The call changes data, and you can repeat it with the same body. While external links are  off, the call stores false and returns false. If external links are turned off later, this setting is turned  off too. The setting does not create or delete links.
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
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func externalShareSocialMediaWithRequestBuilder(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/settings/externalsocialmedia"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: displayRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the forcesaving ability
     
     See also:
     REST API Reference for forcesave Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/forcesave/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func forcesave(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await forcesaveWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the forcesaving ability
     
     See also:
     REST API Reference for forcesave Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/forcesave/
     
     - PUT /api/2.0/files/forcesave
     - Changes nothing and always returns `true`. Forcesaving is on in every portal, and the API cannot turn it off.  With forcesaving, the editor saves a document to storage while it is still open. The call is kept for  compatibility and takes no body. Any signed-in user can call it. You can repeat it. The `forcesave` field of  `GET api/2.0/files/settings` returns the same value.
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
    open class func forcesaveWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/forcesave"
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
     Get the trash bin auto-clearing setting
     
     See also:
     REST API Reference for getAutomaticallyCleanUp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-automatically-clean-up/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AutoCleanUpDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAutomaticallyCleanUp(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AutoCleanUpDataWrapper {
        return try await getAutomaticallyCleanUpWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the trash bin auto-clearing setting
     
     See also:
     REST API Reference for getAutomaticallyCleanUp Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-automatically-clean-up/
     
     - GET /api/2.0/files/settings/autocleanup
     - Returns the trash auto-clearing setting of the calling account. Any signed-in user can call it. If the account  has no setting yet, the call stores the default and returns it. The default turns clearing on with an interval  of thirty days. After this, the call is read-only. Each entry in the trash shows in its `autoDelete` field  when the portal deletes it. To change the setting, use `PUT api/2.0/files/settings/autocleanup`.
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
     - returns: RequestBuilder<AutoCleanUpDataWrapper> 
     */
    open class func getAutomaticallyCleanUpWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AutoCleanUpDataWrapper> {
        let localVariablePath = "/api/2.0/files/settings/autocleanup"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AutoCleanUpDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the default template setting
     
     See also:
     REST API Reference for getDefaultTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-default-templates/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: DefaultTemplateSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getDefaultTemplates(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper {
        return try await getDefaultTemplatesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the default template setting
     
     See also:
     REST API Reference for getDefaultTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-default-templates/
     
     - GET /api/2.0/files/settings/defaulttemplate
     - Returns the blank documents that the portal uses for new files, one entry per extension. The list has every  extension of the built-in template set. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. The call is read-only. If `selectedFile` is null, the portal uses  its built-in blank. The other file fields are filled only for a custom blank. The list starts with `.docx`,  `.xlsx`, `.pptx`, and `.pdf`, and the rest follow by extension. To set a portal file as a blank, use  `PUT api/2.0/files/settings/defaulttemplate`. To upload one, use  `POST api/2.0/files/settings/defaulttemplate`.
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
     - returns: RequestBuilder<DefaultTemplateSettingsWrapper> 
     */
    open class func getDefaultTemplatesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DefaultTemplateSettingsWrapper> {
        let localVariablePath = "/api/2.0/files/settings/defaulttemplate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DefaultTemplateSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the document service address
     
     See also:
     REST API Reference for getDocServiceUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-doc-service-url/
     - parameter version: (query) Whether the running Document Server is asked for its editor version so that `version` can report it. Left off,  the portal answers from its own settings without contacting the Document Server and `version` comes back  empty. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocServiceUrlWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getDocServiceUrl(version: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocServiceUrlWrapper {
        return try await getDocServiceUrlWithRequestBuilder(version: version, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the document service address
     
     See also:
     REST API Reference for getDocServiceUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-doc-service-url/
     
     - GET /api/2.0/files/docservice
     - Returns the ONLYOFFICE Docs connection settings of the portal and the editor script URLs. Anyone can call it  without signing in, and every caller gets the same values. The call is read-only. With `version` true, the  portal asks the Document Server for its editor version. Otherwise, `version` is empty and the call does not  contact the Document Server. If the Document Server does not answer, `version` holds a fallback value instead  of an error. So a version does not prove that the Document Server works. To change the settings, use  `PUT api/2.0/files/docservice`.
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
     - parameter version: (query) Whether the running Document Server is asked for its editor version so that `version` can report it. Left off,  the portal answers from its own settings without contacting the Document Server and `version` comes back  empty. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocServiceUrlWrapper> 
     */
    open class func getDocServiceUrlWithRequestBuilder(version: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocServiceUrlWrapper> {
        let localVariablePath = "/api/2.0/files/docservice"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "version": (wrappedValue: version?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocServiceUrlWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Documents module information
     
     See also:
     REST API Reference for getFilesModule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-module/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: ModuleWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFilesModule(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ModuleWrapper {
        return try await getFilesModuleWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Documents module information
     
     See also:
     REST API Reference for getFilesModule Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-module/
     
     - GET /api/2.0/files/info
     - Returns the descriptor of the Documents module of the portal. Any signed-in user can call it. The call is  read-only. The title and the description come in the language of the caller. The response is the same for  every user of the portal. For the format tables, the editor URLs, and the upload limits, use  `GET api/2.0/files/settings`.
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
     - returns: RequestBuilder<ModuleWrapper> 
     */
    open class func getFilesModuleWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ModuleWrapper> {
        let localVariablePath = "/api/2.0/files/info"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ModuleWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file settings
     
     See also:
     REST API Reference for getFilesSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: FilesSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFilesSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FilesSettingsWrapper {
        return try await getFilesSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file settings
     
     See also:
     REST API Reference for getFilesSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-settings/
     
     - GET /api/2.0/files/settings
     - Returns the Files settings of the caller and the portal in one object. The object has the caller's  preferences, the portal switches, the format tables, the editor URLs, and the upload limits. Any signed-in  user can call it. A visitor with an external link can also call it without signing in. Other callers get 401.  The call is read-only. Most setting calls of this section return only the value they changed. Read the other  values here.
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
     - returns: RequestBuilder<FilesSettingsWrapper> 
     */
    open class func getFilesSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FilesSettingsWrapper> {
        let localVariablePath = "/api/2.0/files/settings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FilesSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Hide confirmation dialog when canceling operations
     
     See also:
     REST API Reference for hideConfirmCancelOperation Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-cancel-operation/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func hideConfirmCancelOperation(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await hideConfirmCancelOperationWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Hide confirmation dialog when canceling operations
     
     See also:
     REST API Reference for hideConfirmCancelOperation Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-cancel-operation/
     
     - PUT /api/2.0/files/hideconfirmcanceloperation
     - Hides or shows the confirmation that the app asks before it cancels a running file operation. The setting is  for the calling account. If `set` is true, the app hides the confirmation. If it is false, the app shows it  again. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. It  returns the value that is now stored. The setting does not change how the API cancels operations. To read it,  use the `hideConfirmCancelOperation` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func hideConfirmCancelOperationWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/hideconfirmcanceloperation"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Hide the confirmation dialog when converting
     
     See also:
     REST API Reference for hideConfirmConvert Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-convert/
     - parameter hideConfirmConvertRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func hideConfirmConvert(hideConfirmConvertRequestDto: HideConfirmConvertRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await hideConfirmConvertWithRequestBuilder(hideConfirmConvertRequestDto: hideConfirmConvertRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Hide the confirmation dialog when converting
     
     See also:
     REST API Reference for hideConfirmConvert Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-convert/
     
     - PUT /api/2.0/files/hideconfirmconvert
     - Hides one of two conversion prompts for the calling account. If `save` is true, the call hides the prompt to  keep a copy in the original format. If `save` is false, it hides the prompt to open the converted file. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. No call of the  API shows a hidden prompt again. The call always returns `true`. To read both flags, use  `hideConfirmConvertSave` and `hideConfirmConvertOpen` of `GET api/2.0/files/settings`.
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
     - parameter hideConfirmConvertRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func hideConfirmConvertWithRequestBuilder(hideConfirmConvertRequestDto: HideConfirmConvertRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/hideconfirmconvert"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: hideConfirmConvertRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Hide confirmation dialog when changing room lifetime settings
     
     See also:
     REST API Reference for hideConfirmRoomLifetime Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-room-lifetime/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func hideConfirmRoomLifetime(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await hideConfirmRoomLifetimeWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Hide confirmation dialog when changing room lifetime settings
     
     See also:
     REST API Reference for hideConfirmRoomLifetime Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/hide-confirm-room-lifetime/
     
     - PUT /api/2.0/files/hideconfirmroomlifetime
     - Hides or shows the warning that the app shows before it changes the lifetime of a room. The setting is for the  calling account. If `set` is true, the app hides the warning. If it is false, the app shows it again. Any  signed-in user can call it. The call changes data, and you can repeat it with the same body. It returns the  value that is now stored. The setting does not change room lifetimes or `PUT api/2.0/files/rooms/{id}`. To  read it, use the `hideConfirmRoomLifetime` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func hideConfirmRoomLifetimeWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/hideconfirmroomlifetime"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Keep the default file name
     
     See also:
     REST API Reference for keepNewFileName Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/keep-new-file-name/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func keepNewFileName(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await keepNewFileNameWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Keep the default file name
     
     See also:
     REST API Reference for keepNewFileName Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/keep-new-file-name/
     
     - PUT /api/2.0/files/keepnewfilename
     - Changes whether new documents get the default name without asking the user. The setting is for the calling  account and only guides the app. It returns the value that is now stored. Any signed-in user can call it. The  call changes data, and you can repeat it with the same body. Calls that create files, such as `POST  api/2.0/files/{folderId}/file`, never pick a default name, but may change the extension. To read the value, use  the `keepNewFileName` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func keepNewFileNameWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/keepnewfilename"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the private room links setting
     
     See also:
     REST API Reference for privateRoomLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/private-room-links/
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func privateRoomLinks(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await privateRoomLinksWithRequestBuilder(displayRequestDto: displayRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the private room links setting
     
     See also:
     REST API Reference for privateRoomLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/private-room-links/
     
     - PUT /api/2.0/files/settings/external/encrypted
     - Turns external links of items in private rooms on or off for the whole portal. It returns the value that is now  stored. Requires a DocSpace admin. Other callers get 403. The call changes data, and you can repeat it with the  same body. This setting turns off only these links. While it is off, setting such a link returns 403 and a  stored one opens as an invalid link. The call deletes no link, so turning it on again serves the stored links as  before. To read the value, use the `privateRoomLinks` field of `GET api/2.0/files/settings`.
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
     - parameter displayRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func privateRoomLinksWithRequestBuilder(displayRequestDto: DisplayRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/settings/external/encrypted"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: displayRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Reset the default template setting
     
     See also:
     REST API Reference for resetDefaultTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-default-template/
     - parameter defaultTemplateSettingsResetRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DefaultTemplateSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func resetDefaultTemplate(defaultTemplateSettingsResetRequestDto: DefaultTemplateSettingsResetRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper {
        return try await resetDefaultTemplateWithRequestBuilder(defaultTemplateSettingsResetRequestDto: defaultTemplateSettingsResetRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Reset the default template setting
     
     See also:
     REST API Reference for resetDefaultTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-default-template/
     
     - DELETE /api/2.0/files/settings/defaulttemplate
     - Deletes the custom blank of one extension. New files of that extension then start from the built-in blank. It  returns all blanks after the reset. The extension comes in the request body. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call changes data. It  deletes the stored copy of the blank, but not the file it was copied from. Files already created from the  blank do not change. You can repeat it. Without a custom blank, the call changes nothing. It also changes  nothing for an extension outside the built-in template set. If the body has no `fileExtension`, the call  returns 400.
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
     - parameter defaultTemplateSettingsResetRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DefaultTemplateSettingsWrapper> 
     */
    open class func resetDefaultTemplateWithRequestBuilder(defaultTemplateSettingsResetRequestDto: DefaultTemplateSettingsResetRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DefaultTemplateSettingsWrapper> {
        let localVariablePath = "/api/2.0/files/settings/defaulttemplate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: defaultTemplateSettingsResetRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DefaultTemplateSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the deep link handling mode
     
     See also:
     REST API Reference for setDeepLinkHandlingMode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-deep-link-handling-mode/
     - parameter setDeepLinkHandlingModeRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DeepLinkHandlingModeWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setDeepLinkHandlingMode(setDeepLinkHandlingModeRequestDto: SetDeepLinkHandlingModeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DeepLinkHandlingModeWrapper {
        return try await setDeepLinkHandlingModeWithRequestBuilder(setDeepLinkHandlingModeRequestDto: setDeepLinkHandlingModeRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the deep link handling mode
     
     See also:
     REST API Reference for setDeepLinkHandlingMode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-deep-link-handling-mode/
     
     - PUT /api/2.0/files/deeplinkhandlingmode
     - Changes how the calling account opens documents in a mobile browser. Any signed-in user can call it. The call  changes data, and you can repeat it with the same body. An account that never set the value is asked each  time. The portal stores the value as sent and does not compare it with the portal mode. The app applies it only  while the portal mode of `GET api/2.0/settings/deeplink` is `ProvideChoice`. The call returns the stored mode.  To read it later, use the `deepLinkHandlingMode` field of `GET api/2.0/files/settings`. If `handlingMode` is  missing or not a defined value, the call returns 400 and saves nothing. If the settings store refuses the save,  the call returns 500. The settings then still report the old mode. A repeated call tries the save again.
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
     - parameter setDeepLinkHandlingModeRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DeepLinkHandlingModeWrapper> 
     */
    open class func setDeepLinkHandlingModeWithRequestBuilder(setDeepLinkHandlingModeRequestDto: SetDeepLinkHandlingModeRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DeepLinkHandlingModeWrapper> {
        let localVariablePath = "/api/2.0/files/deeplinkhandlingmode"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setDeepLinkHandlingModeRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DeepLinkHandlingModeWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the default template setting
     
     See also:
     REST API Reference for setDefaultTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-default-template/
     - parameter defaultTemplateSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DefaultTemplateSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setDefaultTemplate(defaultTemplateSettingsRequestDto: DefaultTemplateSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper {
        return try await setDefaultTemplateWithRequestBuilder(defaultTemplateSettingsRequestDto: defaultTemplateSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the default template setting
     
     See also:
     REST API Reference for setDefaultTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-default-template/
     
     - PUT /api/2.0/files/settings/defaulttemplate
     - Makes a copy of an existing file the blank for new files of one extension. It returns all blanks after the  change. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other  callers get 403. The call changes data. Later edits of the original file do not change the blank. The call  deletes the previous custom blank of that extension. So a repeated call makes a new copy and deletes the  previous one. If the extension is not in the built-in template set, the call changes nothing. If the caller  cannot copy the file, the call returns 403. The call returns 400 if `selectedFile` is neither a number nor a  string. It also returns 400 for a number that is not a 32-bit integer. It also returns 400 if the file  extension is not exactly `fileExtension`, including case. If the file does not exist, the call returns 404.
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
     - parameter defaultTemplateSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DefaultTemplateSettingsWrapper> 
     */
    open class func setDefaultTemplateWithRequestBuilder(defaultTemplateSettingsRequestDto: DefaultTemplateSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DefaultTemplateSettingsWrapper> {
        let localVariablePath = "/api/2.0/files/settings/defaulttemplate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: defaultTemplateSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DefaultTemplateSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Open document in the same browser tab
     
     See also:
     REST API Reference for setOpenEditorInSameTab Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-open-editor-in-same-tab/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setOpenEditorInSameTab(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await setOpenEditorInSameTabWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Open document in the same browser tab
     
     See also:
     REST API Reference for setOpenEditorInSameTab Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-open-editor-in-same-tab/
     
     - PUT /api/2.0/files/settings/openeditorinsametab
     - Changes whether documents open in the current browser tab for the calling account. It returns the value that  is now stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same  body. The setting only guides the app. The editor URLs that the API returns are the same either way. To read  the value, use the `openEditorInSameTab` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func setOpenEditorInSameTabWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/settings/openeditorinsametab"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Organize rooms grouping
     
     See also:
     REST API Reference for setOrganizeRoomsGrouping Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-organize-rooms-grouping/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setOrganizeRoomsGrouping(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await setOrganizeRoomsGroupingWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Organize rooms grouping
     
     See also:
     REST API Reference for setOrganizeRoomsGrouping Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-organize-rooms-grouping/
     
     - PUT /api/2.0/files/settings/organizegrouping
     - Changes whether the calling account sees rooms arranged by room groups. It returns the value that is now  stored. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. The  setting only guides the app. The room groups under `api/2.0/files/group` and the list of  `GET api/2.0/files/rooms` stay the same either way. To read the value, use the `organizeRoomsGrouping` field  of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func setOrganizeRoomsGroupingWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/settings/organizegrouping"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Display quick actions
     
     See also:
     REST API Reference for showQuickActions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/show-quick-actions/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func showQuickActions(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await showQuickActionsWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Display quick actions
     
     See also:
     REST API Reference for showQuickActions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/show-quick-actions/
     
     - PUT /api/2.0/files/showquickactions
     - Turns the quick action buttons next to file names on or off for the calling account. Any signed-in user can  call it. The call changes data, and you can repeat it with the same body. An account that never set the value  has the buttons on. The response repeats the sent value and does not read the stored one. To read the stored  value, use the `showQuickActions` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func showQuickActionsWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/showquickactions"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change the ability to store the forcesaved files
     
     See also:
     REST API Reference for storeForcesave Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/store-forcesave/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func storeForcesave(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await storeForcesaveWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the ability to store the forcesaved files
     
     See also:
     REST API Reference for storeForcesave Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/store-forcesave/
     
     - PUT /api/2.0/files/storeforcesave
     - Changes nothing and always returns `false`. The value means that the portal does not keep forcesaved states as  separate file versions. The call is kept for compatibility and takes no body. Any signed-in user can call it.  You can repeat it. The `storeForcesave` field of `GET api/2.0/files/settings` returns the same value.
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
    open class func storeForcesaveWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/storeforcesave"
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
     Change the ability to upload original formats
     
     See also:
     REST API Reference for storeOriginal Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/store-original/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func storeOriginal(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await storeOriginalWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change the ability to upload original formats
     
     See also:
     REST API Reference for storeOriginal Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/store-original/
     
     - PUT /api/2.0/files/storeoriginal
     - Changes whether a conversion on upload keeps the original file for the calling account. It returns the value  that is now stored. If `set` is true, the portal saves the converted file next to the original. If it is  false, the converted file replaces the upload as its new version. This happens only when the caller can edit  the file. Any signed-in user can call it. The call changes data, and you can repeat it with the same body. The  setting also applies to `PUT api/2.0/files/file/{fileId}/checkconversion`. To read it, use the  `storeOriginalFiles` field of `GET api/2.0/files/settings`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func storeOriginalWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/storeoriginal"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a file version if it exists
     
     See also:
     REST API Reference for updateFileIfExist Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-file-if-exist/
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateFileIfExist(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await updateFileIfExistWithRequestBuilder(settingsRequestDto: settingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a file version if it exists
     
     See also:
     REST API Reference for updateFileIfExist Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-file-if-exist/
     
     - PUT /api/2.0/files/updateifexist
     - Changes nothing and always returns `false`. The call is kept for compatibility and ignores the body. Any  signed-in user can call it. You can repeat it. The call does not make an upload update a file with the same  name. The parameters of the upload call decide what happens on a name clash. To add a version to a file, use  the update calls under `api/2.0/files/file/{fileId}`.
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
     - parameter settingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func updateFileIfExistWithRequestBuilder(settingsRequestDto: SettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/updateifexist"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: settingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Upload a file as the default template setting
     
     See also:
     REST API Reference for uploadDefaultTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-default-template/
     - parameter fileExtension: (query) The extension the uploaded blank is set for, written in lower case with the leading dot, and travelling in the  query string rather than in the form. It must match the extension of the uploaded file name. Only the  extensions the portal's built-in template set covers are accepted, and  `GET api/2.0/files/settings/defaulttemplate` returns exactly that list; an extension outside it leaves the  settings unchanged instead of failing.      - parameter file: (form) The template document itself. Its file name must end with the extension named above, a PDF must be a fillable  form, and the body is capped at 100 MB - a larger one is refused while it is still streaming in. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DefaultTemplateSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadDefaultTemplate(fileExtension: String, file: URL, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DefaultTemplateSettingsWrapper {
        return try await uploadDefaultTemplateWithRequestBuilder(fileExtension: fileExtension, file: file, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Upload a file as the default template setting
     
     See also:
     REST API Reference for uploadDefaultTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-default-template/
     
     - POST /api/2.0/files/settings/defaulttemplate
     - Uploads a file and makes it the blank for new files of one extension. It returns all blanks after the upload.  Send the file as multipart form data and the extension in the `fileExtension` query parameter. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data and deletes the previous custom blank of that extension. So a repeated call stores a new  copy and deletes the previous one. If the extension is not in the built-in template set, the call changes  nothing. The call returns 400 if the file is missing, is larger than 100 MB, or has another extension. The  extension comparison is case-sensitive. If a PDF is not a fillable form, the call returns 403. To use a file  that is already in the portal, use `PUT api/2.0/files/settings/defaulttemplate`.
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
     - parameter fileExtension: (query) The extension the uploaded blank is set for, written in lower case with the leading dot, and travelling in the  query string rather than in the form. It must match the extension of the uploaded file name. Only the  extensions the portal's built-in template set covers are accepted, and  `GET api/2.0/files/settings/defaulttemplate` returns exactly that list; an extension outside it leaves the  settings unchanged instead of failing. 
     - parameter file: (form) The template document itself. Its file name must end with the extension named above, a PDF must be a fillable  form, and the body is capped at 100 MB - a larger one is refused while it is still streaming in. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DefaultTemplateSettingsWrapper> 
     */
    open class func uploadDefaultTemplateWithRequestBuilder(fileExtension: String, file: URL, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DefaultTemplateSettingsWrapper> {
        let localVariablePath = "/api/2.0/files/settings/defaulttemplate"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "file": file.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "fileExtension": (wrappedValue: fileExtension.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DefaultTemplateSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
