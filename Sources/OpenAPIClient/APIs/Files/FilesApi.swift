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

open class FilesApi {

    /**
     Add a file to Recent
     
     See also:
     REST API Reference for addFileToRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-file-to-recent/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func addFileToRecent(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await addFileToRecentWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Add a file to Recent
     
     See also:
     REST API Reference for addFileToRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-file-to-recent/
     
     - POST /api/2.0/files/file/{fileId}/recent
     - Adds a file to the top of the Recent section of the calling account and returns the file. Other users do not  see the change, and the file itself stays unchanged. Requires read access to the file, including access  through an external link. Other callers get 403. The call changes data. You can repeat it, and the file keeps  one entry. The section keeps the 1000 newest entries of the account and deletes older ones. The call returns  an encrypted file of a private room but does not add it. To read the section, use `GET api/2.0/files/recent`.  To delete entries, use `DELETE api/2.0/files/recent`. To hide the section, use  `PUT api/2.0/files/displayrecent`. The call returns 404 for an unknown file or for a string id with an unknown  storage type. If a string id points to a storage account that is not connected, the call returns 400.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func addFileToRecentWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/recent"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Add a file to Recent (third-party storage)
     
     See also:
     REST API Reference for addFileToRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-file-to-recent/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func addFileToRecent(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await addFileToRecentWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Add a file to Recent (third-party storage)
     
     See also:
     REST API Reference for addFileToRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-file-to-recent/
     
     - POST /api/2.0/files/file/{fileId}/recent
     - Adds a file to the top of the Recent section of the calling account and returns the file. Other users do not  see the change, and the file itself stays unchanged. Requires read access to the file, including access  through an external link. Other callers get 403. The call changes data. You can repeat it, and the file keeps  one entry. The section keeps the 1000 newest entries of the account and deletes older ones. The call returns  an encrypted file of a private room but does not add it. To read the section, use `GET api/2.0/files/recent`.  To delete entries, use `DELETE api/2.0/files/recent`. To hide the section, use  `PUT api/2.0/files/displayrecent`. The call returns 404 for an unknown file or for a string id with an unknown  storage type. If a string id points to a storage account that is not connected, the call returns 400.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func addFileToRecentWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/recent"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Add template files
     
     See also:
     REST API Reference for addTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-templates/
     - parameter templatesRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func addTemplates(templatesRequestDto: TemplatesRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await addTemplatesWithRequestBuilder(templatesRequestDto: templatesRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Add template files
     
     See also:
     REST API Reference for addTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/add-templates/
     
     - POST /api/2.0/files/templates
     - Adds files to the personal template list of the calling account. The portal offers this list when a user  starts a new document from an existing one. Any signed-in user can call it, except a guest. A guest gets 403.  The call skips files without read access and unknown ids. It also skips a file whose extension is not in  `extsWebTemplate` of `GET api/2.0/files/settings`. The call changes data. You can repeat it with the same  body. It returns `true` even when it adds nothing. No operation of this API reads the list back. To delete  files from the list, use `DELETE api/2.0/files/templates`.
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
     - parameter templatesRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func addTemplatesWithRequestBuilder(templatesRequestDto: TemplatesRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/templates"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: templatesRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change version history
     
     See also:
     REST API Reference for changeVersionHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-version-history/
     - parameter fileId: (path) The file whose version history is changed.      - parameter changeHistoryRequest: (body) The change to make to the revision group. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeVersionHistory(fileId: Int, changeHistoryRequest: ChangeHistoryRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileArrayWrapper {
        return try await changeVersionHistoryWithRequestBuilder(fileId: fileId, changeHistoryRequest: changeHistoryRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change version history
     
     See also:
     REST API Reference for changeVersionHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-version-history/
     
     - PUT /api/2.0/files/file/{fileId}/history
     - Closes or reopens a revision group in the version history of a file. It returns every stored version of the  file, newest first. A `version` of 0 means the current version. With `continueVersion=false`, the call copies  the current version as a new version. That version starts a new revision group, so later edits no longer  extend the previous one. For an older `version`, or while someone edits the file, it changes nothing. With  `continueVersion=true`, the call merges the revision group after `version` into the group of `version`. If no  group follows it, nothing changes. Requires the right to change the version history, which a room manager and  a content creator have. Other callers get 403, including an editor. The call changes data. Do not repeat it.  With `continueVersion=false`, a repeat adds another version only if `version` is 0. With  `continueVersion=true`, each call merges the next revision group, if any, into the group of `version`. If the  body has no `version`, the call returns 400. If the file or the version does not exist, the call returns 404.  If copying the current version exceeds the room or user storage quota, the call returns 402. A file that another  user locked also returns 403. The call does not work for a file in the trash or on a third-party storage.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file whose version history is changed. 
     - parameter changeHistoryRequest: (body) The change to make to the revision group. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileArrayWrapper> 
     */
    open class func changeVersionHistoryWithRequestBuilder(fileId: Int, changeHistoryRequest: ChangeHistoryRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/history"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: changeHistoryRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Change version history (third-party storage)
     
     See also:
     REST API Reference for changeVersionHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-version-history/
     - parameter fileId: (path) The file whose version history is changed.      - parameter changeHistoryRequest: (body) The change to make to the revision group. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func changeVersionHistory(fileId: String, changeHistoryRequest: ChangeHistoryRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileArrayWrapper {
        return try await changeVersionHistoryWithRequestBuilder(fileId: fileId, changeHistoryRequest: changeHistoryRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Change version history (third-party storage)
     
     See also:
     REST API Reference for changeVersionHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/change-version-history/
     
     - PUT /api/2.0/files/file/{fileId}/history
     - Closes or reopens a revision group in the version history of a file. It returns every stored version of the  file, newest first. A `version` of 0 means the current version. With `continueVersion=false`, the call copies  the current version as a new version. That version starts a new revision group, so later edits no longer  extend the previous one. For an older `version`, or while someone edits the file, it changes nothing. With  `continueVersion=true`, the call merges the revision group after `version` into the group of `version`. If no  group follows it, nothing changes. Requires the right to change the version history, which a room manager and  a content creator have. Other callers get 403, including an editor. The call changes data. Do not repeat it.  With `continueVersion=false`, a repeat adds another version only if `version` is 0. With  `continueVersion=true`, each call merges the next revision group, if any, into the group of `version`. If the  body has no `version`, the call returns 400. If the file or the version does not exist, the call returns 404.  If copying the current version exceeds the room or user storage quota, the call returns 402. A file that another  user locked also returns 403. The call does not work for a file in the trash or on a third-party storage.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file whose version history is changed. 
     - parameter changeHistoryRequest: (body) The change to make to the revision group. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileArrayWrapper> 
     */
    open class func changeVersionHistoryWithRequestBuilder(fileId: String, changeHistoryRequest: ChangeHistoryRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/history"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: changeHistoryRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Open a form draft for filling
     
     See also:
     REST API Reference for checkFillFormDraft Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-fill-form-draft/
     - parameter fileId: (path) The identifier of the PDF form to open, as it is returned by a room listing such as  `GET api/2.0/files/{folderId}`. The identifier of an already created draft is accepted here as well.      - parameter checkFillFormDraftRequest: (body) The revision of the form to open and what the caller intends to do with it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkFillFormDraft(fileId: Int, checkFillFormDraftRequest: CheckFillFormDraftRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await checkFillFormDraftWithRequestBuilder(fileId: fileId, checkFillFormDraftRequest: checkFillFormDraftRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Open a form draft for filling
     
     See also:
     REST API Reference for checkFillFormDraft Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-fill-form-draft/
     
     - POST /api/2.0/files/masterform/{fileId}/checkfillformdraft
     - Returns the editor address of a PDF form, or of a personal draft that it creates.  To start filling in a form-filling room, use `PUT api/2.0/files/file/{fileId}/manageformfilling` first.  Requires read access to the form. Other callers get 403. An external link holder can call it without signing  in. Without a sign-in or link key, the call returns 401. With `action` set to `view` or `embedded`, the call  returns the address of the form itself. It does the same for a caller who can edit the form, and before  filling starts. Otherwise, a caller with fill-forms access gets a personal draft. The first such call changes  data. It copies the form to the in-progress folder under the caller's name and clears its new mark. A repeated  call returns the same draft. It creates a new one if the draft is deleted, in Trash, or locked by another user.  Without a sign-in, each call creates a new draft. For an invalid draft, the call returns its address with a  notice to discard it. A draft becomes invalid if the form is deleted or changed, or the caller loses fill-forms  access. The next call on the form then creates a new draft. When the call creates or rejects a draft, the address  ends with a `#message/` notice for the editor. For the full editor configuration, use  `GET api/2.0/files/file/{fileId}/openedit`. The call returns 403 for a form in Trash or in a folder where the  caller cannot fill forms. It also returns 403 for a past revision without history access. The call returns  404 for an unknown file or revision. It returns 400 if the body has no `version`. It returns 415 for a format  the editors cannot open. It returns 402 if the draft exceeds the storage quota.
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
     - parameter fileId: (path) The identifier of the PDF form to open, as it is returned by a room listing such as  `GET api/2.0/files/{folderId}`. The identifier of an already created draft is accepted here as well. 
     - parameter checkFillFormDraftRequest: (body) The revision of the form to open and what the caller intends to do with it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func checkFillFormDraftWithRequestBuilder(fileId: Int, checkFillFormDraftRequest: CheckFillFormDraftRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/files/masterform/{fileId}/checkfillformdraft"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: checkFillFormDraftRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Open a form draft for filling (third-party storage)
     
     See also:
     REST API Reference for checkFillFormDraft Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-fill-form-draft/
     - parameter fileId: (path) The identifier of the PDF form to open, as it is returned by a room listing such as  `GET api/2.0/files/{folderId}`. The identifier of an already created draft is accepted here as well.      - parameter checkFillFormDraftRequest: (body) The revision of the form to open and what the caller intends to do with it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkFillFormDraft(fileId: String, checkFillFormDraftRequest: CheckFillFormDraftRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await checkFillFormDraftWithRequestBuilder(fileId: fileId, checkFillFormDraftRequest: checkFillFormDraftRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Open a form draft for filling (third-party storage)
     
     See also:
     REST API Reference for checkFillFormDraft Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-fill-form-draft/
     
     - POST /api/2.0/files/masterform/{fileId}/checkfillformdraft
     - Returns the editor address of a PDF form, or of a personal draft that it creates.  To start filling in a form-filling room, use `PUT api/2.0/files/file/{fileId}/manageformfilling` first.  Requires read access to the form. Other callers get 403. An external link holder can call it without signing  in. Without a sign-in or link key, the call returns 401. With `action` set to `view` or `embedded`, the call  returns the address of the form itself. It does the same for a caller who can edit the form, and before  filling starts. Otherwise, a caller with fill-forms access gets a personal draft. The first such call changes  data. It copies the form to the in-progress folder under the caller's name and clears its new mark. A repeated  call returns the same draft. It creates a new one if the draft is deleted, in Trash, or locked by another user.  Without a sign-in, each call creates a new draft. For an invalid draft, the call returns its address with a  notice to discard it. A draft becomes invalid if the form is deleted or changed, or the caller loses fill-forms  access. The next call on the form then creates a new draft. When the call creates or rejects a draft, the address  ends with a `#message/` notice for the editor. For the full editor configuration, use  `GET api/2.0/files/file/{fileId}/openedit`. The call returns 403 for a form in Trash or in a folder where the  caller cannot fill forms. It also returns 403 for a past revision without history access. The call returns  404 for an unknown file or revision. It returns 400 if the body has no `version`. It returns 415 for a format  the editors cannot open. It returns 402 if the draft exceeds the storage quota.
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
     - parameter fileId: (path) The identifier of the PDF form to open, as it is returned by a room listing such as  `GET api/2.0/files/{folderId}`. The identifier of an already created draft is accepted here as well. 
     - parameter checkFillFormDraftRequest: (body) The revision of the form to open and what the caller intends to do with it. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func checkFillFormDraftWithRequestBuilder(fileId: String, checkFillFormDraftRequest: CheckFillFormDraftRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/files/masterform/{fileId}/checkfillformdraft"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: checkFillFormDraftRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Copy a file
     
     See also:
     REST API Reference for copyFileAs Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/copy-file-as/
     - parameter fileId: (path) The file to copy.      - parameter copyAsRequest: (body) The title, the destination and the conversion options of the copy. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func copyFileAs(fileId: Int, copyAsRequest: CopyAsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseWrapper {
        return try await copyFileAsWithRequestBuilder(fileId: fileId, copyAsRequest: copyAsRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Copy a file
     
     See also:
     REST API Reference for copyFileAs Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/copy-file-as/
     
     - POST /api/2.0/files/file/{fileId}/copyas
     - Copies a file into a folder under a new title and returns the copy. If the new title has another extension,  the call converts the content. The extension of `destTitle` decides the action. The same extension as the  source copies the content as it is. Another extension makes the document service convert it first. With  `toForm=true`, the call converts a document into a PDF form. Requires read access to the file and the right to  create files in the destination folder. Other callers get 403. The call changes data. Do not repeat it. Each  call adds another copy. If `destFolderId` is neither a number nor a string, the call copies nothing and  returns an empty body. It also returns 403 for an encrypted file, and for a file or a destination in a private  room. If the file or the folder does not exist, the call returns 404. If the copy exceeds the storage quota or  the converted content exceeds the maximum upload size, the call returns 402. If the installation does not  accept the format of the new title, the call returns 415. If the new title is empty and the source has no  extension, the call returns 400. It also returns 400 if `destFolderId` is a number that is not a 32-bit integer.  To copy many items without conversion, use `PUT api/2.0/files/fileops/copy`.  If the destination folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook. Raises the `file.uploaded` webhook as well when the copy is converted to another format.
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
     - parameter fileId: (path) The file to copy. 
     - parameter copyAsRequest: (body) The title, the destination and the conversion options of the copy. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseWrapper> 
     */
    open class func copyFileAsWithRequestBuilder(fileId: Int, copyAsRequest: CopyAsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/copyas"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: copyAsRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Copy a file (third-party storage)
     
     See also:
     REST API Reference for copyFileAs Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/copy-file-as/
     - parameter fileId: (path) The file to copy.      - parameter copyAsRequest: (body) The title, the destination and the conversion options of the copy. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func copyFileAs(fileId: String, copyAsRequest: CopyAsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseWrapper {
        return try await copyFileAsWithRequestBuilder(fileId: fileId, copyAsRequest: copyAsRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Copy a file (third-party storage)
     
     See also:
     REST API Reference for copyFileAs Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/copy-file-as/
     
     - POST /api/2.0/files/file/{fileId}/copyas
     - Copies a file into a folder under a new title and returns the copy. If the new title has another extension,  the call converts the content. The extension of `destTitle` decides the action. The same extension as the  source copies the content as it is. Another extension makes the document service convert it first. With  `toForm=true`, the call converts a document into a PDF form. Requires read access to the file and the right to  create files in the destination folder. Other callers get 403. The call changes data. Do not repeat it. Each  call adds another copy. If `destFolderId` is neither a number nor a string, the call copies nothing and  returns an empty body. It also returns 403 for an encrypted file, and for a file or a destination in a private  room. If the file or the folder does not exist, the call returns 404. If the copy exceeds the storage quota or  the converted content exceeds the maximum upload size, the call returns 402. If the installation does not  accept the format of the new title, the call returns 415. If the new title is empty and the source has no  extension, the call returns 400. It also returns 400 if `destFolderId` is a number that is not a 32-bit integer.  To copy many items without conversion, use `PUT api/2.0/files/fileops/copy`.  If the destination folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook. Raises the `file.uploaded` webhook as well when the copy is converted to another format.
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
     - parameter fileId: (path) The file to copy. 
     - parameter copyAsRequest: (body) The title, the destination and the conversion options of the copy. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseWrapper> 
     */
    open class func copyFileAsWithRequestBuilder(fileId: String, copyAsRequest: CopyAsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/copyas"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: copyAsRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create the editing session
     
     See also:
     REST API Reference for createEditSession Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-edit-session/
     - parameter fileId: (path) The file whose content the session will replace; take the id from a folder listing or from the file itself.      - parameter fileSize: (query) The number of bytes the new content will take. It is checked against the portal limit for chunked uploads  before the session opens, and a session left at 0 takes the whole content in a single part. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ChunkedUploadSessionResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createEditSession(fileId: Int, fileSize: Int64? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ChunkedUploadSessionResultWrapper {
        return try await createEditSessionWithRequestBuilder(fileId: fileId, fileSize: fileSize, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create the editing session
     
     See also:
     REST API Reference for createEditSession Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-edit-session/
     
     - POST /api/2.0/files/file/{fileId}/edit_session
     - Opens a chunked upload session that replaces the content of an existing file. WebDAV apps save over a document  this way. No content is stored yet. Send the parts to `POST api/2.0/files/{folderId}/session/{sessionId}/upload`,  with the folder of the file as `folderId`. Then store the content with  `PUT api/2.0/files/{folderId}/session/{sessionId}/finalize`. The new content replaces the current version and  adds no version. The file also loses its encrypted state and its converted copy. Requires editing access to the  file. Other callers get 403. A guest also gets 403. The call changes data. A repeated call opens another  session. A  `fileSize` of -1 means the size is unknown, as for a WebDAV body without Content-Length. If the file does not  exist, the call returns 404. The call returns 400 if `fileSize` is below -1. It returns 402 if `fileSize` is  over the portal limit for chunked uploads. It also returns 403 if the file is locked, open in the editor, in  the trash, or encrypted.  If the file is in a full Google Drive or OneDrive storage, the call returns 400. This holds for a `fileSize`  of -1 or of `chunkUploadSize` and more. Box, Dropbox and WebDAV storages refuse later, when the file is  stored. The user has to free up space there first.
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
     - parameter fileId: (path) The file whose content the session will replace; take the id from a folder listing or from the file itself. 
     - parameter fileSize: (query) The number of bytes the new content will take. It is checked against the portal limit for chunked uploads  before the session opens, and a session left at 0 takes the whole content in a single part. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ChunkedUploadSessionResultWrapper> 
     */
    open class func createEditSessionWithRequestBuilder(fileId: Int, fileSize: Int64? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ChunkedUploadSessionResultWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/edit_session"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "fileSize": (wrappedValue: fileSize?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ChunkedUploadSessionResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create the editing session (third-party storage)
     
     See also:
     REST API Reference for createEditSession Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-edit-session/
     - parameter fileId: (path) The file whose content the session will replace; take the id from a folder listing or from the file itself.      - parameter fileSize: (query) The number of bytes the new content will take. It is checked against the portal limit for chunked uploads  before the session opens, and a session left at 0 takes the whole content in a single part. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyChunkedUploadSessionResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createEditSession(fileId: String, fileSize: Int64? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyChunkedUploadSessionResultWrapper {
        return try await createEditSessionWithRequestBuilder(fileId: fileId, fileSize: fileSize, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create the editing session (third-party storage)
     
     See also:
     REST API Reference for createEditSession Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-edit-session/
     
     - POST /api/2.0/files/file/{fileId}/edit_session
     - Opens a chunked upload session that replaces the content of an existing file. WebDAV apps save over a document  this way. No content is stored yet. Send the parts to `POST api/2.0/files/{folderId}/session/{sessionId}/upload`,  with the folder of the file as `folderId`. Then store the content with  `PUT api/2.0/files/{folderId}/session/{sessionId}/finalize`. The new content replaces the current version and  adds no version. The file also loses its encrypted state and its converted copy. Requires editing access to the  file. Other callers get 403. A guest also gets 403. The call changes data. A repeated call opens another  session. A  `fileSize` of -1 means the size is unknown, as for a WebDAV body without Content-Length. If the file does not  exist, the call returns 404. The call returns 400 if `fileSize` is below -1. It returns 402 if `fileSize` is  over the portal limit for chunked uploads. It also returns 403 if the file is locked, open in the editor, in  the trash, or encrypted.  If the file is in a full Google Drive or OneDrive storage, the call returns 400. This holds for a `fileSize`  of -1 or of `chunkUploadSize` and more. Box, Dropbox and WebDAV storages refuse later, when the file is  stored. The user has to free up space there first.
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
     - parameter fileId: (path) The file whose content the session will replace; take the id from a folder listing or from the file itself. 
     - parameter fileSize: (query) The number of bytes the new content will take. It is checked against the portal limit for chunked uploads  before the session opens, and a session left at 0 takes the whole content in a single part. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyChunkedUploadSessionResultWrapper> 
     */
    open class func createEditSessionWithRequestBuilder(fileId: String, fileSize: Int64? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyChunkedUploadSessionResultWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/edit_session"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "fileSize": (wrappedValue: fileSize?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyChunkedUploadSessionResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a file
     
     See also:
     REST API Reference for createFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file/
     - parameter folderId: (path) The folder the file is created in.      - parameter createFileRequest: (body) The title of the new file and the source of its content. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFile(folderId: Int, createFileRequest: CreateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await createFileWithRequestBuilder(folderId: folderId, createFileRequest: createFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a file
     
     See also:
     REST API Reference for createFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file/
     
     - POST /api/2.0/files/{folderId}/file
     - Creates a file in a folder and returns the stored file. The extension in `title` decides the format. The call  changes a known text, spreadsheet, or presentation extension to DOCX, XLSX, or PPTX. It adds DOCX to a title  without an extension. It keeps an unknown extension and the few formats that the portal stores as they are. With  `enableExternalExt=true`, the call keeps the extension of `title` in lower case and does not change the format.  If `templateId` is set, the call copies that file, which the caller must be able to read. A numeric `templateId`  is set even when it is 0. Otherwise, `formUrl` copies a template file from the template gallery. Without both,  the call uses the blank template of the format in the caller's language. Requires the right to create files in  the folder. Other callers get 403. The call changes data. Do not repeat it. Each call creates another file. The  call returns 403 in the Rooms root, the archive, and the template sections, even for a DocSpace admin. It also  returns 403 for a missing or unreadable `templateId` file. The server downloads `formUrl` only under the address  the installation trusts for the gallery's files. It must have the same scheme, host, and port. Its path must  lie inside the trusted path. It must have no user info. Its path must end with the extension of the stored  title. Any other address, or one that is too long, returns 400, and the server does not request it. An empty  `formUrl` counts as none. With a `templateId`, `formUrl` is not checked, but one over 2048 characters still  returns 400. A `formId` other than 0 returns 400. Send the address of the template file in `formUrl` instead.  With a `formUrl`, the call returns 404 when the installation trusts no address for the gallery's files. It also returns 404 when the host of the file says it has no such file. A string `templateId` that  matches no third-party file also returns 404. The call returns 502 if the host of the file is unreachable or  takes over 30 seconds. It also returns 502 if the host answers with another error or a redirect. The server does  not follow redirects. A file over 50 MB also returns 502. A PDF without  a PDF header in its first 1024 bytes also returns 502. A DOCX, XLSX, or PPTX without a ZIP signature also  returns 502. A failed creation can make up to 3 attempts to get the file. The server counts download requests  per host over 30 seconds. A request fails if it times out or fails before a valid answer. An error status of a  template file is not a failure. The server stops asking that host for 30 seconds after a failed request. This happens when at  least half of 5 or more requests failed. Meanwhile, requests to that host fail immediately, and the call  returns 502. This holds for all portals of the server process. The gallery availability check can still return  `true` then. If the new file exceeds the storage quota, the call returns 402. The call returns 400 if `title` is  missing, empty, or too long. It also returns 400 if `templateId` is a number that is not a 32-bit integer. A  folder id of 0 means My documents of the caller. A guest without My documents gets 404 for it. To create the  file in your own section, use `POST api/2.0/files/@my/file`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook.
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
     - parameter folderId: (path) The folder the file is created in. 
     - parameter createFileRequest: (body) The title of the new file and the source of its content. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func createFileWithRequestBuilder(folderId: Int, createFileRequest: CreateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/file"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a file (third-party storage)
     
     See also:
     REST API Reference for createFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file/
     - parameter folderId: (path) The folder the file is created in.      - parameter createFileRequest: (body) The title of the new file and the source of its content. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFile(folderId: String, createFileRequest: CreateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await createFileWithRequestBuilder(folderId: folderId, createFileRequest: createFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a file (third-party storage)
     
     See also:
     REST API Reference for createFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file/
     
     - POST /api/2.0/files/{folderId}/file
     - Creates a file in a folder and returns the stored file. The extension in `title` decides the format. The call  changes a known text, spreadsheet, or presentation extension to DOCX, XLSX, or PPTX. It adds DOCX to a title  without an extension. It keeps an unknown extension and the few formats that the portal stores as they are. With  `enableExternalExt=true`, the call keeps the extension of `title` in lower case and does not change the format.  If `templateId` is set, the call copies that file, which the caller must be able to read. A numeric `templateId`  is set even when it is 0. Otherwise, `formUrl` copies a template file from the template gallery. Without both,  the call uses the blank template of the format in the caller's language. Requires the right to create files in  the folder. Other callers get 403. The call changes data. Do not repeat it. Each call creates another file. The  call returns 403 in the Rooms root, the archive, and the template sections, even for a DocSpace admin. It also  returns 403 for a missing or unreadable `templateId` file. The server downloads `formUrl` only under the address  the installation trusts for the gallery's files. It must have the same scheme, host, and port. Its path must  lie inside the trusted path. It must have no user info. Its path must end with the extension of the stored  title. Any other address, or one that is too long, returns 400, and the server does not request it. An empty  `formUrl` counts as none. With a `templateId`, `formUrl` is not checked, but one over 2048 characters still  returns 400. A `formId` other than 0 returns 400. Send the address of the template file in `formUrl` instead.  With a `formUrl`, the call returns 404 when the installation trusts no address for the gallery's files. It also returns 404 when the host of the file says it has no such file. A string `templateId` that  matches no third-party file also returns 404. The call returns 502 if the host of the file is unreachable or  takes over 30 seconds. It also returns 502 if the host answers with another error or a redirect. The server does  not follow redirects. A file over 50 MB also returns 502. A PDF without  a PDF header in its first 1024 bytes also returns 502. A DOCX, XLSX, or PPTX without a ZIP signature also  returns 502. A failed creation can make up to 3 attempts to get the file. The server counts download requests  per host over 30 seconds. A request fails if it times out or fails before a valid answer. An error status of a  template file is not a failure. The server stops asking that host for 30 seconds after a failed request. This happens when at  least half of 5 or more requests failed. Meanwhile, requests to that host fail immediately, and the call  returns 502. This holds for all portals of the server process. The gallery availability check can still return  `true` then. If the new file exceeds the storage quota, the call returns 402. The call returns 400 if `title` is  missing, empty, or too long. It also returns 400 if `templateId` is a number that is not a 32-bit integer. A  folder id of 0 means My documents of the caller. A guest without My documents gets 404 for it. To create the  file in your own section, use `POST api/2.0/files/@my/file`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook.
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
     - parameter folderId: (path) The folder the file is created in. 
     - parameter createFileRequest: (body) The title of the new file and the source of its content. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func createFileWithRequestBuilder(folderId: String, createFileRequest: CreateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/file"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a file in My documents
     
     See also:
     REST API Reference for createFileInMyDocuments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file-in-my-documents/
     - parameter createFileRequest: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFileInMyDocuments(createFileRequest: CreateFileRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await createFileInMyDocumentsWithRequestBuilder(createFileRequest: createFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a file in My documents
     
     See also:
     REST API Reference for createFileInMyDocuments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file-in-my-documents/
     
     - POST /api/2.0/files/@my/file
     - Creates a file in the My documents section of the caller and returns it. The extension in the title sets the  format. The portal changes a known text, spreadsheet, or presentation extension to DOCX, XLSX, or PPTX. A title  without an extension gets DOCX. The portal keeps an unknown extension and a few other formats. If  `enableExternalExt` is true, the portal keeps the extension of the title in lower case. If `templateId` is set,  the portal copies that file and ignores `formUrl`. A numeric `templateId` is set even when it is 0. Otherwise, a  `formUrl` makes the portal copy that template file from the template gallery. If neither is set, the portal  uses its blank template for the format and the language of the caller. If there is no such template, or  `enableExternalExt` is true, the file is empty. Any signed-in user can call it, except a guest. A guest who has  My documents gets 403. A guest without it gets 404. The call changes data. Do not repeat it. Each call creates  another file. The returned title shows the extension that the portal stored. To create a file in a room or  another folder, use `POST api/2.0/files/{folderId}/file`. The call returns 400 if `title` is missing, empty, or  too long. A `templateId` number that is not a 32-bit integer also returns 400. The portal downloads `formUrl`  only under the address the installation trusts for the gallery's files. It must have the same scheme, host, and  port. Its path must lie inside the trusted path. It must have no user info. Its path must end with the extension  of the stored title. Any other address, or one that is too long, returns 400, and the portal does not request it.  An empty `formUrl` counts as none. With a `templateId`, `formUrl` is not checked, but one over 2048 characters  still returns 400. A `formId` other than 0 returns 400. Send the address of the template file in `formUrl`  instead. It returns 402 if the file does not fit into a storage quota. It returns 403  if the `templateId` file does not exist or the caller cannot read it. A `formUrl` returns 404 when the  installation trusts no address for the gallery's files. It also returns 404 when the host of the file says it  has no such file. If a string `templateId` is not a file of a connected third-party storage, the call also returns  404. The call returns 502 if the host of the file is unreachable or takes over 30 seconds. It also returns 502  if the host answers with another error or a redirect. The portal does not follow redirects. A file over 50 MB also returns 502. A PDF without a PDF header in its first 1024 bytes also returns 502.  A DOCX, XLSX, or PPTX without a ZIP signature also returns 502. A failed creation can make up to 3 attempts to  get the file. The server counts download requests per host over 30 seconds. A request fails if it times out or  fails before a valid answer. An error status of a template file is not a failure. The server stops asking that host for 30  seconds after a failed request. This happens when at least half of 5 or more requests failed. Meanwhile,  requests to that host fail immediately, and the call returns 502. This holds for all portals of the server  process. The gallery availability check can still return `true` then.  Raises the `file.created` webhook.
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
     - parameter createFileRequest: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func createFileInMyDocumentsWithRequestBuilder(createFileRequest: CreateFileRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        let localVariablePath = "/api/2.0/files/@my/file"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create the file primary external link
     
     See also:
     REST API Reference for createFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file-primary-external-link/
     - parameter id: (path) The file the link points at.      - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFilePrimaryExternalLink(id: Int, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await createFilePrimaryExternalLinkWithRequestBuilder(id: id, fileLinkRequest: fileLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create the file primary external link
     
     See also:
     REST API Reference for createFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file-primary-external-link/
     
     - POST /api/2.0/files/file/{id}/link
     - Returns the primary external link of a file, and creates it if the file has none. The body sets only a new link: its  rights, lifetime, password, download restriction, and sign-in requirement. In a personal section, a link without  `expirationDate` never expires. A new link to a PDF allows filling, except in a public room, where it is read-only.  For a form in a form-filling room, the call returns the link of the room. Requires the right to share the file,  except in a private room. Other callers get 403. The call changes data only when it creates the link. You can repeat  it. Later calls return the existing link and ignore the body. If the primary link was revoked, the call creates a  new one with a new ID. Until then, `GET api/2.0/files/file/{id}/link` returns 404. The call returns 403 if links to  this file cannot have this access level, or the link limit is reached. It also returns 403 if the portal allows  external links only in public rooms. It returns 400 if the password does not meet the password policy or  `expirationDate` is over 10 years ahead. If no file has this id, the call returns 404. The address is in  `sharedTo.shareLink`. To change the link, use `PUT api/2.0/files/file/{id}/links`. On an item of a private room, a  link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. It may also carry `linkSecretWraps`, the  link's secret wrapped for the room owner and room managers. Such a link reads only and takes `passwordRequired`  instead of `password`. A new link without `passwordRequired` asks for a password. Only a file link with  `expirationDate` may set `passwordRequired` to false. On other items, the call ignores `passwordRequired`,  `linkSecretWraps`, and the key fields. A visitor opens such a link only with its proof, through `POST  api/2.0/files/share/{key}/password`. In a private room, only the room owner and room managers create links. Other  callers get 403. Such a link without key fields also returns 403. One with other access or with `denyDownload` also  returns 403. It also returns 403 if `passwordRequired` is false on any other link. Such links are closed while the  portal setting for them or the encrypted rooms app is off. An archived room and a Virtual Data Room that restricts  downloading also close them. Then the call returns 403. It returns 400 if `linkPublicKey` or `linkProofHash` is not  base64 of 32 bytes. An empty or too long `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A  wrap in `linkSecretWraps` for anybody but the room owner and room managers also returns 400.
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
     - parameter id: (path) The file the link points at. 
     - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func createFilePrimaryExternalLinkWithRequestBuilder(id: Int, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/link"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: fileLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create the file primary external link (third-party storage)
     
     See also:
     REST API Reference for createFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file-primary-external-link/
     - parameter id: (path) The file the link points at.      - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFilePrimaryExternalLink(id: String, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await createFilePrimaryExternalLinkWithRequestBuilder(id: id, fileLinkRequest: fileLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create the file primary external link (third-party storage)
     
     See also:
     REST API Reference for createFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-file-primary-external-link/
     
     - POST /api/2.0/files/file/{id}/link
     - Returns the primary external link of a file, and creates it if the file has none. The body sets only a new link: its  rights, lifetime, password, download restriction, and sign-in requirement. In a personal section, a link without  `expirationDate` never expires. A new link to a PDF allows filling, except in a public room, where it is read-only.  For a form in a form-filling room, the call returns the link of the room. Requires the right to share the file,  except in a private room. Other callers get 403. The call changes data only when it creates the link. You can repeat  it. Later calls return the existing link and ignore the body. If the primary link was revoked, the call creates a  new one with a new ID. Until then, `GET api/2.0/files/file/{id}/link` returns 404. The call returns 403 if links to  this file cannot have this access level, or the link limit is reached. It also returns 403 if the portal allows  external links only in public rooms. It returns 400 if the password does not meet the password policy or  `expirationDate` is over 10 years ahead. If no file has this id, the call returns 404. The address is in  `sharedTo.shareLink`. To change the link, use `PUT api/2.0/files/file/{id}/links`. On an item of a private room, a  link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. It may also carry `linkSecretWraps`, the  link's secret wrapped for the room owner and room managers. Such a link reads only and takes `passwordRequired`  instead of `password`. A new link without `passwordRequired` asks for a password. Only a file link with  `expirationDate` may set `passwordRequired` to false. On other items, the call ignores `passwordRequired`,  `linkSecretWraps`, and the key fields. A visitor opens such a link only with its proof, through `POST  api/2.0/files/share/{key}/password`. In a private room, only the room owner and room managers create links. Other  callers get 403. Such a link without key fields also returns 403. One with other access or with `denyDownload` also  returns 403. It also returns 403 if `passwordRequired` is false on any other link. Such links are closed while the  portal setting for them or the encrypted rooms app is off. An archived room and a Virtual Data Room that restricts  downloading also close them. Then the call returns 403. It returns 400 if `linkPublicKey` or `linkProofHash` is not  base64 of 32 bytes. An empty or too long `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A  wrap in `linkSecretWraps` for anybody but the room owner and room managers also returns 400.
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
     - parameter id: (path) The file the link points at. 
     - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func createFilePrimaryExternalLinkWithRequestBuilder(id: String, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/link"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: fileLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create an HTML file
     
     See also:
     REST API Reference for createHtmlFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-html-file/
     - parameter folderId: (path) The folder the file is created in.      - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createHtmlFile(folderId: Int, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await createHtmlFileWithRequestBuilder(folderId: folderId, createTextOrHtmlFileRequest: createTextOrHtmlFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create an HTML file
     
     See also:
     REST API Reference for createHtmlFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-html-file/
     
     - POST /api/2.0/files/{folderId}/html
     - Creates an HTML file in a folder from `content`, or saves it as a new version of a file. It returns the stored  file. The call adds `.html` to the title if the title does not end with it. The parameter `createNewIfExist`  works the opposite way to its name. With `true`, the call updates the file with this title and adds a version  to its history. With `false`, the default, each call creates another file with a unique title, such as  `Notes (1).html`. The call never updates a file that is locked, encrypted, in the trash, or open for editing.  It also never updates a file that the caller cannot edit. In these cases, it creates a new file instead.  Requires the right to create files in the folder. Other callers get 403. The call changes data. Do not repeat  it. Each call adds a file or a version. If the folder does not exist, the call returns 404. If the content  exceeds the maximum upload size or the storage quota, the call returns 402. If `content` is missing, the call  returns 400. To create the file in your own section, use `POST api/2.0/files/@my/html`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder the file is created in. 
     - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func createHtmlFileWithRequestBuilder(folderId: Int, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/html"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createTextOrHtmlFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create an HTML file (third-party storage)
     
     See also:
     REST API Reference for createHtmlFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-html-file/
     - parameter folderId: (path) The folder the file is created in.      - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createHtmlFile(folderId: String, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await createHtmlFileWithRequestBuilder(folderId: folderId, createTextOrHtmlFileRequest: createTextOrHtmlFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create an HTML file (third-party storage)
     
     See also:
     REST API Reference for createHtmlFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-html-file/
     
     - POST /api/2.0/files/{folderId}/html
     - Creates an HTML file in a folder from `content`, or saves it as a new version of a file. It returns the stored  file. The call adds `.html` to the title if the title does not end with it. The parameter `createNewIfExist`  works the opposite way to its name. With `true`, the call updates the file with this title and adds a version  to its history. With `false`, the default, each call creates another file with a unique title, such as  `Notes (1).html`. The call never updates a file that is locked, encrypted, in the trash, or open for editing.  It also never updates a file that the caller cannot edit. In these cases, it creates a new file instead.  Requires the right to create files in the folder. Other callers get 403. The call changes data. Do not repeat  it. Each call adds a file or a version. If the folder does not exist, the call returns 404. If the content  exceeds the maximum upload size or the storage quota, the call returns 402. If `content` is missing, the call  returns 400. To create the file in your own section, use `POST api/2.0/files/@my/html`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder the file is created in. 
     - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func createHtmlFileWithRequestBuilder(folderId: String, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/html"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createTextOrHtmlFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create an HTML file in My documents
     
     See also:
     REST API Reference for createHtmlFileInMyDocuments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-html-file-in-my-documents/
     - parameter createTextOrHtmlFileRequest: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createHtmlFileInMyDocuments(createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await createHtmlFileInMyDocumentsWithRequestBuilder(createTextOrHtmlFileRequest: createTextOrHtmlFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create an HTML file in My documents
     
     See also:
     REST API Reference for createHtmlFileInMyDocuments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-html-file-in-my-documents/
     
     - POST /api/2.0/files/@my/html
     - Creates an HTML file in the My documents section of the caller, or updates one with the same title. The call  saves `content` as the file content and returns the file. The portal adds `.html` to a title without it. If  `createNewIfExist` is true, the portal adds a version to the file with this title. If there is no such file,  it creates one. If `createNewIfExist` is false, the default, the portal creates another file with a unique  title, such as `Notes (1).html`. The portal does not update a file that is locked, open for editing, or  encrypted. It creates another file with the same title instead. Any signed-in user can call it, except a  guest. A guest who has My documents gets 403. Other guests get 404. The call changes data. A repeat with  `createNewIfExist` true adds a version. A repeat with false adds a numbered copy. To create the file in a room  or another folder, use `POST api/2.0/files/{folderId}/html`. The call returns 400 if `title` or `content` is  missing, or if `title` is blank or too long. It returns 402 if the content is too large for an upload or for a  storage quota.  Raises the `file.created` webhook for a new file and for a new version of an existing file.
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
     - parameter createTextOrHtmlFileRequest: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func createHtmlFileInMyDocumentsWithRequestBuilder(createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        let localVariablePath = "/api/2.0/files/@my/html"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createTextOrHtmlFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a text file
     
     See also:
     REST API Reference for createTextFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-text-file/
     - parameter folderId: (path) The folder the file is created in.      - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createTextFile(folderId: Int, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await createTextFileWithRequestBuilder(folderId: folderId, createTextOrHtmlFileRequest: createTextOrHtmlFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a text file
     
     See also:
     REST API Reference for createTextFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-text-file/
     
     - POST /api/2.0/files/{folderId}/text
     - Creates a text file in a folder from `content`, or saves it as a new version of a file. It returns the stored  file. The call adds `.txt` to the title, or `.html` if the content has something like an HTML tag. It adds no  extension if the title already ends with it. The parameter `createNewIfExist` works the opposite way to its  name. With `true`, the call updates the file with this title and adds a version to its history. With `false`,  the default, each call creates another file with a unique title, such as `Notes (1).txt`. The call never  updates a file that is locked, encrypted, in the trash, or open for editing. It also never updates a file that  the caller cannot edit. In these cases, it creates a new file instead. Requires the right to create files in  the folder. Other callers get 403. The call changes data. Do not repeat it. Each call adds a file or a  version. If the folder does not exist, the call returns 404. If the content exceeds the maximum upload size or  the storage quota, the call returns 402. If `content` is missing, the call returns 400. To create the file in  your own section, use `POST api/2.0/files/@my/text`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder the file is created in. 
     - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func createTextFileWithRequestBuilder(folderId: Int, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/text"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createTextOrHtmlFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a text file (third-party storage)
     
     See also:
     REST API Reference for createTextFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-text-file/
     - parameter folderId: (path) The folder the file is created in.      - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createTextFile(folderId: String, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await createTextFileWithRequestBuilder(folderId: folderId, createTextOrHtmlFileRequest: createTextOrHtmlFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a text file (third-party storage)
     
     See also:
     REST API Reference for createTextFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-text-file/
     
     - POST /api/2.0/files/{folderId}/text
     - Creates a text file in a folder from `content`, or saves it as a new version of a file. It returns the stored  file. The call adds `.txt` to the title, or `.html` if the content has something like an HTML tag. It adds no  extension if the title already ends with it. The parameter `createNewIfExist` works the opposite way to its  name. With `true`, the call updates the file with this title and adds a version to its history. With `false`,  the default, each call creates another file with a unique title, such as `Notes (1).txt`. The call never  updates a file that is locked, encrypted, in the trash, or open for editing. It also never updates a file that  the caller cannot edit. In these cases, it creates a new file instead. Requires the right to create files in  the folder. Other callers get 403. The call changes data. Do not repeat it. Each call adds a file or a  version. If the folder does not exist, the call returns 404. If the content exceeds the maximum upload size or  the storage quota, the call returns 402. If `content` is missing, the call returns 400. To create the file in  your own section, use `POST api/2.0/files/@my/text`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` webhook for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder the file is created in. 
     - parameter createTextOrHtmlFileRequest: (body) The title, the content and the collision behaviour of the new file. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func createTextFileWithRequestBuilder(folderId: String, createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/text"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createTextOrHtmlFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a text file in My documents
     
     See also:
     REST API Reference for createTextFileInMyDocuments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-text-file-in-my-documents/
     - parameter createTextOrHtmlFileRequest: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createTextFileInMyDocuments(createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await createTextFileInMyDocumentsWithRequestBuilder(createTextOrHtmlFileRequest: createTextOrHtmlFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a text file in My documents
     
     See also:
     REST API Reference for createTextFileInMyDocuments Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-text-file-in-my-documents/
     
     - POST /api/2.0/files/@my/text
     - Creates a text file in the My documents section of the caller, or updates one with the same title. The call  saves `content` as the file content and returns the file. The portal uses the `.txt` extension. If `content`  has a tag with attributes, it uses `.html` instead. A tag without a space inside, such as a bare `p` tag, does  not count. The portal adds the extension to a title without it. If `createNewIfExist` is true, the portal adds  a version to the file with this title. If there is no such file, it creates one. If `createNewIfExist` is  false, the default, the portal creates another file with a unique title, such as `Notes (1).txt`. The portal  does not update a file that is locked, open for editing, or encrypted. It creates another file with the same  title instead. Any signed-in user can call it, except a guest. A guest who has My documents gets 403. Other  guests get 404. The call changes data. A repeat with `createNewIfExist` true adds a version. A repeat with  false adds a numbered copy. To create the file in a room or another folder, use  `POST api/2.0/files/{folderId}/text`. The call returns 400 if `title` or `content` is missing, or if `title`  is blank or too long. It returns 402 if the content is too large for an upload or for a storage quota.  Raises the `file.created` webhook for a new file and for a new version of an existing file.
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
     - parameter createTextOrHtmlFileRequest: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func createTextFileInMyDocumentsWithRequestBuilder(createTextOrHtmlFileRequest: CreateTextOrHtmlFileRequest? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        let localVariablePath = "/api/2.0/files/@my/text"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createTextOrHtmlFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Queue file thumbnails
     
     See also:
     REST API Reference for createThumbnails Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-thumbnails/
     - parameter baseBatchRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ObjectArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createThumbnails(baseBatchRequestDto: BaseBatchRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ObjectArrayWrapper {
        return try await createThumbnailsWithRequestBuilder(baseBatchRequestDto: baseBatchRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Queue file thumbnails
     
     See also:
     REST API Reference for createThumbnails Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-thumbnails/
     
     - POST /api/2.0/files/thumbnails
     - Starts building preview thumbnails for the files in `fileIds`. The call reads only `fileIds` from the body. It  returns these ids unchanged, and an empty list without them. This answer does not confirm that the portal  queued anything. The portal writes a failure to queue the work to its log and does not report it. The portal  does not build thumbnails for files of a third-party storage. The call does not check access to the files. Any  signed-in user can call it. Anyone with an external share link can call it without signing in. Other callers  get 401. The call queues work. You can repeat it. The response has no thumbnails. To get one, poll  `GET api/2.0/files/file/{fileId}` until `thumbnailStatus` shows that the thumbnail is created. Then read  `thumbnailUrl`.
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
     - parameter baseBatchRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ObjectArrayWrapper> 
     */
    open class func createThumbnailsWithRequestBuilder(baseBatchRequestDto: BaseBatchRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ObjectArrayWrapper> {
        let localVariablePath = "/api/2.0/files/thumbnails"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: baseBatchRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ObjectArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a file
     
     See also:
     REST API Reference for deleteFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-file/
     - parameter fileId: (path) The file to delete.      - parameter deleteFileRequest: (body) When and how the file is deleted.      - parameter returnSingleOperation: (query) Which operations the answer carries: `true` returns the operation this call started and nothing else, `false`  returns every operation of the same kind that the caller has running or unread. When nothing was queued, which  happens for an empty selection, `true` falls back to the full list. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteFile(fileId: Int, deleteFileRequest: DeleteFileRequest, returnSingleOperation: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationArrayWrapper {
        return try await deleteFileWithRequestBuilder(fileId: fileId, deleteFileRequest: deleteFileRequest, returnSingleOperation: returnSingleOperation, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a file
     
     See also:
     REST API Reference for deleteFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-file/
     
     - DELETE /api/2.0/files/file/{fileId}
     - Queues the deletion of a file. It returns the file operations of the caller, including this one. By default,  the call moves the file to the trash, where you can restore it. With `immediately=true`, the call deletes the  file for good. It always deletes for good a file in the trash, an encrypted file, or a third-party file.  Requires the right to delete the file. Other callers get 403, including an editor. A room manager has this  right, and a content creator has it for their own files. The call queues work. Do not repeat it. A repeat  after the move to the trash deletes the file for good. The file may still be there when the response arrives.  Repeat `GET api/2.0/files/fileops` until the operation has `finished` set to true. Then read its `error` to  learn if the deletion failed. With `deleteAfter=true`,  `GET api/2.0/files/fileops` stops listing the operation when it ends. So you cannot read its result. With  `returnSingleOperation=true`, the call returns only this deletion. If the file is locked by another user or  open for editing, the call returns 403. If no file has this id, the call returns 404. To delete several items,  use `PUT api/2.0/files/fileops/delete`.  Raises the `file.trashed` webhook once the queued operation moves the file to the trash. Raises the `file.deleted` webhook instead when the file is deleted for good, not moved to the trash.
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
     - parameter fileId: (path) The file to delete. 
     - parameter deleteFileRequest: (body) When and how the file is deleted. 
     - parameter returnSingleOperation: (query) Which operations the answer carries: `true` returns the operation this call started and nothing else, `false`  returns every operation of the same kind that the caller has running or unread. When nothing was queued, which  happens for an empty selection, `true` falls back to the full list. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationArrayWrapper> 
     */
    open class func deleteFileWithRequestBuilder(fileId: Int, deleteFileRequest: DeleteFileRequest, returnSingleOperation: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deleteFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "returnSingleOperation": (wrappedValue: returnSingleOperation?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a file (third-party storage)
     
     See also:
     REST API Reference for deleteFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-file/
     - parameter fileId: (path) The file to delete.      - parameter deleteFileRequest: (body) When and how the file is deleted.      - parameter returnSingleOperation: (query) Which operations the answer carries: `true` returns the operation this call started and nothing else, `false`  returns every operation of the same kind that the caller has running or unread. When nothing was queued, which  happens for an empty selection, `true` falls back to the full list. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteFile(fileId: String, deleteFileRequest: DeleteFileRequest, returnSingleOperation: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationArrayWrapper {
        return try await deleteFileWithRequestBuilder(fileId: fileId, deleteFileRequest: deleteFileRequest, returnSingleOperation: returnSingleOperation, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a file (third-party storage)
     
     See also:
     REST API Reference for deleteFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-file/
     
     - DELETE /api/2.0/files/file/{fileId}
     - Queues the deletion of a file. It returns the file operations of the caller, including this one. By default,  the call moves the file to the trash, where you can restore it. With `immediately=true`, the call deletes the  file for good. It always deletes for good a file in the trash, an encrypted file, or a third-party file.  Requires the right to delete the file. Other callers get 403, including an editor. A room manager has this  right, and a content creator has it for their own files. The call queues work. Do not repeat it. A repeat  after the move to the trash deletes the file for good. The file may still be there when the response arrives.  Repeat `GET api/2.0/files/fileops` until the operation has `finished` set to true. Then read its `error` to  learn if the deletion failed. With `deleteAfter=true`,  `GET api/2.0/files/fileops` stops listing the operation when it ends. So you cannot read its result. With  `returnSingleOperation=true`, the call returns only this deletion. If the file is locked by another user or  open for editing, the call returns 403. If no file has this id, the call returns 404. To delete several items,  use `PUT api/2.0/files/fileops/delete`.  Raises the `file.trashed` webhook once the queued operation moves the file to the trash. Raises the `file.deleted` webhook instead when the file is deleted for good, not moved to the trash.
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
     - parameter fileId: (path) The file to delete. 
     - parameter deleteFileRequest: (body) When and how the file is deleted. 
     - parameter returnSingleOperation: (query) Which operations the answer carries: `true` returns the operation this call started and nothing else, `false`  returns every operation of the same kind that the caller has running or unread. When nothing was queued, which  happens for an empty selection, `true` falls back to the full list. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationArrayWrapper> 
     */
    open class func deleteFileWithRequestBuilder(fileId: String, deleteFileRequest: DeleteFileRequest, returnSingleOperation: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deleteFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "returnSingleOperation": (wrappedValue: returnSingleOperation?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete recent files
     
     See also:
     REST API Reference for deleteRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-recent/
     - parameter baseBatchRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteRecent(baseBatchRequestDto: BaseBatchRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteRecentWithRequestBuilder(baseBatchRequestDto: baseBatchRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete recent files
     
     See also:
     REST API Reference for deleteRecent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-recent/
     
     - DELETE /api/2.0/files/recent
     - Deletes files from the Recent section of the calling account, which `GET api/2.0/files/recent` returns. The  files themselves and the sections of other users stay unchanged. Any signed-in user can call it. The call does  not check access, so you can delete a file that you can no longer read. Folder ids change nothing. If a  third-party storage no longer has the file, its entry stays. The call changes data. You can repeat it with the  same body. It returns an empty body and does not report what it deleted. The portal adds an entry again when  the caller opens the file or calls `POST api/2.0/files/file/{fileId}/recent`. The call reads only `fileIds`  and `folderIds` from the body. To hide the whole section, use `PUT api/2.0/files/displayrecent`. A numeric id  that is not a 32-bit integer returns 400. If a string id points to a storage account that is not connected,  the call also returns 400. If it names an unknown storage type, the call returns 404.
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
     - parameter baseBatchRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteRecentWithRequestBuilder(baseBatchRequestDto: BaseBatchRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/files/recent"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: baseBatchRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete template files
     
     See also:
     REST API Reference for deleteTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-templates/
     - parameter deleteTemplateFilesRequestDto: (body) The files to take off the template list, by id; this array is the whole request body. Only a file stored in  the portal itself can be a template, which is why an id here is always numeric. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteTemplates(deleteTemplateFilesRequestDto: [Int]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await deleteTemplatesWithRequestBuilder(deleteTemplateFilesRequestDto: deleteTemplateFilesRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete template files
     
     See also:
     REST API Reference for deleteTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-templates/
     
     - DELETE /api/2.0/files/templates
     - Deletes files from the personal template list of the calling account. The files themselves stay unchanged.  Any signed-in user can call it, except a guest. A guest gets 403. The call skips files without read access.  The call changes data. You can repeat it with the same body. It returns `true` even when it deletes nothing.  The body is a bare JSON array of file ids. The call returns 400 if the body is not such an array. To add files  to the list, use `POST api/2.0/files/templates`. That call takes an object with `fileIds`, not a bare array.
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
     - parameter deleteTemplateFilesRequestDto: (body) The files to take off the template list, by id; this array is the whole request body. Only a file stored in  the portal itself can be a template, which is why an id here is always numeric. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func deleteTemplatesWithRequestBuilder(deleteTemplateFilesRequestDto: [Int]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/templates"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deleteTemplateFilesRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Generate a form answers report
     
     See also:
     REST API Reference for generateXlsx Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/generate-xlsx/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: XlsxReportResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func generateXlsx(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> XlsxReportResponseWrapper {
        return try await generateXlsxWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Generate a form answers report
     
     See also:
     REST API Reference for generateXlsx Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/generate-xlsx/
     
     - POST /api/2.0/files/file/{fileId}/xlsx
     - Queues a spreadsheet with all answers to a PDF form in a form-filling room. It returns the  task, the original form, and whether the report file is new. Pass the id of the original form, or of an XLSX  or CSV result file in the Complete folder. For a result file, the portal finds the form behind it. Before this  call, start filling the form with `PUT api/2.0/files/file/{fileId}/startfilling`. The form must still be in  the room that started it. Requires a DocSpace admin, or the room role room manager or content creator. Other  callers get 403. It also returns 403 if form filling has not started or the room is not a form-filling room.  The call changes data and queues work. A repeated call during a run returns that run. After the run, a repeated  call rebuilds the spreadsheet in the same file. If that file was deleted or moved, the call creates a new one.  Then `isNewFile` is true. The spreadsheet is not ready when the response arrives. To track it, poll  `GET api/2.0/files/file/{fileId}/xlsx` with the id of the original form. When the task completes, take the file  from the task. If the file or the form behind a result file does not exist, the call returns 404.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<XlsxReportResponseWrapper> 
     */
    open class func generateXlsxWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<XlsxReportResponseWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/xlsx"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<XlsxReportResponseWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get form roles
     
     See also:
     REST API Reference for getAllFormRoles Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-form-roles/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FormRoleArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAllFormRoles(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FormRoleArrayWrapper {
        return try await getAllFormRolesWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get form roles
     
     See also:
     REST API Reference for getAllFormRoles Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-form-roles/
     
     - GET /api/2.0/files/file/{fileId}/formroles
     - Returns the roles of a PDF form with the state of each. The roles of earlier turns are complete, and the roles  of later turns are waiting. The role of the current turn is yours to fill, or in progress if its user opened  the form. After a stop, the role where the filling stopped shows as stopped. A form whose filling never  started returns an empty list. Requires read access to the form. Other callers get 403. The call is read-only.  The file must be a PDF form or a filled copy of one, and another file returns 403. If no file has this id, the  call returns 404. To assign the roles, use `POST api/2.0/files/file/{fileId}/formrolemapping`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FormRoleArrayWrapper> 
     */
    open class func getAllFormRolesWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FormRoleArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/formroles"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FormRoleArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get form roles (third-party storage)
     
     See also:
     REST API Reference for getAllFormRoles Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-form-roles/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FormRoleArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAllFormRoles(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FormRoleArrayWrapper {
        return try await getAllFormRolesWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get form roles (third-party storage)
     
     See also:
     REST API Reference for getAllFormRoles Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-all-form-roles/
     
     - GET /api/2.0/files/file/{fileId}/formroles
     - Returns the roles of a PDF form with the state of each. The roles of earlier turns are complete, and the roles  of later turns are waiting. The role of the current turn is yours to fill, or in progress if its user opened  the form. After a stop, the role where the filling stopped shows as stopped. A form whose filling never  started returns an empty list. Requires read access to the form. Other callers get 403. The call is read-only.  The file must be a PDF form or a filled copy of one, and another file returns 403. If no file has this id, the  call returns 404. To assign the roles, use `POST api/2.0/files/file/{fileId}/formrolemapping`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FormRoleArrayWrapper> 
     */
    open class func getAllFormRolesWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FormRoleArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/formroles"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FormRoleArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get changes URL
     
     See also:
     REST API Reference for getEditDiffUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-diff-url/
     - parameter fileId: (path) The file whose changes are read.      - parameter version: (query) The version to show the changes of, as reported by `GET api/2.0/files/file/{fileId}/edit/history`; 0 means the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EditHistoryDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEditDiffUrl(fileId: Int, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EditHistoryDataWrapper {
        return try await getEditDiffUrlWithRequestBuilder(fileId: fileId, version: version, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get changes URL
     
     See also:
     REST API Reference for getEditDiffUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-diff-url/
     
     - GET /api/2.0/files/file/{fileId}/edit/diff
     - Returns what an editor needs to show the changes of one file version. It holds the address, key, and format of  the version, and the same for the version before it. It also holds the address of the changes and a token that  signs the answer for the document service. A `version` of 0 means the current version. Requires the right to  read the file history, which editing access gives. Other callers get 403, including read-only and commenting  access. An anonymous caller and a file in a third-party storage also get 403. The call is read-only. The  fields `changesUrl` and `previous` are set only if the portal stored the changes of the version. An editing  session stores them, and an uploaded version has none. If there is no earlier version, `previous` points to a  blank template. The addresses carry their own time-limited keys. If the file or the version does not exist,  the call returns 404. To list the versions, use `GET api/2.0/files/file/{fileId}/edit/history`.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file whose changes are read. 
     - parameter version: (query) The version to show the changes of, as reported by `GET api/2.0/files/file/{fileId}/edit/history`; 0 means the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EditHistoryDataWrapper> 
     */
    open class func getEditDiffUrlWithRequestBuilder(fileId: Int, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EditHistoryDataWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/edit/diff"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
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

        let localVariableRequestBuilder: RequestBuilder<EditHistoryDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get changes URL (third-party storage)
     
     See also:
     REST API Reference for getEditDiffUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-diff-url/
     - parameter fileId: (path) The file whose changes are read.      - parameter version: (query) The version to show the changes of, as reported by `GET api/2.0/files/file/{fileId}/edit/history`; 0 means the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EditHistoryDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEditDiffUrl(fileId: String, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EditHistoryDataWrapper {
        return try await getEditDiffUrlWithRequestBuilder(fileId: fileId, version: version, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get changes URL (third-party storage)
     
     See also:
     REST API Reference for getEditDiffUrl Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-diff-url/
     
     - GET /api/2.0/files/file/{fileId}/edit/diff
     - Returns what an editor needs to show the changes of one file version. It holds the address, key, and format of  the version, and the same for the version before it. It also holds the address of the changes and a token that  signs the answer for the document service. A `version` of 0 means the current version. Requires the right to  read the file history, which editing access gives. Other callers get 403, including read-only and commenting  access. An anonymous caller and a file in a third-party storage also get 403. The call is read-only. The  fields `changesUrl` and `previous` are set only if the portal stored the changes of the version. An editing  session stores them, and an uploaded version has none. If there is no earlier version, `previous` points to a  blank template. The addresses carry their own time-limited keys. If the file or the version does not exist,  the call returns 404. To list the versions, use `GET api/2.0/files/file/{fileId}/edit/history`.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file whose changes are read. 
     - parameter version: (query) The version to show the changes of, as reported by `GET api/2.0/files/file/{fileId}/edit/history`; 0 means the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EditHistoryDataWrapper> 
     */
    open class func getEditDiffUrlWithRequestBuilder(fileId: String, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EditHistoryDataWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/edit/diff"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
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

        let localVariableRequestBuilder: RequestBuilder<EditHistoryDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get version history
     
     See also:
     REST API Reference for getEditHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-history/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EditHistoryArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEditHistory(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EditHistoryArrayWrapper {
        return try await getEditHistoryWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get version history
     
     See also:
     REST API Reference for getEditHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-history/
     
     - GET /api/2.0/files/file/{fileId}/edit/history
     - Returns the editing revisions of a file, oldest first. The list has only the versions that a person saved,  without the autosaves of editing sessions. That is how it differs from  `GET api/2.0/files/file/{fileId}/history`. Requires the right to read the file history, which editing access  gives. Other callers get 403, including read-only and commenting access. An anonymous caller and a file in a  third-party storage also get 403. The call is read-only. If no file has this id, the call returns 404. To show  the changes of an entry, use `GET api/2.0/files/file/{fileId}/edit/diff`. To restore an entry, use  `POST api/2.0/files/file/{fileId}/restoreversion`.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EditHistoryArrayWrapper> 
     */
    open class func getEditHistoryWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EditHistoryArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/edit/history"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EditHistoryArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get version history (third-party storage)
     
     See also:
     REST API Reference for getEditHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-history/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EditHistoryArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEditHistory(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EditHistoryArrayWrapper {
        return try await getEditHistoryWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get version history (third-party storage)
     
     See also:
     REST API Reference for getEditHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-edit-history/
     
     - GET /api/2.0/files/file/{fileId}/edit/history
     - Returns the editing revisions of a file, oldest first. The list has only the versions that a person saved,  without the autosaves of editing sessions. That is how it differs from  `GET api/2.0/files/file/{fileId}/history`. Requires the right to read the file history, which editing access  gives. Other callers get 403, including read-only and commenting access. An anonymous caller and a file in a  third-party storage also get 403. The call is read-only. If no file has this id, the call returns 404. To show  the changes of an entry, use `GET api/2.0/files/file/{fileId}/edit/diff`. To restore an entry, use  `POST api/2.0/files/file/{fileId}/restoreversion`.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EditHistoryArrayWrapper> 
     */
    open class func getEditHistoryWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EditHistoryArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/edit/history"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EditHistoryArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file encryption information
     
     See also:
     REST API Reference for getEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-encryption-info/
     - parameter fileId: (path) The file whose encryption keys are read. Only a file in an end-to-end encrypted              private room has any. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEncryptionInfoWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEncryptionInfo(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEncryptionInfoWrapper {
        return try await getEncryptionInfoWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file encryption information
     
     See also:
     REST API Reference for getEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-encryption-info/
     
     - GET /api/2.0/files/{fileId}/access
     - Returns the keys that the caller needs to decrypt a file of an end-to-end encrypted private room. The field  `userKeys` holds the key pairs of the caller, and `fileKeys` the file keys issued to the caller. The call never  returns the keys of other users. Requires read access to the file. Other callers get 403. If the file does not  exist, the call also returns 403. The call is read-only. Without a key pair, `userKeys` is null. An empty  `fileKeys` means that no key was issued to the caller, whether or not the file is encrypted. A file in a  third-party storage also returns an empty `fileKeys`. If `fileId` is neither a number nor the id of a  third-party file, the call returns 404. To issue keys, use `PUT api/2.0/files/{fileId}/access`. To manage your  own key pairs, use `api/2.0/privacyroom/keys`.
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
     - parameter fileId: (path) The file whose encryption keys are read. Only a file in an end-to-end encrypted              private room has any. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEncryptionInfoWrapper> 
     */
    open class func getEncryptionInfoWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEncryptionInfoWrapper> {
        var localVariablePath = "/api/2.0/files/{fileId}/access"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEncryptionInfoWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file encryption information (third-party storage)
     
     See also:
     REST API Reference for getEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-encryption-info/
     - parameter fileId: (path) The file whose encryption keys are read. Only a file in an end-to-end encrypted              private room has any. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEncryptionInfoWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEncryptionInfo(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEncryptionInfoWrapper {
        return try await getEncryptionInfoWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file encryption information (third-party storage)
     
     See also:
     REST API Reference for getEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-encryption-info/
     
     - GET /api/2.0/files/{fileId}/access
     - Returns the keys that the caller needs to decrypt a file of an end-to-end encrypted private room. The field  `userKeys` holds the key pairs of the caller, and `fileKeys` the file keys issued to the caller. The call never  returns the keys of other users. Requires read access to the file. Other callers get 403. If the file does not  exist, the call also returns 403. The call is read-only. Without a key pair, `userKeys` is null. An empty  `fileKeys` means that no key was issued to the caller, whether or not the file is encrypted. A file in a  third-party storage also returns an empty `fileKeys`. If `fileId` is neither a number nor the id of a  third-party file, the call returns 404. To issue keys, use `PUT api/2.0/files/{fileId}/access`. To manage your  own key pairs, use `api/2.0/privacyroom/keys`.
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
     - parameter fileId: (path) The file whose encryption keys are read. Only a file in an end-to-end encrypted              private room has any. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEncryptionInfoWrapper> 
     */
    open class func getEncryptionInfoWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEncryptionInfoWrapper> {
        var localVariablePath = "/api/2.0/files/{fileId}/access"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEncryptionInfoWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file history
     
     See also:
     REST API Reference for getFileHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-history/
     - parameter fileId: (path) The file whose activity log is read; only files stored in the portal itself have one.      - parameter fromDate: (query) The earliest moment an entry may have, read in the time zone of the portal; left out, the log starts at the  oldest entry the portal still keeps. (optional)     - parameter toDate: (query) The latest moment an entry may have, read in the time zone of the portal; left out, the log ends at the newest  entry. (optional)     - parameter count: (query) How many entries one page holds. The number of entries that match the query is reported in the response  headers, not in the body. (optional)     - parameter startIndex: (query) How many entries to skip before the page begins, counted from the newest one, so pages are taken by adding the  page size to it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: HistoryArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileHistory(fileId: Int, fromDate: Date? = nil, toDate: Date? = nil, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> HistoryArrayWrapper {
        return try await getFileHistoryWithRequestBuilder(fileId: fileId, fromDate: fromDate, toDate: toDate, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file history
     
     See also:
     REST API Reference for getFileHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-history/
     
     - GET /api/2.0/files/file/{fileId}/log
     - Returns the activity log of one file from the portal audit trail. The log shows who renamed, moved, shared,  converted, locked, or edited the file, and when. Requires read access to the file. Other callers get 403. A  file inside an AI project has no log, so the call returns 403 for it to everyone. The call is read-only.  Entries come newest first. The call merges the events of one action into one entry, and its  `related` list holds the others. The response headers carry the total number of entries, not the body. If no  file has this id, the call returns 404. The call returns 400 if `fromDate` or `toDate` has no `Z` or UTC  offset. To read the log of a folder or a room, use `GET api/2.0/files/folder/{folderId}/log`.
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
     - parameter fileId: (path) The file whose activity log is read; only files stored in the portal itself have one. 
     - parameter fromDate: (query) The earliest moment an entry may have, read in the time zone of the portal; left out, the log starts at the  oldest entry the portal still keeps. (optional)
     - parameter toDate: (query) The latest moment an entry may have, read in the time zone of the portal; left out, the log ends at the newest  entry. (optional)
     - parameter count: (query) How many entries one page holds. The number of entries that match the query is reported in the response  headers, not in the body. (optional)
     - parameter startIndex: (query) How many entries to skip before the page begins, counted from the newest one, so pages are taken by adding the  page size to it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<HistoryArrayWrapper> 
     */
    open class func getFileHistoryWithRequestBuilder(fileId: Int, fromDate: Date? = nil, toDate: Date? = nil, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<HistoryArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/log"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "fromDate": (wrappedValue: fromDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "toDate": (wrappedValue: toDate?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<HistoryArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file information
     
     See also:
     REST API Reference for getFileInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-info/
     - parameter fileId: (path) The file to read.      - parameter version: (query) The version to read, as reported by `GET api/2.0/files/file/{fileId}/history`; -1, the default, reads the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileInfo(fileId: Int, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await getFileInfoWithRequestBuilder(fileId: fileId, version: version, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file information
     
     See also:
     REST API Reference for getFileInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-info/
     
     - GET /api/2.0/files/file/{fileId}
     - Returns a file with its state for the caller. The state includes the actions that the caller may perform and the  sharing rights that give access. A `version` of -1 means the current version. Requires read access to the file.  Other callers get 403. An anonymous caller without an external link gets 401. The call is read-only. Some files  lie in another person's section, in a folder that the caller cannot read. For them, the answer names the Shared  with me section as the folder. If the file or the version does not exist, the call returns 404. For a caller who  may only fill forms, a form whose filling has not started also returns 404. To read every version, use `GET  api/2.0/files/file/{fileId}/history`. While the end-to-end encrypted rooms app is off, a private room and its  items also return 404.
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
     - parameter fileId: (path) The file to read. 
     - parameter version: (query) The version to read, as reported by `GET api/2.0/files/file/{fileId}/history`; -1, the default, reads the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func getFileInfoWithRequestBuilder(fileId: Int, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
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

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file information (third-party storage)
     
     See also:
     REST API Reference for getFileInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-info/
     - parameter fileId: (path) The file to read.      - parameter version: (query) The version to read, as reported by `GET api/2.0/files/file/{fileId}/history`; -1, the default, reads the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileInfo(fileId: String, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await getFileInfoWithRequestBuilder(fileId: fileId, version: version, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file information (third-party storage)
     
     See also:
     REST API Reference for getFileInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-info/
     
     - GET /api/2.0/files/file/{fileId}
     - Returns a file with its state for the caller. The state includes the actions that the caller may perform and the  sharing rights that give access. A `version` of -1 means the current version. Requires read access to the file.  Other callers get 403. An anonymous caller without an external link gets 401. The call is read-only. Some files  lie in another person's section, in a folder that the caller cannot read. For them, the answer names the Shared  with me section as the folder. If the file or the version does not exist, the call returns 404. For a caller who  may only fill forms, a form whose filling has not started also returns 404. To read every version, use `GET  api/2.0/files/file/{fileId}/history`. While the end-to-end encrypted rooms app is off, a private room and its  items also return 404.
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
     - parameter fileId: (path) The file to read. 
     - parameter version: (query) The version to read, as reported by `GET api/2.0/files/file/{fileId}/history`; -1, the default, reads the  current version. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func getFileInfoWithRequestBuilder(fileId: String, version: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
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

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file external links
     
     See also:
     REST API Reference for getFileLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-links/
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string.      - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileLinks(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getFileLinksWithRequestBuilder(id: id, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file external links
     
     See also:
     REST API Reference for getFileLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-links/
     
     - GET /api/2.0/files/file/{id}/links
     - Returns the external links of a file. Requires read access to the file. Other callers get 403. A caller who  cannot share the file gets no links, except in a public room, where reading links is enough. In a private room,  the room owner and room managers see the links of its files. The call is read-only. The response headers carry  the total number of links, not the body. A file without links returns an empty list. The list includes the  primary link after `GET api/2.0/files/file/{id}/link` creates it. For a PDF form in a form-filling room, the  call adds the link of the room at the end. If no file has this id, the call returns 404. If `count` is outside  its allowed range, the call returns 400. To change or revoke a link, use `PUT api/2.0/files/file/{id}/links`  with its id.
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
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)
     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getFileLinksWithRequestBuilder(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/links"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file external links (third-party storage)
     
     See also:
     REST API Reference for getFileLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-links/
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string.      - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileLinks(id: String, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getFileLinksWithRequestBuilder(id: id, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file external links (third-party storage)
     
     See also:
     REST API Reference for getFileLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-links/
     
     - GET /api/2.0/files/file/{id}/links
     - Returns the external links of a file. Requires read access to the file. Other callers get 403. A caller who  cannot share the file gets no links, except in a public room, where reading links is enough. In a private room,  the room owner and room managers see the links of its files. The call is read-only. The response headers carry  the total number of links, not the body. A file without links returns an empty list. The list includes the  primary link after `GET api/2.0/files/file/{id}/link` creates it. For a PDF form in a form-filling room, the  call adds the link of the room at the end. If no file has this id, the call returns 404. If `count` is outside  its allowed range, the call returns 400. To change or revoke a link, use `PUT api/2.0/files/file/{id}/links`  with its id.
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
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)
     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getFileLinksWithRequestBuilder(id: String, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/links"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the file primary external link
     
     See also:
     REST API Reference for getFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-primary-external-link/
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string.      - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFilePrimaryExternalLink(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await getFilePrimaryExternalLinkWithRequestBuilder(id: id, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the file primary external link
     
     See also:
     REST API Reference for getFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-primary-external-link/
     
     - GET /api/2.0/files/file/{id}/link
     - Returns the primary external link of a file, and creates it on the first call if the file has none. The new link  has read rights, no password, and no expiration date. For a PDF form in a form-filling room, the call returns  the link of the room. Requires the right to share the file, which its author and a room manager have. Other  callers get 403. In a private room, only the room owner and room managers get the link. There the call never  creates one. If the file has no link, it returns 403. An anonymous caller gets 401. The call changes data only  on the first call, and later calls return the same link. If the primary link was revoked, the call returns 404  and does not create it again. The address is in `sharedTo.shareLink`. If `count` is outside its allowed range,  the call returns 400. To list all links of the file, use `GET api/2.0/files/file/{id}/links`.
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
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)
     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func getFilePrimaryExternalLinkWithRequestBuilder(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/link"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the file primary external link (third-party storage)
     
     See also:
     REST API Reference for getFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-primary-external-link/
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string.      - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFilePrimaryExternalLink(id: String, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await getFilePrimaryExternalLinkWithRequestBuilder(id: id, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the file primary external link (third-party storage)
     
     See also:
     REST API Reference for getFilePrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-primary-external-link/
     
     - GET /api/2.0/files/file/{id}/link
     - Returns the primary external link of a file, and creates it on the first call if the file has none. The new link  has read rights, no password, and no expiration date. For a PDF form in a form-filling room, the call returns  the link of the room. Requires the right to share the file, which its author and a room manager have. Other  callers get 403. In a private room, only the room owner and room managers get the link. There the call never  creates one. If the file has no link, it returns 403. An anonymous caller gets 401. The call changes data only  on the first call, and later calls return the same link. If the primary link was revoked, the call returns 404  and does not create it again. The address is in `sharedTo.shareLink`. If `count` is outside its allowed range,  the call returns 400. To list all links of the file, use `GET api/2.0/files/file/{id}/links`.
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
     - parameter id: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter count: (query) How many entries at most to answer with, in the operations of this file that return a list; an operation that  answers with a single object is not affected by it. (optional)
     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func getFilePrimaryExternalLinkWithRequestBuilder(id: String, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/link"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file versions
     
     See also:
     REST API Reference for getFileVersionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-version-info/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileVersionInfo(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileArrayWrapper {
        return try await getFileVersionInfoWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file versions
     
     See also:
     REST API Reference for getFileVersionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-version-info/
     
     - GET /api/2.0/files/file/{fileId}/history
     - Returns every stored version of a file, newest first, each in the shape of a file. Unlike the list of  `GET api/2.0/files/file/{fileId}/edit/history`, this list includes the autosaves of editing sessions. Requires  the right to read the file history. Other callers get 403, including a DocSpace admin with only read access  and an anonymous caller. In a room, a room manager and a content creator have this right. In a personal  section, editing access is enough. The call is read-only. If no file has this id, the call also returns 403.  If `fileId` is neither a number nor the id of a third-party file, the call returns 404. To restore a version,  use `POST api/2.0/files/file/{fileId}/restoreversion`. To close or reopen a revision group, use  `PUT api/2.0/files/file/{fileId}/history`.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileArrayWrapper> 
     */
    open class func getFileVersionInfoWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/history"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file versions (third-party storage)
     
     See also:
     REST API Reference for getFileVersionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-version-info/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileVersionInfo(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileArrayWrapper {
        return try await getFileVersionInfoWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file versions (third-party storage)
     
     See also:
     REST API Reference for getFileVersionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-version-info/
     
     - GET /api/2.0/files/file/{fileId}/history
     - Returns every stored version of a file, newest first, each in the shape of a file. Unlike the list of  `GET api/2.0/files/file/{fileId}/edit/history`, this list includes the autosaves of editing sessions. Requires  the right to read the file history. Other callers get 403, including a DocSpace admin with only read access  and an anonymous caller. In a room, a room manager and a content creator have this right. In a personal  section, editing access is enough. The call is read-only. If no file has this id, the call also returns 403.  If `fileId` is neither a number nor the id of a third-party file, the call returns 404. To restore a version,  use `POST api/2.0/files/file/{fileId}/restoreversion`. To close or reopen a revision group, use  `PUT api/2.0/files/file/{fileId}/history`.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileArrayWrapper> 
     */
    open class func getFileVersionInfoWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/history"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get form-filling result
     
     See also:
     REST API Reference for getFillResult Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-fill-result/
     - parameter fillingSessionId: (query) The identifier of the finished filling session, the value the document service reports when the filling ends.  The portal remembers it only for a while afterwards, so an older session is answered as not found. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FillingFormResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFillResult(fillingSessionId: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FillingFormResultWrapper {
        return try await getFillResultWithRequestBuilder(fillingSessionId: fillingSessionId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get form-filling result
     
     See also:
     REST API Reference for getFillResult Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-fill-result/
     
     - GET /api/2.0/files/file/fillresult
     - Returns the result of a completed form-filling session. It holds the filled copy, the original form, and the  submission number in the room. It also holds the room and the account that started the filling. Anyone can  call it without signing in. The session id in `fillingSessionId` is the only secret. The call is read-only.  The portal keeps the result only for a limited time after the filling ends. So request it soon after the  document service reports the session id. The call returns 404 for a session that never completed, has expired,  or has a wrong format. If `fillingSessionId` is missing, the call returns 400. To read the filled copy, use  `GET api/2.0/files/file/{fileId}`.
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
     - parameter fillingSessionId: (query) The identifier of the finished filling session, the value the document service reports when the filling ends.  The portal remembers it only for a while afterwards, so an older session is answered as not found. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FillingFormResultWrapper> 
     */
    open class func getFillResultWithRequestBuilder(fillingSessionId: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FillingFormResultWrapper> {
        let localVariablePath = "/api/2.0/files/file/fillresult"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "fillingSessionId": (wrappedValue: fillingSessionId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FillingFormResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get form submission results
     
     See also:
     REST API Reference for getFormSubmissions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-form-submissions/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FormSubmissionsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFormSubmissions(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FormSubmissionsWrapper {
        return try await getFormSubmissionsWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get form submission results
     
     See also:
     REST API Reference for getFormSubmissions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-form-submissions/
     
     - GET /api/2.0/files/file/{fileId}/submissions
     - Returns all submissions of a PDF form. The field `metadata` describes the form fields in layout order, and  `submissions` has one record per completed copy. The call returns only the submissions of the version that is  being filled now. The spreadsheet report of `POST api/2.0/files/file/{fileId}/xlsx` covers every version, one  sheet per group of versions with the same fields. Requires read access to the form. Other callers get 403.  The call is read-only. The call also returns 403 if the file does not exist or is not a PDF form. It returns  403 if the filling never started, the file is a filled copy, or the form left its room. To read the roles and  whose turn it is, use `GET api/2.0/files/file/{fileId}/formroles`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FormSubmissionsWrapper> 
     */
    open class func getFormSubmissionsWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FormSubmissionsWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/submissions"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FormSubmissionsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a signed download address
     
     See also:
     REST API Reference for getPresignedFileUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-file-uri/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileLinkWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPresignedFileUri(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileLinkWrapper {
        return try await getPresignedFileUriWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a signed download address
     
     See also:
     REST API Reference for getPresignedFileUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-file-uri/
     
     - GET /api/2.0/files/file/{fileId}/presigned
     - Returns a direct download URL of the current file content and a signature token for the document service. The  portal rewrites the URL to the host that the document service can reach. So a browser may not reach this URL.  The response also has the file extension, with the leading dot. Requires read access to the file. Other  callers get 403. The call is read-only. Each call creates a new URL and token. Request them again after a  token expires. If the file does not exist, the call returns 404. To get a link for a person, use  `GET api/2.0/files/file/{fileId}/presigneduri`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileLinkWrapper> 
     */
    open class func getPresignedFileUriWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileLinkWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/presigned"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileLinkWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a signed download address (third-party storage)
     
     See also:
     REST API Reference for getPresignedFileUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-file-uri/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileLinkWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPresignedFileUri(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileLinkWrapper {
        return try await getPresignedFileUriWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a signed download address (third-party storage)
     
     See also:
     REST API Reference for getPresignedFileUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-file-uri/
     
     - GET /api/2.0/files/file/{fileId}/presigned
     - Returns a direct download URL of the current file content and a signature token for the document service. The  portal rewrites the URL to the host that the document service can reach. So a browser may not reach this URL.  The response also has the file extension, with the leading dot. Requires read access to the file. Other  callers get 403. The call is read-only. Each call creates a new URL and token. Request them again after a  token expires. If the file does not exist, the call returns 404. To get a link for a person, use  `GET api/2.0/files/file/{fileId}/presigneduri`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileLinkWrapper> 
     */
    open class func getPresignedFileUriWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileLinkWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/presigned"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileLinkWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file download link
     
     See also:
     REST API Reference for getPresignedUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-uri/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPresignedUri(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getPresignedUriWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file download link
     
     See also:
     REST API Reference for getPresignedUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-uri/
     
     - GET /api/2.0/files/file/{fileId}/presigneduri
     - Returns a download address for the current version of a file as a plain string. The address carries a  time-limited key, so an app that cannot sign in can download the file. Requires read access to the file. Other  callers get 403. The call is read-only, but each call creates a new key. The address stops working when its  key expires. It keeps the version that was current when the call built it. To download the content, follow the  address. If no file has this id, the call returns 404. For a caller who may only fill forms, a form whose  filling has not started returns 400. For an address that the document service signs, use  `GET api/2.0/files/file/{fileId}/presigned`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getPresignedUriWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/presigneduri"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file download link (third-party storage)
     
     See also:
     REST API Reference for getPresignedUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-uri/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPresignedUri(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getPresignedUriWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file download link (third-party storage)
     
     See also:
     REST API Reference for getPresignedUri Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-presigned-uri/
     
     - GET /api/2.0/files/file/{fileId}/presigneduri
     - Returns a download address for the current version of a file as a plain string. The address carries a  time-limited key, so an app that cannot sign in can download the file. Requires read access to the file. Other  callers get 403. The call is read-only, but each call creates a new key. The address stops working when its  key expires. It keeps the version that was current when the call built it. To download the content, follow the  address. If no file has this id, the call returns 404. For a caller who may only fill forms, a form whose  filling has not started returns 400. For an address that the document service signs, use  `GET api/2.0/files/file/{fileId}/presigned`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getPresignedUriWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/presigneduri"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get users for document protection
     
     See also:
     REST API Reference for getProtectedFileUsers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-protected-file-users/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MentionArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getProtectedFileUsers(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MentionArrayWrapper {
        return try await getProtectedFileUsersWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get users for document protection
     
     See also:
     REST API Reference for getProtectedFileUsers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-protected-file-users/
     
     - GET /api/2.0/files/file/{fileId}/protectusers
     - Returns the users the file is shared with, to pick who can still edit a protected document. The list comes  from the whole access list of the file, including access from the room. Groups expand into their members. The  list excludes explicit denials, the caller, and deleted accounts. It is sorted by display name. For a file in  the legacy project storage, the list is empty. Any signed-in user can call it, except a guest. A guest  gets 403. An anonymous caller gets an empty response. The call is read-only. If the file does not exist, the  call also returns 403. To get the readers to mention in the editor, use  `GET api/2.0/files/file/{fileId}/sharedusers`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MentionArrayWrapper> 
     */
    open class func getProtectedFileUsersWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MentionArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/protectusers"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MentionArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get users for document protection (third-party storage)
     
     See also:
     REST API Reference for getProtectedFileUsers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-protected-file-users/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MentionArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getProtectedFileUsers(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MentionArrayWrapper {
        return try await getProtectedFileUsersWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get users for document protection (third-party storage)
     
     See also:
     REST API Reference for getProtectedFileUsers Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-protected-file-users/
     
     - GET /api/2.0/files/file/{fileId}/protectusers
     - Returns the users the file is shared with, to pick who can still edit a protected document. The list comes  from the whole access list of the file, including access from the room. Groups expand into their members. The  list excludes explicit denials, the caller, and deleted accounts. It is sorted by display name. For a file in  the legacy project storage, the list is empty. Any signed-in user can call it, except a guest. A guest  gets 403. An anonymous caller gets an empty response. The call is read-only. If the file does not exist, the  call also returns 403. To get the readers to mention in the editor, use  `GET api/2.0/files/file/{fileId}/sharedusers`.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MentionArrayWrapper> 
     */
    open class func getProtectedFileUsersWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MentionArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/protectusers"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MentionArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Resolve a spreadsheet reference
     
     See also:
     REST API Reference for getReferenceData Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-reference-data/
     - parameter getReferenceDataDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileReferenceWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getReferenceData(getReferenceDataDto: GetReferenceDataDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileReferenceWrapper {
        return try await getReferenceDataWithRequestBuilder(getReferenceDataDto: getReferenceDataDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Resolve a spreadsheet reference
     
     See also:
     REST API Reference for getReferenceData Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-reference-data/
     
     - POST /api/2.0/files/file/referencedata
     - Resolves a reference from a formula in one spreadsheet to another document. It returns the data that the  document service needs to read that document. The data has the title, download URL, file type, document key,  editor link, and signature token. First, the call looks up `fileKey` as a file id in the portal that  `instanceId` names. Then, it looks for `path` among the files in the folder of `sourceFileId`. Then, it reads  the file id from `link`, including short links. The first match wins. The call does not resolve a link outside  this portal and returns it as the URL. Requires read access to the referenced file. Other callers get 403. For a  `path` lookup, the call also checks read access to the source file and its folder. It also returns 403  for an encrypted file or a file in a private room. The call is read-only. If nothing resolves, the call  returns 200 with `error` set and the other fields empty. So read `error` before you use other fields. The call  returns 400 if the body has no `fileKey` or `instanceId`.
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
     - parameter getReferenceDataDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileReferenceWrapper> 
     */
    open class func getReferenceDataWithRequestBuilder(getReferenceDataDto: GetReferenceDataDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileReferenceWrapper> {
        let localVariablePath = "/api/2.0/files/file/referencedata"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: getReferenceDataDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileReferenceWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check the template gallery
     
     See also:
     REST API Reference for getTemplateGalleryAvailable Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-template-gallery-available/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTemplateGalleryAvailable(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await getTemplateGalleryAvailableWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the template gallery
     
     See also:
     REST API Reference for getTemplateGalleryAvailable Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-template-gallery-available/
     
     - GET /api/2.0/files/templategallery/available
     - Returns whether the catalog page of the template gallery answers the server with a success status. Call it when  the gallery opens. If it returns `false`, show the gallery as  unavailable and do not offer its templates. The check does not ask for the template files. They can be on  another host. Any signed-in user can call it. Other callers get 401. The  call is read-only. The server keeps a `true` for 10 minutes for all portals of the installation. A failed check  keeps a known `true` for a day after the gallery last answered, however many checks fail. Without a shared  cache, each server process keeps its own answers, and a restart forgets them. With nothing known, a failed check  returns `false`. The server process that checked keeps that `false` for up to 1 minute. After 200 ms of waiting  for a refresh, the call can return an expired answer of the last day. A process may then return its own `false`  while another process got `true` more than 10 minutes ago. The request to the gallery times out after 4 seconds.  Without a configured gallery, the call returns `false` without asking. The same holds without a trusted address  for the gallery's files. The answer is not a promise that a template can be created. The server counts  download requests per host of the template files over 30 seconds. A request fails if it times out  or fails before a valid answer. The server stops asking that host for 30 seconds after a failed request. This happens when  at least half of 5 or more requests failed. Meanwhile, `POST api/2.0/files/{folderId}/file` with a `formUrl`  fails, while this call can still return `true`.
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
    open class func getTemplateGalleryAvailableWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/files/templategallery/available"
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
     Get form report generation status
     
     See also:
     REST API Reference for getXlsx Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-xlsx/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getXlsx(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getXlsxWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get form report generation status
     
     See also:
     REST API Reference for getXlsx Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-xlsx/
     
     - GET /api/2.0/files/file/{fileId}/xlsx
     - Returns the state of the form answers spreadsheet that `POST api/2.0/files/file/{fileId}/xlsx` queued. Pass  the id of the original form, not of the spreadsheet. The portal keeps one run per portal, caller, and form. So  the call returns only the own run of the caller. The response has the completion flag, the progress, and the  error text of a failed run. Once the file exists, it also has its id, name, and URL. If no run exists for this  caller and form, the response is empty. This is normal before the first run. Any signed-in user can call it.  The portal checks access when it queues the run, not here. The call is read-only. This is the call to poll.  Repeat it until `isCompleted` is true.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getXlsxWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/xlsx"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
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
     Check the PDF file
     
     See also:
     REST API Reference for isFormPDF Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/is-form-pdf/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func isFormPDF(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await isFormPDFWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the PDF file
     
     See also:
     REST API Reference for isFormPDF Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/is-form-pdf/
     
     - GET /api/2.0/files/file/{fileId}/isformpdf
     - Returns `true` if a file is a PDF form made in the editors, and `false` otherwise. Requires read access to the  file. Other callers get 403. The call is read-only. The call reads the start of the file and looks for the  mark that the editors write into their forms. So an ordinary PDF and a PDF form from other software return  `false`. A file without the PDF extension returns `false` without a read. Form filling can start only for a  file that returns `true`. To read the state of the filling, use `GET api/2.0/files/file/{fileId}/formroles`.  If no file has this id, the call returns 404.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func isFormPDFWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/isformpdf"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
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
     Check the PDF file (third-party storage)
     
     See also:
     REST API Reference for isFormPDF Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/is-form-pdf/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func isFormPDF(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await isFormPDFWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the PDF file (third-party storage)
     
     See also:
     REST API Reference for isFormPDF Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/is-form-pdf/
     
     - GET /api/2.0/files/file/{fileId}/isformpdf
     - Returns `true` if a file is a PDF form made in the editors, and `false` otherwise. Requires read access to the  file. Other callers get 403. The call is read-only. The call reads the start of the file and looks for the  mark that the editors write into their forms. So an ordinary PDF and a PDF form from other software return  `false`. A file without the PDF extension returns `false` without a read. Form filling can start only for a  file that returns `true`. To read the state of the filling, use `GET api/2.0/files/file/{fileId}/formroles`.  If no file has this id, the call returns 404.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func isFormPDFWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/isformpdf"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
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
     Lock a file
     
     See also:
     REST API Reference for lockFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/lock-file/
     - parameter fileId: (path) The file to lock or unlock.      - parameter lockFileRequest: (body) The lock state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func lockFile(fileId: Int, lockFileRequest: LockFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await lockFileWithRequestBuilder(fileId: fileId, lockFileRequest: lockFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Lock a file
     
     See also:
     REST API Reference for lockFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/lock-file/
     
     - PUT /api/2.0/files/file/{fileId}/lock
     - Locks a file so that only its owner and room managers can change it, or removes the lock. It returns the file  with its lock state. With `lockFile=true`, the call removes all other users from the editing session of the  file. The lock then blocks editing, renaming, and deleting for everyone except its owner and room managers. With  `lockFile=false`, the call adds a note about the unlock to the comment of the current version. A file in a  third-party storage gets no note. Requires the right to lock the file, which a room manager and a content  creator have. Other callers get 403. A file in the trash also returns 403. Only a room manager can remove a lock  that another user set. The call changes data. You can repeat it with the same body. A repeated call changes  nothing and returns the file again. If no file has this id, the call returns 404.  An encrypted file of a private room returns 403 for every caller.  Raises the `file.updated` webhook on every call, even one that changes nothing, and twice for an unlock in portal storage.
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
     - parameter fileId: (path) The file to lock or unlock. 
     - parameter lockFileRequest: (body) The lock state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func lockFileWithRequestBuilder(fileId: Int, lockFileRequest: LockFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/lock"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: lockFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Lock a file (third-party storage)
     
     See also:
     REST API Reference for lockFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/lock-file/
     - parameter fileId: (path) The file to lock or unlock.      - parameter lockFileRequest: (body) The lock state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func lockFile(fileId: String, lockFileRequest: LockFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await lockFileWithRequestBuilder(fileId: fileId, lockFileRequest: lockFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Lock a file (third-party storage)
     
     See also:
     REST API Reference for lockFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/lock-file/
     
     - PUT /api/2.0/files/file/{fileId}/lock
     - Locks a file so that only its owner and room managers can change it, or removes the lock. It returns the file  with its lock state. With `lockFile=true`, the call removes all other users from the editing session of the  file. The lock then blocks editing, renaming, and deleting for everyone except its owner and room managers. With  `lockFile=false`, the call adds a note about the unlock to the comment of the current version. A file in a  third-party storage gets no note. Requires the right to lock the file, which a room manager and a content  creator have. Other callers get 403. A file in the trash also returns 403. Only a room manager can remove a lock  that another user set. The call changes data. You can repeat it with the same body. A repeated call changes  nothing and returns the file again. If no file has this id, the call returns 404.  An encrypted file of a private room returns 403 for every caller.  Raises the `file.updated` webhook on every call, even one that changes nothing, and twice for an unlock in portal storage.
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
     - parameter fileId: (path) The file to lock or unlock. 
     - parameter lockFileRequest: (body) The lock state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func lockFileWithRequestBuilder(fileId: String, lockFileRequest: LockFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/lock"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: lockFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Perform form filling action
     
     See also:
     REST API Reference for manageFormFilling Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/manage-form-filling/
     - parameter fileId: (path) The form the action applies to. Send the same value as the `formId` of the request body, which is the one the handler reads.      - parameter manageFormFillingDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func manageFormFilling(fileId: String, manageFormFillingDto: ManageFormFillingDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await manageFormFillingWithRequestBuilder(fileId: fileId, manageFormFillingDto: manageFormFillingDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Perform form filling action
     
     See also:
     REST API Reference for manageFormFilling Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/manage-form-filling/
     
     - PUT /api/2.0/files/file/{fileId}/manageformfilling
     - Changes the filling state of a PDF form as `action` sets. In a form-filling room, `Start` (2) opens the form  for filling to members who may only fill forms. If the form version differs from the one that `Edit`  remembered, `Start` also deletes the drafts of the previous round. The action `Stop` (0) stops the filling.  In a virtual data room, it records who stopped it and at which role. It also notifies the users of the other  roles. In a form-filling room, `Stop` closes the form for filling. The action `Resume` (1) continues a stopped  filling and clears that record. The action `Edit` (3) returns the form to editing, closes it for filling, and  remembers the version.  The call reads the form id only from `formId` in the body. Send the same value in the route. The form must be  a PDF in a room. The action `Start` requires the right to start the filling, which a room manager and a  content creator have. Other callers get 403. Only a room manager can stop a filling that another user started.  A content creator gets 403 there. In a form-filling room, `Edit` requires editing access to the form. The call  changes data. You can repeat `Resume` and `Edit` with the same body. A repeated `Stop` returns 403 in a  virtual data room and changes nothing in a form-filling room. Do not repeat `Start` in a form-filling room. A  repeat can delete the drafts that users started after the first call. In a virtual data room the action waits  for the active fill. If the lock wait expires (30 seconds by default), the call returns 503 and can be retried. If the body has no `formId`, the call  returns 400. If `action` is not a known value, the call returns 403. To read the resulting state, use  `GET api/2.0/files/file/{fileId}/formroles`.  Raises the `form.stopped` webhook for every `Stop`, even a repeated one, and for `Edit` that ends a started filling.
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
     - parameter fileId: (path) The form the action applies to. Send the same value as the `formId` of the request body, which is the one the handler reads. 
     - parameter manageFormFillingDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func manageFormFillingWithRequestBuilder(fileId: String, manageFormFillingDto: ManageFormFillingDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/manageformfilling"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: manageFormFillingDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the editor configuration
     
     See also:
     REST API Reference for openEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/open-edit-file/
     - parameter fileId: (path) The file the editor configuration is built for. Take the id from a folder listing such as  `GET api/2.0/files/{folderId}`.      - parameter version: (query) Which entry of the file history to open, numbered the way the file versions are. Left out, the current  revision is opened; naming a version requires access to the history of the file. (optional)     - parameter view: (query) Asks for a read-only configuration. Left off, the configuration is built for editing as far as the caller's  rights and the room the file lies in allow. (optional)     - parameter editorType: (query) Which editor layout the configuration is built for: the full desktop interface, the reduced mobile one, or the  embedded viewer meant to be framed inside another page. (optional)     - parameter edit: (query) Asks for editing rather than viewing; the room the file lies in may still turn the request into viewing or  into filling. (optional)     - parameter fill: (query) Asks for a PDF form to open for filling out rather than for editing. It has no effect on a file that is not a  form. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ConfigurationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func openEditFile(fileId: Int, version: Int? = nil, view: Bool? = nil, editorType: EditorType? = nil, edit: Bool? = nil, fill: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ConfigurationWrapper {
        return try await openEditFileWithRequestBuilder(fileId: fileId, version: version, view: view, editorType: editorType, edit: edit, fill: fill, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the editor configuration
     
     See also:
     REST API Reference for openEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/open-edit-file/
     
     - GET /api/2.0/files/file/{fileId}/openedit
     - Returns the editor configuration of the file. It holds the document data, the editor mode, the caller's  permissions, the callback URL, and the signature token. To open a past version, pass `version`. Without access  to the file history, the call then returns 403. For a PDF form, the room type sets the mode and can overrule  the request. A form from the templates folder opens read-only. Outside the mobile layout, it also opens  embedded. In a form-filling room, `edit` true stops the filling of the form for a caller who can edit it. If a  storage quota is exceeded, the configuration is read-only and names the exceeded scope. In a private room, the  configuration includes the encryption keys of the caller. Requires read access to the file through an  account or an external link. Other callers get 403. The call works without payment. The call is read-only,  except when it stops form filling. The call also returns 403 if the file is in Trash. If the file or version does  not exist, it returns 404. If the editors cannot open the format, it returns 415.  Raises the `form.stopped` webhook when `edit` true stops the filling of a form in a form-filling room.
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
     - parameter fileId: (path) The file the editor configuration is built for. Take the id from a folder listing such as  `GET api/2.0/files/{folderId}`. 
     - parameter version: (query) Which entry of the file history to open, numbered the way the file versions are. Left out, the current  revision is opened; naming a version requires access to the history of the file. (optional)
     - parameter view: (query) Asks for a read-only configuration. Left off, the configuration is built for editing as far as the caller's  rights and the room the file lies in allow. (optional)
     - parameter editorType: (query) Which editor layout the configuration is built for: the full desktop interface, the reduced mobile one, or the  embedded viewer meant to be framed inside another page. (optional)
     - parameter edit: (query) Asks for editing rather than viewing; the room the file lies in may still turn the request into viewing or  into filling. (optional)
     - parameter fill: (query) Asks for a PDF form to open for filling out rather than for editing. It has no effect on a file that is not a  form. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ConfigurationWrapper> 
     */
    open class func openEditFileWithRequestBuilder(fileId: Int, version: Int? = nil, view: Bool? = nil, editorType: EditorType? = nil, edit: Bool? = nil, fill: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ConfigurationWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/openedit"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "version": (wrappedValue: version?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "view": (wrappedValue: view?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "editorType": (wrappedValue: editorType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "edit": (wrappedValue: edit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "fill": (wrappedValue: fill?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ConfigurationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the editor configuration (third-party storage)
     
     See also:
     REST API Reference for openEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/open-edit-file/
     - parameter fileId: (path) The file the editor configuration is built for. Take the id from a folder listing such as  `GET api/2.0/files/{folderId}`.      - parameter version: (query) Which entry of the file history to open, numbered the way the file versions are. Left out, the current  revision is opened; naming a version requires access to the history of the file. (optional)     - parameter view: (query) Asks for a read-only configuration. Left off, the configuration is built for editing as far as the caller's  rights and the room the file lies in allow. (optional)     - parameter editorType: (query) Which editor layout the configuration is built for: the full desktop interface, the reduced mobile one, or the  embedded viewer meant to be framed inside another page. (optional)     - parameter edit: (query) Asks for editing rather than viewing; the room the file lies in may still turn the request into viewing or  into filling. (optional)     - parameter fill: (query) Asks for a PDF form to open for filling out rather than for editing. It has no effect on a file that is not a  form. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyConfigurationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func openEditFile(fileId: String, version: Int? = nil, view: Bool? = nil, editorType: EditorType? = nil, edit: Bool? = nil, fill: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyConfigurationWrapper {
        return try await openEditFileWithRequestBuilder(fileId: fileId, version: version, view: view, editorType: editorType, edit: edit, fill: fill, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the editor configuration (third-party storage)
     
     See also:
     REST API Reference for openEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/open-edit-file/
     
     - GET /api/2.0/files/file/{fileId}/openedit
     - Returns the editor configuration of the file. It holds the document data, the editor mode, the caller's  permissions, the callback URL, and the signature token. To open a past version, pass `version`. Without access  to the file history, the call then returns 403. For a PDF form, the room type sets the mode and can overrule  the request. A form from the templates folder opens read-only. Outside the mobile layout, it also opens  embedded. In a form-filling room, `edit` true stops the filling of the form for a caller who can edit it. If a  storage quota is exceeded, the configuration is read-only and names the exceeded scope. In a private room, the  configuration includes the encryption keys of the caller. Requires read access to the file through an  account or an external link. Other callers get 403. The call works without payment. The call is read-only,  except when it stops form filling. The call also returns 403 if the file is in Trash. If the file or version does  not exist, it returns 404. If the editors cannot open the format, it returns 415.  Raises the `form.stopped` webhook when `edit` true stops the filling of a form in a form-filling room.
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
     - parameter fileId: (path) The file the editor configuration is built for. Take the id from a folder listing such as  `GET api/2.0/files/{folderId}`. 
     - parameter version: (query) Which entry of the file history to open, numbered the way the file versions are. Left out, the current  revision is opened; naming a version requires access to the history of the file. (optional)
     - parameter view: (query) Asks for a read-only configuration. Left off, the configuration is built for editing as far as the caller's  rights and the room the file lies in allow. (optional)
     - parameter editorType: (query) Which editor layout the configuration is built for: the full desktop interface, the reduced mobile one, or the  embedded viewer meant to be framed inside another page. (optional)
     - parameter edit: (query) Asks for editing rather than viewing; the room the file lies in may still turn the request into viewing or  into filling. (optional)
     - parameter fill: (query) Asks for a PDF form to open for filling out rather than for editing. It has no effect on a file that is not a  form. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyConfigurationWrapper> 
     */
    open class func openEditFileWithRequestBuilder(fileId: String, version: Int? = nil, view: Bool? = nil, editorType: EditorType? = nil, edit: Bool? = nil, fill: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyConfigurationWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/openedit"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "version": (wrappedValue: version?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "view": (wrappedValue: view?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "editorType": (wrappedValue: editorType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "edit": (wrappedValue: edit?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "fill": (wrappedValue: fill?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyConfigurationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Restore a file version
     
     See also:
     REST API Reference for restoreFileVersion Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-file-version/
     - parameter fileId: (path) The file whose version is restored.      - parameter version: (query) The version to restore, as reported by `GET api/2.0/files/file/{fileId}/edit/history`. It has to name an  existing version that is not the current one. (optional)     - parameter url: (query) The address the content of the new version is fetched from instead of the stored version, which is how the  document service hands back a document with a set of changes rolled back; left out, the stored version is  used. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EditHistoryArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func restoreFileVersion(fileId: Int, version: Int? = nil, url: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EditHistoryArrayWrapper {
        return try await restoreFileVersionWithRequestBuilder(fileId: fileId, version: version, url: url, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Restore a file version
     
     See also:
     REST API Reference for restoreFileVersion Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-file-version/
     
     - POST /api/2.0/files/file/{fileId}/restoreversion
     - Restores an earlier version of a file and returns the editing revisions after the restore. The call stores the  content of the version again as a new version, with a comment that names it. The versions in between stay.  With `url`, the call takes the content from that address instead. The document service uses it to return a  document with some changes rolled back. Requires the right to change the version history. Other callers  get 403, including an anonymous caller. With `url`, the call also requires editing access. The call changes  data. Do not repeat it. Each call adds another version. The call deletes the links to drafts of the file. It  marks the file as new for the other users who can read it. If `version` is missing or is the current version,  the call returns 400. Without `url`, a `version` above the current one copies the current version. If the file  or the version does not exist, the call returns 404. If the content exceeds  the storage quota, the call returns 402. A file that another user locked also returns 403. Without `url`, the  call does not work for an encrypted file or a file that someone is editing. It also does not work for a file in  the trash or on a third-party storage.  Raises the `file.updated` webhook.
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
     - parameter fileId: (path) The file whose version is restored. 
     - parameter version: (query) The version to restore, as reported by `GET api/2.0/files/file/{fileId}/edit/history`. It has to name an  existing version that is not the current one. (optional)
     - parameter url: (query) The address the content of the new version is fetched from instead of the stored version, which is how the  document service hands back a document with a set of changes rolled back; left out, the stored version is  used. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EditHistoryArrayWrapper> 
     */
    open class func restoreFileVersionWithRequestBuilder(fileId: Int, version: Int? = nil, url: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EditHistoryArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/restoreversion"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "version": (wrappedValue: version?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "url": (wrappedValue: url?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EditHistoryArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Restore a file version (third-party storage)
     
     See also:
     REST API Reference for restoreFileVersion Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-file-version/
     - parameter fileId: (path) The file whose version is restored.      - parameter version: (query) The version to restore, as reported by `GET api/2.0/files/file/{fileId}/edit/history`. It has to name an  existing version that is not the current one. (optional)     - parameter url: (query) The address the content of the new version is fetched from instead of the stored version, which is how the  document service hands back a document with a set of changes rolled back; left out, the stored version is  used. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EditHistoryArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func restoreFileVersion(fileId: String, version: Int? = nil, url: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EditHistoryArrayWrapper {
        return try await restoreFileVersionWithRequestBuilder(fileId: fileId, version: version, url: url, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Restore a file version (third-party storage)
     
     See also:
     REST API Reference for restoreFileVersion Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-file-version/
     
     - POST /api/2.0/files/file/{fileId}/restoreversion
     - Restores an earlier version of a file and returns the editing revisions after the restore. The call stores the  content of the version again as a new version, with a comment that names it. The versions in between stay.  With `url`, the call takes the content from that address instead. The document service uses it to return a  document with some changes rolled back. Requires the right to change the version history. Other callers  get 403, including an anonymous caller. With `url`, the call also requires editing access. The call changes  data. Do not repeat it. Each call adds another version. The call deletes the links to drafts of the file. It  marks the file as new for the other users who can read it. If `version` is missing or is the current version,  the call returns 400. Without `url`, a `version` above the current one copies the current version. If the file  or the version does not exist, the call returns 404. If the content exceeds  the storage quota, the call returns 402. A file that another user locked also returns 403. Without `url`, the  call does not work for an encrypted file or a file that someone is editing. It also does not work for a file in  the trash or on a third-party storage.  Raises the `file.updated` webhook.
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
     - parameter fileId: (path) The file whose version is restored. 
     - parameter version: (query) The version to restore, as reported by `GET api/2.0/files/file/{fileId}/edit/history`. It has to name an  existing version that is not the current one. (optional)
     - parameter url: (query) The address the content of the new version is fetched from instead of the stored version, which is how the  document service hands back a document with a set of changes rolled back; left out, the stored version is  used. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EditHistoryArrayWrapper> 
     */
    open class func restoreFileVersionWithRequestBuilder(fileId: String, version: Int? = nil, url: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EditHistoryArrayWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/restoreversion"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "version": (wrappedValue: version?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "url": (wrappedValue: url?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EditHistoryArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save edited file content
     
     See also:
     REST API Reference for saveEditingFileFromForm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-editing-file-from-form/
     - parameter fileId: (path) The file whose content is replaced. The submitted content is written onto this file, so it has to be the file  the editing session was opened on rather than a copy of it.      - parameter downloadUri: (query) An address the document service saved the document at. This operation does not fetch the content from it - the  content always comes from the request body - and reads it only for the extension, when no file extension is  given. (optional)     - parameter fileExtension: (form) The format the submitted content is in, with the leading dot, as in `.docx`. When it differs from the format  the file is stored in, the portal converts the content before saving it. Left empty, the extension is read off  the download address, and failing that the stored format is assumed. (optional)     - parameter file: (form) The edited content, sent as the `File` part of a `multipart/form-data` body. When the part is missing the raw  request body is saved as the content instead, so an empty body empties the file. (optional)     - parameter forcesave: (form) Records the write as an editor autosave: the file keeps its running editing session and the previous autosave  revision is overwritten. Left off, the write closes the solo editing session, is refused while somebody else  has the file open, and adds a version to the history. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveEditingFileFromForm(fileId: Int, downloadUri: String? = nil, fileExtension: String? = nil, file: URL? = nil, forcesave: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await saveEditingFileFromFormWithRequestBuilder(fileId: fileId, downloadUri: downloadUri, fileExtension: fileExtension, file: file, forcesave: forcesave, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save edited file content
     
     See also:
     REST API Reference for saveEditingFileFromForm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-editing-file-from-form/
     
     - PUT /api/2.0/files/file/{fileId}/saveediting
     - Replaces the content of a file with an edited copy and returns the file. Send the content as the `File` part  of a `multipart/form-data` body. Without that part, the call saves the raw request body. An empty body then  empties the file. The call does not download content from `downloadUri`. It reads only the extension from it,  when `fileExtension` is empty. If `fileExtension` differs from the stored format, the portal converts the  content. If a third-party storage cannot convert it, the portal saves a renamed copy. Requires editing access  to the file. Other callers get 403. The call changes data. Do not repeat it. Each call adds a version. If the  last save of the file was an autosave, the call replaces that version instead. With `forcesave` true, the call  saves an autosave and keeps the editing session open. Without it, the call closes a session opened with  `editingAlone` true. The call returns 403 if the file is locked by another user, is in Trash, or is encrypted.  It also returns 403 for a file in a private room. Without `forcesave`, it also returns 403 while the file is  open for co-editing. If the file does not exist, the call returns 404. If a string `fileId` points to a storage  account that is not connected, the call returns 400. If the content exceeds the storage quota, it returns 402.  For large content, use `POST api/2.0/files/file/{fileId}/edit_session`.  If the file is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.updated` webhook for the saved file, also for a renamed copy in third-party storage, never `file.created`.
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
     - parameter fileId: (path) The file whose content is replaced. The submitted content is written onto this file, so it has to be the file  the editing session was opened on rather than a copy of it. 
     - parameter downloadUri: (query) An address the document service saved the document at. This operation does not fetch the content from it - the  content always comes from the request body - and reads it only for the extension, when no file extension is  given. (optional)
     - parameter fileExtension: (form) The format the submitted content is in, with the leading dot, as in `.docx`. When it differs from the format  the file is stored in, the portal converts the content before saving it. Left empty, the extension is read off  the download address, and failing that the stored format is assumed. (optional)
     - parameter file: (form) The edited content, sent as the `File` part of a `multipart/form-data` body. When the part is missing the raw  request body is saved as the content instead, so an empty body empties the file. (optional)
     - parameter forcesave: (form) Records the write as an editor autosave: the file keeps its running editing session and the previous autosave  revision is overwritten. Left off, the write closes the solo editing session, is refused while somebody else  has the file open, and adds a version to the history. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func saveEditingFileFromFormWithRequestBuilder(fileId: Int, downloadUri: String? = nil, fileExtension: String? = nil, file: URL? = nil, forcesave: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/saveediting"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "fileExtension": fileExtension?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "file": file?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "forcesave": forcesave?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "downloadUri": (wrappedValue: downloadUri?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save edited file content (third-party storage)
     
     See also:
     REST API Reference for saveEditingFileFromForm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-editing-file-from-form/
     - parameter fileId: (path) The file whose content is replaced. The submitted content is written onto this file, so it has to be the file  the editing session was opened on rather than a copy of it.      - parameter downloadUri: (query) An address the document service saved the document at. This operation does not fetch the content from it - the  content always comes from the request body - and reads it only for the extension, when no file extension is  given. (optional)     - parameter fileExtension: (form) The format the submitted content is in, with the leading dot, as in `.docx`. When it differs from the format  the file is stored in, the portal converts the content before saving it. Left empty, the extension is read off  the download address, and failing that the stored format is assumed. (optional)     - parameter file: (form) The edited content, sent as the `File` part of a `multipart/form-data` body. When the part is missing the raw  request body is saved as the content instead, so an empty body empties the file. (optional)     - parameter forcesave: (form) Records the write as an editor autosave: the file keeps its running editing session and the previous autosave  revision is overwritten. Left off, the write closes the solo editing session, is refused while somebody else  has the file open, and adds a version to the history. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveEditingFileFromForm(fileId: String, downloadUri: String? = nil, fileExtension: String? = nil, file: URL? = nil, forcesave: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await saveEditingFileFromFormWithRequestBuilder(fileId: fileId, downloadUri: downloadUri, fileExtension: fileExtension, file: file, forcesave: forcesave, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save edited file content (third-party storage)
     
     See also:
     REST API Reference for saveEditingFileFromForm Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-editing-file-from-form/
     
     - PUT /api/2.0/files/file/{fileId}/saveediting
     - Replaces the content of a file with an edited copy and returns the file. Send the content as the `File` part  of a `multipart/form-data` body. Without that part, the call saves the raw request body. An empty body then  empties the file. The call does not download content from `downloadUri`. It reads only the extension from it,  when `fileExtension` is empty. If `fileExtension` differs from the stored format, the portal converts the  content. If a third-party storage cannot convert it, the portal saves a renamed copy. Requires editing access  to the file. Other callers get 403. The call changes data. Do not repeat it. Each call adds a version. If the  last save of the file was an autosave, the call replaces that version instead. With `forcesave` true, the call  saves an autosave and keeps the editing session open. Without it, the call closes a session opened with  `editingAlone` true. The call returns 403 if the file is locked by another user, is in Trash, or is encrypted.  It also returns 403 for a file in a private room. Without `forcesave`, it also returns 403 while the file is  open for co-editing. If the file does not exist, the call returns 404. If a string `fileId` points to a storage  account that is not connected, the call returns 400. If the content exceeds the storage quota, it returns 402.  For large content, use `POST api/2.0/files/file/{fileId}/edit_session`.  If the file is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.updated` webhook for the saved file, also for a renamed copy in third-party storage, never `file.created`.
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
     - parameter fileId: (path) The file whose content is replaced. The submitted content is written onto this file, so it has to be the file  the editing session was opened on rather than a copy of it. 
     - parameter downloadUri: (query) An address the document service saved the document at. This operation does not fetch the content from it - the  content always comes from the request body - and reads it only for the extension, when no file extension is  given. (optional)
     - parameter fileExtension: (form) The format the submitted content is in, with the leading dot, as in `.docx`. When it differs from the format  the file is stored in, the portal converts the content before saving it. Left empty, the extension is read off  the download address, and failing that the stored format is assumed. (optional)
     - parameter file: (form) The edited content, sent as the `File` part of a `multipart/form-data` body. When the part is missing the raw  request body is saved as the content instead, so an empty body empties the file. (optional)
     - parameter forcesave: (form) Records the write as an editor autosave: the file keeps its running editing session and the previous autosave  revision is overwritten. Left off, the write closes the solo editing session, is refused while somebody else  has the file open, and adds a version to the history. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func saveEditingFileFromFormWithRequestBuilder(fileId: String, downloadUri: String? = nil, fileExtension: String? = nil, file: URL? = nil, forcesave: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/saveediting"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "fileExtension": fileExtension?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "file": file?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "forcesave": forcesave?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "downloadUri": (wrappedValue: downloadUri?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save a file as PDF
     
     See also:
     REST API Reference for saveFileAsPdf Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-file-as-pdf/
     - parameter id: (path) The file to convert; it is left untouched.      - parameter saveAsPdfRequest: (body) The destination folder and the name of the PDF. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveFileAsPdf(id: Int, saveAsPdfRequest: SaveAsPdfRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await saveFileAsPdfWithRequestBuilder(id: id, saveAsPdfRequest: saveAsPdfRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save a file as PDF
     
     See also:
     REST API Reference for saveFileAsPdf Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-file-as-pdf/
     
     - POST /api/2.0/files/file/{id}/saveaspdf
     - Converts a file to PDF and saves the PDF as a new file in the folder from the body. It returns the created  file, and the source stays as it is. The call adds `.pdf` to `title`. An empty `title` uses the name of the  source. The document service converts the file within the request, so the call takes as long as the  conversion. Requires read access to the source file and the right to create files in the destination folder.  Other callers get 403. The call changes data. Do not repeat it. Each call adds another PDF with the same  title. In a third-party storage, each PDF gets a unique title instead. The call marks the result as new in the  room. It saves the result as a PDF form if the portal recognizes the source as a form. If the body has no  `folderId` or `title`, the call returns 400. A source with a password, a too large source, or a format without  PDF conversion also returns 400. If the file or the folder does not exist, the call returns 404. If the PDF  exceeds the storage quota, the call returns 402. To convert the file itself, use `PUT  api/2.0/files/file/{fileId}/checkconversion`. If the destination folder is in a full connected storage other  than SharePoint, the call returns 400. The user has to free up space there first. If the document service does  not answer or fails, the call returns 502 and creates no PDF.  Raises the `file.created` webhook.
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
     - parameter id: (path) The file to convert; it is left untouched. 
     - parameter saveAsPdfRequest: (body) The destination folder and the name of the PDF. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func saveFileAsPdfWithRequestBuilder(id: Int, saveAsPdfRequest: SaveAsPdfRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/saveaspdf"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: saveAsPdfRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save a file as PDF (third-party storage)
     
     See also:
     REST API Reference for saveFileAsPdf Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-file-as-pdf/
     - parameter id: (path) The file to convert; it is left untouched.      - parameter thirdPartySaveAsPdfRequest: (body) The destination folder and the name of the PDF. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveFileAsPdf(id: String, thirdPartySaveAsPdfRequest: ThirdPartySaveAsPdfRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await saveFileAsPdfWithRequestBuilder(id: id, thirdPartySaveAsPdfRequest: thirdPartySaveAsPdfRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save a file as PDF (third-party storage)
     
     See also:
     REST API Reference for saveFileAsPdf Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-file-as-pdf/
     
     - POST /api/2.0/files/file/{id}/saveaspdf
     - Converts a file to PDF and saves the PDF as a new file in the folder from the body. It returns the created  file, and the source stays as it is. The call adds `.pdf` to `title`. An empty `title` uses the name of the  source. The document service converts the file within the request, so the call takes as long as the  conversion. Requires read access to the source file and the right to create files in the destination folder.  Other callers get 403. The call changes data. Do not repeat it. Each call adds another PDF with the same  title. In a third-party storage, each PDF gets a unique title instead. The call marks the result as new in the  room. It saves the result as a PDF form if the portal recognizes the source as a form. If the body has no  `folderId` or `title`, the call returns 400. A source with a password, a too large source, or a format without  PDF conversion also returns 400. If the file or the folder does not exist, the call returns 404. If the PDF  exceeds the storage quota, the call returns 402. To convert the file itself, use `PUT  api/2.0/files/file/{fileId}/checkconversion`. If the destination folder is in a full connected storage other  than SharePoint, the call returns 400. The user has to free up space there first. If the document service does  not answer or fails, the call returns 502 and creates no PDF.  Raises the `file.created` webhook.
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
     - parameter id: (path) The file to convert; it is left untouched. 
     - parameter thirdPartySaveAsPdfRequest: (body) The destination folder and the name of the PDF. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func saveFileAsPdfWithRequestBuilder(id: String, thirdPartySaveAsPdfRequest: ThirdPartySaveAsPdfRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/saveaspdf"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: thirdPartySaveAsPdfRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save form role mapping
     
     See also:
     REST API Reference for saveFormRoleMapping Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-form-role-mapping/
     - parameter fileId: (path) The form the role mapping belongs to. Send the same value as the `formId` of the request body, which is the one the handler reads.      - parameter saveFormRoleMappingDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveFormRoleMapping(fileId: String, saveFormRoleMappingDto: SaveFormRoleMappingDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await saveFormRoleMappingWithRequestBuilder(fileId: fileId, saveFormRoleMappingDto: saveFormRoleMappingDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save form role mapping
     
     See also:
     REST API Reference for saveFormRoleMapping Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-form-role-mapping/
     
     - POST /api/2.0/files/file/{fileId}/formrolemapping
     - Assigns the roles of a PDF form to users and starts the filling. The call marks the form as being filled and  records the caller as the user who started it. It notifies the users in the roles, except the caller. Members  who may only fill forms can then see the form. Each role has a name, an account, and a sequence number that  sets the turn. Roles with the same number are filled in parallel, and different numbers make a queue. The call  replaces the whole set of roles. In a virtual data room, an empty role list resets a stopped filling and  deletes the assignment. Elsewhere, or before a stop, an empty list returns 403. The call  reads the form id only from `formId` in the body. Send the same value in the route. The form must be a PDF in  a room. Requires the right to start or reset the filling, which a room manager and a content creator have.  Other callers get 403. The call changes data. Do not repeat it. In a virtual data room, a repeated call  returns 403. In a form-filling room, each call notifies the users in the roles again. If `roles` is missing,  the call returns 400. If the form does not exist, the call returns 403. To read the stored roles, use  `GET api/2.0/files/file/{fileId}/formroles`.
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
     - parameter fileId: (path) The form the role mapping belongs to. Send the same value as the `formId` of the request body, which is the one the handler reads. 
     - parameter saveFormRoleMappingDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func saveFormRoleMappingWithRequestBuilder(fileId: String, saveFormRoleMappingDto: SaveFormRoleMappingDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/formrolemapping"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: saveFormRoleMappingDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the Custom Filter editing mode
     
     See also:
     REST API Reference for setCustomFilterTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-custom-filter-tag/
     - parameter fileId: (path) The spreadsheet whose Custom Filter mode is switched.      - parameter customFilterRequest: (body) The Custom Filter state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setCustomFilterTag(fileId: Int, customFilterRequest: CustomFilterRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await setCustomFilterTagWithRequestBuilder(fileId: fileId, customFilterRequest: customFilterRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the Custom Filter editing mode
     
     See also:
     REST API Reference for setCustomFilterTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-custom-filter-tag/
     
     - PUT /api/2.0/files/file/{fileId}/customfilter
     - Turns the Custom Filter mode of a spreadsheet on or off and returns the file. In this mode, the sorting and  filters of one user are visible only to that user. With the mode off, all users share the filters again.  Turning it on removes other users from the editing session. Requires the right to use the mode, which a room  manager has. Other callers get 403, including read-only access. Only the user who turned the mode on, a room  manager, or a DocSpace admin can turn it off. Other users get 403. The call  changes data, and you can repeat it with the same body. If the format does not support the mode, the call  returns 400. If no file has this id, the call returns 404.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The spreadsheet whose Custom Filter mode is switched. 
     - parameter customFilterRequest: (body) The Custom Filter state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func setCustomFilterTagWithRequestBuilder(fileId: Int, customFilterRequest: CustomFilterRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/customfilter"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: customFilterRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the Custom Filter editing mode (third-party storage)
     
     See also:
     REST API Reference for setCustomFilterTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-custom-filter-tag/
     - parameter fileId: (path) The spreadsheet whose Custom Filter mode is switched.      - parameter customFilterRequest: (body) The Custom Filter state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setCustomFilterTag(fileId: String, customFilterRequest: CustomFilterRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await setCustomFilterTagWithRequestBuilder(fileId: fileId, customFilterRequest: customFilterRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the Custom Filter editing mode (third-party storage)
     
     See also:
     REST API Reference for setCustomFilterTag Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-custom-filter-tag/
     
     - PUT /api/2.0/files/file/{fileId}/customfilter
     - Turns the Custom Filter mode of a spreadsheet on or off and returns the file. In this mode, the sorting and  filters of one user are visible only to that user. With the mode off, all users share the filters again.  Turning it on removes other users from the editing session. Requires the right to use the mode, which a room  manager has. Other callers get 403, including read-only access. Only the user who turned the mode on, a room  manager, or a DocSpace admin can turn it off. Other users get 403. The call  changes data, and you can repeat it with the same body. If the format does not support the mode, the call  returns 400. If no file has this id, the call returns 404.  An encrypted file of a private room returns 403 for every caller.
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
     - parameter fileId: (path) The spreadsheet whose Custom Filter mode is switched. 
     - parameter customFilterRequest: (body) The Custom Filter state to reach. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func setCustomFilterTagWithRequestBuilder(fileId: String, customFilterRequest: CustomFilterRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/customfilter"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: customFilterRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set file encryption information
     
     See also:
     REST API Reference for setEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-encryption-info/
     - parameter fileId: (path) The file the keys are issued for; it has to lie in a private room.      - parameter accessRequestKeyDto: (body) One key per account that is to open the file. The keys of the accounts named here are replaced and the keys of  everybody else are left as they are, so sending no entry for a person does not revoke that person's key. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileKeysWrittenWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setEncryptionInfo(fileId: Int, accessRequestKeyDto: [AccessRequestKeyDto]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileKeysWrittenWrapper {
        return try await setEncryptionInfoWithRequestBuilder(fileId: fileId, accessRequestKeyDto: accessRequestKeyDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set file encryption information
     
     See also:
     REST API Reference for setEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-encryption-info/
     
     - PUT /api/2.0/files/{fileId}/access
     - Stores the file keys that let the named users open a file of an end-to-end encrypted private room. Each entry  names the account, the public key, and the key encrypted with it. So the portal never gets the plain key. Before  the call, encrypt the key for each recipient with the public key from `GET  api/2.0/files/file/{fileId}/publickeys`. The call replaces the keys of the named accounts and keeps all other  keys. Requires read access to the file and the right to create content in the room. Other callers get 403. The  call changes data. You can repeat it with the same body. A missing file or one outside a private room also  returns 403. If `fileId` is neither a number nor the id of a third-party file, the call returns 404. A recipient  may also be a working external link that covers the file. Take its id and public key from the `isLink` entries  of `GET api/2.0/privacyroom/{roomId}/access`. The call skips other recipients without read access to the file,  and links of other items or revoked links. It returns them in `skippedUserIds`. To read the keys, use `GET  api/2.0/files/{fileId}/access`.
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
     - parameter fileId: (path) The file the keys are issued for; it has to lie in a private room. 
     - parameter accessRequestKeyDto: (body) One key per account that is to open the file. The keys of the accounts named here are replaced and the keys of  everybody else are left as they are, so sending no entry for a person does not revoke that person's key. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileKeysWrittenWrapper> 
     */
    open class func setEncryptionInfoWithRequestBuilder(fileId: Int, accessRequestKeyDto: [AccessRequestKeyDto]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileKeysWrittenWrapper> {
        var localVariablePath = "/api/2.0/files/{fileId}/access"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: accessRequestKeyDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileKeysWrittenWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set file encryption information (third-party storage)
     
     See also:
     REST API Reference for setEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-encryption-info/
     - parameter fileId: (path) The file the keys are issued for; it has to lie in a private room.      - parameter accessRequestKeyDto: (body) One key per account that is to open the file. The keys of the accounts named here are replaced and the keys of  everybody else are left as they are, so sending no entry for a person does not revoke that person's key. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileKeysWrittenWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setEncryptionInfo(fileId: String, accessRequestKeyDto: [AccessRequestKeyDto]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileKeysWrittenWrapper {
        return try await setEncryptionInfoWithRequestBuilder(fileId: fileId, accessRequestKeyDto: accessRequestKeyDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set file encryption information (third-party storage)
     
     See also:
     REST API Reference for setEncryptionInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-encryption-info/
     
     - PUT /api/2.0/files/{fileId}/access
     - Stores the file keys that let the named users open a file of an end-to-end encrypted private room. Each entry  names the account, the public key, and the key encrypted with it. So the portal never gets the plain key. Before  the call, encrypt the key for each recipient with the public key from `GET  api/2.0/files/file/{fileId}/publickeys`. The call replaces the keys of the named accounts and keeps all other  keys. Requires read access to the file and the right to create content in the room. Other callers get 403. The  call changes data. You can repeat it with the same body. A missing file or one outside a private room also  returns 403. If `fileId` is neither a number nor the id of a third-party file, the call returns 404. A recipient  may also be a working external link that covers the file. Take its id and public key from the `isLink` entries  of `GET api/2.0/privacyroom/{roomId}/access`. The call skips other recipients without read access to the file,  and links of other items or revoked links. It returns them in `skippedUserIds`. To read the keys, use `GET  api/2.0/files/{fileId}/access`.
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
     - parameter fileId: (path) The file the keys are issued for; it has to lie in a private room. 
     - parameter accessRequestKeyDto: (body) One key per account that is to open the file. The keys of the accounts named here are replaced and the keys of  everybody else are left as they are, so sending no entry for a person does not revoke that person's key. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileKeysWrittenWrapper> 
     */
    open class func setEncryptionInfoWithRequestBuilder(fileId: String, accessRequestKeyDto: [AccessRequestKeyDto]? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileKeysWrittenWrapper> {
        var localVariablePath = "/api/2.0/files/{fileId}/access"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: accessRequestKeyDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileKeysWrittenWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set a file external link
     
     See also:
     REST API Reference for setFileExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-external-link/
     - parameter id: (path) The file the link points at.      - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFileExternalLink(id: Int, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await setFileExternalLinkWithRequestBuilder(id: id, fileLinkRequest: fileLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set a file external link
     
     See also:
     REST API Reference for setFileExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-external-link/
     
     - PUT /api/2.0/files/file/{id}/links
     - Creates an external link of a file, or changes or revokes one, and returns the link. The value of `linkId`  decides the action. An unused id, including the empty one, creates a link. The id of an existing link changes  that link. The call applies every field each time, so a field that you leave out goes back to its default. An  `access` of `None` revokes the link, and the call returns an empty body. A later read does not create a revoked  primary link again. With `primary=true`, the link becomes the primary link of the file. For a PDF form in a  form-filling room, `FillForms` and `None` change the link of the room. Requires the right to share the file,  except in a private room. Other callers get 403. The call changes data. Do not repeat a call with an empty  `linkId`. Each such call creates another link. With any other `linkId`, you can repeat it with the same body.  The call returns 403 if links to this file cannot have this access level, or the link limit is reached. It also  returns 403 if the portal settings for external links forbid the change. It returns 400 if the password does not  meet the password policy or `expirationDate` is over 10 years ahead. A past `expirationDate` leaves the date of  the link as it is. If no file has this id, the call returns 404. On an item of a private room, a new link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. A  change of a link may leave them out. It may send only `linkSecretWraps`, to add a manager's wrap of the link's  secret. A new password sends a new `linkPrivateKeyEnc` and `linkProofHash` with the same `linkPublicKey`. Such a  link reads only and takes `passwordRequired` instead of `password`. A new link without `passwordRequired` asks  for a password. A changed link keeps its value, and only new key fields may change it. Only a file link with  `expirationDate` may set `passwordRequired` to false. On other items, the call ignores `passwordRequired`,  `linkSecretWraps`, and the key fields. A visitor opens such a link only with its proof, through `POST  api/2.0/files/share/{key}/password`. In a private room, only the room owner and room managers set and revoke  links. Other callers get 403. A new such link without key fields also returns 403. One with other access or with  `denyDownload` also returns 403. It also returns 403 if `passwordRequired` is false on any other link. Such  links are closed while the portal setting for them or the encrypted rooms app is off. An archived room and a  Virtual Data Room that restricts downloading also close them. Then setting a link returns 403. Revoking returns  403 too in an archived room and while the app is off. It returns 400 if `linkPublicKey` or `linkProofHash` is  not base64 of 32 bytes. An empty or too long `linkPrivateKeyEnc` also returns 400. A sent `password` also  returns 400. A wrap in `linkSecretWraps` for anybody but the room owner and room managers also returns 400. A  new `linkId` that belongs to a user, a group, or another link also returns 400. A changed link with another  `linkPublicKey` also returns 400. A changed `passwordRequired` without new key fields also returns 400. A change  that meets a revocation of the link under way returns 404. A change sent after the revocation sets a new link  under that id.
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
     - parameter id: (path) The file the link points at. 
     - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func setFileExternalLinkWithRequestBuilder(id: Int, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: fileLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set a file external link (third-party storage)
     
     See also:
     REST API Reference for setFileExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-external-link/
     - parameter id: (path) The file the link points at.      - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFileExternalLink(id: String, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await setFileExternalLinkWithRequestBuilder(id: id, fileLinkRequest: fileLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set a file external link (third-party storage)
     
     See also:
     REST API Reference for setFileExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-external-link/
     
     - PUT /api/2.0/files/file/{id}/links
     - Creates an external link of a file, or changes or revokes one, and returns the link. The value of `linkId`  decides the action. An unused id, including the empty one, creates a link. The id of an existing link changes  that link. The call applies every field each time, so a field that you leave out goes back to its default. An  `access` of `None` revokes the link, and the call returns an empty body. A later read does not create a revoked  primary link again. With `primary=true`, the link becomes the primary link of the file. For a PDF form in a  form-filling room, `FillForms` and `None` change the link of the room. Requires the right to share the file,  except in a private room. Other callers get 403. The call changes data. Do not repeat a call with an empty  `linkId`. Each such call creates another link. With any other `linkId`, you can repeat it with the same body.  The call returns 403 if links to this file cannot have this access level, or the link limit is reached. It also  returns 403 if the portal settings for external links forbid the change. It returns 400 if the password does not  meet the password policy or `expirationDate` is over 10 years ahead. A past `expirationDate` leaves the date of  the link as it is. If no file has this id, the call returns 404. On an item of a private room, a new link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. A  change of a link may leave them out. It may send only `linkSecretWraps`, to add a manager's wrap of the link's  secret. A new password sends a new `linkPrivateKeyEnc` and `linkProofHash` with the same `linkPublicKey`. Such a  link reads only and takes `passwordRequired` instead of `password`. A new link without `passwordRequired` asks  for a password. A changed link keeps its value, and only new key fields may change it. Only a file link with  `expirationDate` may set `passwordRequired` to false. On other items, the call ignores `passwordRequired`,  `linkSecretWraps`, and the key fields. A visitor opens such a link only with its proof, through `POST  api/2.0/files/share/{key}/password`. In a private room, only the room owner and room managers set and revoke  links. Other callers get 403. A new such link without key fields also returns 403. One with other access or with  `denyDownload` also returns 403. It also returns 403 if `passwordRequired` is false on any other link. Such  links are closed while the portal setting for them or the encrypted rooms app is off. An archived room and a  Virtual Data Room that restricts downloading also close them. Then setting a link returns 403. Revoking returns  403 too in an archived room and while the app is off. It returns 400 if `linkPublicKey` or `linkProofHash` is  not base64 of 32 bytes. An empty or too long `linkPrivateKeyEnc` also returns 400. A sent `password` also  returns 400. A wrap in `linkSecretWraps` for anybody but the room owner and room managers also returns 400. A  new `linkId` that belongs to a user, a group, or another link also returns 400. A changed link with another  `linkPublicKey` also returns 400. A changed `passwordRequired` without new key fields also returns 400. A change  that meets a revocation of the link under way returns 404. A change sent after the revocation sets a new link  under that id.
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
     - parameter id: (path) The file the link points at. 
     - parameter fileLinkRequest: (body) The settings of the link. They are applied in full, so a field left out is reset rather than kept. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func setFileExternalLinkWithRequestBuilder(id: String, fileLinkRequest: FileLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/file/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: fileLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set file order
     
     See also:
     REST API Reference for setFileOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-order/
     - parameter fileId: (path) The file to move.      - parameter orderRequestDto: (body) The position the file is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFileOrder(fileId: Int, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await setFileOrderWithRequestBuilder(fileId: fileId, orderRequestDto: orderRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set file order
     
     See also:
     REST API Reference for setFileOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-order/
     
     - PUT /api/2.0/files/{fileId}/order
     - Moves a file to a position in its folder and returns the file with its new `order`. Positions start at 1. The  call shifts the file at that position and all files after it, so the folder has no gaps. A position past the  end puts the file last. In a dotted path such as `1.2.3`, the call reads only the last part. The order matters  only in rooms with indexed contents. Elsewhere, the call stores it, but nothing uses it. Requires editing  access to the file. Other callers get 403. The call changes data, and you can repeat it with the same body. If  no file has this id, the call returns 404. If `order` is below 1 or is not a number, the call returns 400. To  move several items, use `PUT api/2.0/files/order`.  Raises the `file.updated` webhook when the order changes.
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
     - parameter fileId: (path) The file to move. 
     - parameter orderRequestDto: (body) The position the file is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func setFileOrderWithRequestBuilder(fileId: Int, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/{fileId}/order"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: orderRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set file order (third-party storage)
     
     See also:
     REST API Reference for setFileOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-order/
     - parameter fileId: (path) The file to move.      - parameter orderRequestDto: (body) The position the file is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFileOrder(fileId: String, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await setFileOrderWithRequestBuilder(fileId: fileId, orderRequestDto: orderRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set file order (third-party storage)
     
     See also:
     REST API Reference for setFileOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-order/
     
     - PUT /api/2.0/files/{fileId}/order
     - Moves a file to a position in its folder and returns the file with its new `order`. Positions start at 1. The  call shifts the file at that position and all files after it, so the folder has no gaps. A position past the  end puts the file last. In a dotted path such as `1.2.3`, the call reads only the last part. The order matters  only in rooms with indexed contents. Elsewhere, the call stores it, but nothing uses it. Requires editing  access to the file. Other callers get 403. The call changes data, and you can repeat it with the same body. If  no file has this id, the call returns 404. If `order` is below 1 or is not a number, the call returns 400. To  move several items, use `PUT api/2.0/files/order`.  Raises the `file.updated` webhook when the order changes.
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
     - parameter fileId: (path) The file to move. 
     - parameter orderRequestDto: (body) The position the file is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func setFileOrderWithRequestBuilder(fileId: String, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/{fileId}/order"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: orderRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set order of files
     
     See also:
     REST API Reference for setFilesOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-files-order/
     - parameter ordersRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFilesOrder(ordersRequestDto: OrdersRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryArrayWrapper {
        return try await setFilesOrderWithRequestBuilder(ordersRequestDto: ordersRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set order of files
     
     See also:
     REST API Reference for setFilesOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-files-order/
     
     - PUT /api/2.0/files/order
     - Moves several files and folders to new positions and returns the moved entries with their positions. Each item  of `items` names an entry, its type, and its position from 1. In a dotted path such as `1.2.3`, the call reads  only the last part. The call applies the items one by one in the sent order, and each item shifts its  neighbors. So the result depends on the order of `items`. Requires the right to manage the room of every  entry, which a room manager has. Other callers get 403. An entry outside a room also returns 403. The call  changes data, and you can repeat it with the same body. The request is not one transaction. If an item fails,  the items before it stay moved. The order matters only in rooms with indexed contents. If an entry does not  exist or has the wrong `entryType`, the call returns 404. If an `order` is below 1 or is not a number, the  call returns 400. For one file, use `PUT api/2.0/files/{fileId}/order`.  Raises the `folder.updated` webhook for every folder in the list whose order changes. Raises the `file.updated` webhook for every file in the list whose order changes.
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
     - parameter ordersRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryArrayWrapper> 
     */
    open class func setFilesOrderWithRequestBuilder(ordersRequestDto: OrdersRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryArrayWrapper> {
        let localVariablePath = "/api/2.0/files/order"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: ordersRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Report renamed form fields
     
     See also:
     REST API Reference for setFormFieldChanges Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-form-field-changes/
     - parameter fileId: (path) The PDF form open in the editor: the original form of a form-filling room.      - parameter setFormFieldChangesRequest: (body) The changed keys. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFormFieldChanges(fileId: Int, setFormFieldChangesRequest: SetFormFieldChangesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await setFormFieldChangesWithRequestBuilder(fileId: fileId, setFormFieldChangesRequest: setFormFieldChangesRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Report renamed form fields
     
     See also:
     REST API Reference for setFormFieldChanges Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-form-field-changes/
     
     - PUT /api/2.0/files/file/{fileId}/fieldchanges
     - Reports which fields of the original PDF form of a form-filling room the user renamed in the editor since it opened  `version`, told apart by the field ids the editor keeps. The editor sends it while editing, only when  `GET api/2.0/files/file/{fileId}/openedit` returns `trackFormFieldChanges` true. The caller  needs the right to edit the form; once its filling is started, a content creator keeps it only for a form they  created or started. A report replaces the previous one of the same `sessionId`, even after a forcesave, and one  whose `sequence` is not above the last of that session is dropped, so a repeated or late call is harmless; give  every editor tab its own `sessionId`. A field left out of `renames` kept its key. When the editor saves the  version, a renamed field keeps its earlier answers under its new name in the forms database and the spreadsheet  report. Ignored, still with 200: a `version` the form does not have yet, a compared one older than the last  earlier version with responses, a new session past 20 of one user on one version, a report past the renames the  form can keep. With Document Server Community Edition the call is refused with 403.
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
     - parameter fileId: (path) The PDF form open in the editor: the original form of a form-filling room. 
     - parameter setFormFieldChangesRequest: (body) The changed keys. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func setFormFieldChangesWithRequestBuilder(fileId: Int, setFormFieldChangesRequest: SetFormFieldChangesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/fieldchanges"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setFormFieldChangesRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Open an editing session
     
     See also:
     REST API Reference for startEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-edit-file/
     - parameter fileId: (path) The file to open the editing session on. The caller needs edit access to it.      - parameter startEditRequest: (body) The session options. The body is required even when it only carries the default, so send an empty object to  open an ordinary co-editing session. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startEditFile(fileId: Int, startEditRequest: StartEditRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await startEditFileWithRequestBuilder(fileId: fileId, startEditRequest: startEditRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Open an editing session
     
     See also:
     REST API Reference for startEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-edit-file/
     
     - POST /api/2.0/files/file/{fileId}/startedit
     - Opens an editing session on the file and returns its document key. An editor app passes this key to the document  service to join co-editing of this revision. While the session lasts, nobody can delete or move the file. With  `editingAlone` false, the portal asks the document service to track the document. The caller then needs the  right to edit, review, comment, fill forms, or edit filters. With `editingAlone` true, the caller claims the  file alone. If anybody already edits the file, the call returns 403. Requires editing access to the file. Other  callers get 403. With `editingAlone` true, an anonymous caller without editing access gets 401. The call changes  data, but not the document. While the session lasts, a repeated call with `editingAlone` true returns 403. That  call also deletes the portal's record of every editing session of the file. With `editingAlone` false, each call  returns the same key until the file gets a new version. A version from an autosave keeps the key. The call also  returns 403 if the file is locked or in Trash, or if the document service rejects tracking. If the file does not  exist, it returns 404. With `editingAlone` false, a format that the editors cannot open returns 415. To keep the  session alive, call `GET api/2.0/files/file/{fileId}/trackeditfile`. To end it, call that operation with  `isFinish` true.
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
     - parameter fileId: (path) The file to open the editing session on. The caller needs edit access to it. 
     - parameter startEditRequest: (body) The session options. The body is required even when it only carries the default, so send an empty object to  open an ordinary co-editing session. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func startEditFileWithRequestBuilder(fileId: Int, startEditRequest: StartEditRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/startedit"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: startEditRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Open an editing session (third-party storage)
     
     See also:
     REST API Reference for startEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-edit-file/
     - parameter fileId: (path) The file to open the editing session on. The caller needs edit access to it.      - parameter startEditRequest: (body) The session options. The body is required even when it only carries the default, so send an empty object to  open an ordinary co-editing session. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startEditFile(fileId: String, startEditRequest: StartEditRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await startEditFileWithRequestBuilder(fileId: fileId, startEditRequest: startEditRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Open an editing session (third-party storage)
     
     See also:
     REST API Reference for startEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-edit-file/
     
     - POST /api/2.0/files/file/{fileId}/startedit
     - Opens an editing session on the file and returns its document key. An editor app passes this key to the document  service to join co-editing of this revision. While the session lasts, nobody can delete or move the file. With  `editingAlone` false, the portal asks the document service to track the document. The caller then needs the  right to edit, review, comment, fill forms, or edit filters. With `editingAlone` true, the caller claims the  file alone. If anybody already edits the file, the call returns 403. Requires editing access to the file. Other  callers get 403. With `editingAlone` true, an anonymous caller without editing access gets 401. The call changes  data, but not the document. While the session lasts, a repeated call with `editingAlone` true returns 403. That  call also deletes the portal's record of every editing session of the file. With `editingAlone` false, each call  returns the same key until the file gets a new version. A version from an autosave keeps the key. The call also  returns 403 if the file is locked or in Trash, or if the document service rejects tracking. If the file does not  exist, it returns 404. With `editingAlone` false, a format that the editors cannot open returns 415. To keep the  session alive, call `GET api/2.0/files/file/{fileId}/trackeditfile`. To end it, call that operation with  `isFinish` true.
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
     - parameter fileId: (path) The file to open the editing session on. The caller needs edit access to it. 
     - parameter startEditRequest: (body) The session options. The body is required even when it only carries the default, so send an empty object to  open an ordinary co-editing session. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func startEditFileWithRequestBuilder(fileId: String, startEditRequest: StartEditRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/startedit"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: startEditRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start filling a form
     
     See also:
     REST API Reference for startFillingFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-filling-file/
     - parameter fileId: (path) The PDF form to open for filling. It has to be the form as it lies in the form-filling room itself, not a copy  kept elsewhere and not a submitted result. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startFillingFile(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await startFillingFileWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start filling a form
     
     See also:
     REST API Reference for startFillingFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-filling-file/
     
     - PUT /api/2.0/files/file/{fileId}/startfilling
     - Starts filling of a PDF form in a form-filling room and returns the form. The portal saves the room, the  title, the starting account, and the original form id on the file. The portal then collects later submissions  for this form. For any other file, the call changes nothing and returns the file. A caller who cannot read the  file gets 403, whatever the file is. Requires a role in the room other than `FillForms`, or the right to edit  the room. Other callers get 403. The call changes data, and you can repeat it. A repeated call makes the caller  the starting account and takes the title from the current file name. The call also returns 403 for an encrypted  file. If the file does not exist, the call returns 404. To build a spreadsheet of the submitted answers, use  `POST api/2.0/files/file/{fileId}/xlsx`.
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
     - parameter fileId: (path) The PDF form to open for filling. It has to be the form as it lies in the form-filling room itself, not a copy  kept elsewhere and not a submitted result. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func startFillingFileWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/startfilling"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start filling a form (third-party storage)
     
     See also:
     REST API Reference for startFillingFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-filling-file/
     - parameter fileId: (path) The PDF form to open for filling. It has to be the form as it lies in the form-filling room itself, not a copy  kept elsewhere and not a submitted result. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func startFillingFile(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await startFillingFileWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start filling a form (third-party storage)
     
     See also:
     REST API Reference for startFillingFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/start-filling-file/
     
     - PUT /api/2.0/files/file/{fileId}/startfilling
     - Starts filling of a PDF form in a form-filling room and returns the form. The portal saves the room, the  title, the starting account, and the original form id on the file. The portal then collects later submissions  for this form. For any other file, the call changes nothing and returns the file. A caller who cannot read the  file gets 403, whatever the file is. Requires a role in the room other than `FillForms`, or the right to edit  the room. Other callers get 403. The call changes data, and you can repeat it. A repeated call makes the caller  the starting account and takes the title from the current file name. The call also returns 403 for an encrypted  file. If the file does not exist, the call returns 404. To build a spreadsheet of the submitted answers, use  `POST api/2.0/files/file/{fileId}/xlsx`.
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
     - parameter fileId: (path) The PDF form to open for filling. It has to be the form as it lies in the form-filling room itself, not a copy  kept elsewhere and not a submitted result. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func startFillingFileWithRequestBuilder(fileId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/startfilling"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the file favorite status
     
     See also:
     REST API Reference for toggleFileFavorite Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/toggle-file-favorite/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string.      - parameter favorite: (query) Which state to put the mark in: `true` adds the file to the favorites of the calling account, `false` removes  it from them. Leaving the field out of the request removes the mark rather than setting it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func toggleFileFavorite(fileId: Int, favorite: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await toggleFileFavoriteWithRequestBuilder(fileId: fileId, favorite: favorite, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the file favorite status
     
     See also:
     REST API Reference for toggleFileFavorite Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/toggle-file-favorite/
     
     - GET /api/2.0/files/favorites/{fileId}
     - Adds one file to the favorites of the calling account, or deletes it from them. If `favorite` is `true`, the  call adds the mark. If it is `false` or missing, the call deletes the mark. Other users do not see the mark,  and the file stays where it is. Any signed-in user can call it. Although this is a GET, the call changes data.  You can repeat it with the same value. The call skips an unknown file and a file without read access. It never  marks an encrypted file of a private room. It returns the value of `favorite` even when it changes nothing. To  see the result, use `GET api/2.0/files/@favorites`. A marked file in the trash is not listed there until it is  restored. To change the marks of several files and folders, use `POST api/2.0/files/favorites` or  `DELETE api/2.0/files/favorites`. If a string id points to a storage account that is not connected, the call  returns 400. It also returns 400 if `favorite` is not a boolean. If a string id names an unknown storage type,  the call returns 404.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter favorite: (query) Which state to put the mark in: `true` adds the file to the favorites of the calling account, `false` removes  it from them. Leaving the field out of the request removes the mark rather than setting it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func toggleFileFavoriteWithRequestBuilder(fileId: Int, favorite: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/files/favorites/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "favorite": (wrappedValue: favorite?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Set the file favorite status (third-party storage)
     
     See also:
     REST API Reference for toggleFileFavorite Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/toggle-file-favorite/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string.      - parameter favorite: (query) Which state to put the mark in: `true` adds the file to the favorites of the calling account, `false` removes  it from them. Leaving the field out of the request removes the mark rather than setting it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func toggleFileFavorite(fileId: String, favorite: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await toggleFileFavoriteWithRequestBuilder(fileId: fileId, favorite: favorite, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the file favorite status (third-party storage)
     
     See also:
     REST API Reference for toggleFileFavorite Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/toggle-file-favorite/
     
     - GET /api/2.0/files/favorites/{fileId}
     - Adds one file to the favorites of the calling account, or deletes it from them. If `favorite` is `true`, the  call adds the mark. If it is `false` or missing, the call deletes the mark. Other users do not see the mark,  and the file stays where it is. Any signed-in user can call it. Although this is a GET, the call changes data.  You can repeat it with the same value. The call skips an unknown file and a file without read access. It never  marks an encrypted file of a private room. It returns the value of `favorite` even when it changes nothing. To  see the result, use `GET api/2.0/files/@favorites`. A marked file in the trash is not listed there until it is  restored. To change the marks of several files and folders, use `POST api/2.0/files/favorites` or  `DELETE api/2.0/files/favorites`. If a string id points to a storage account that is not connected, the call  returns 400. It also returns 400 if `favorite` is not a boolean. If a string id names an unknown storage type,  the call returns 404.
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
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter favorite: (query) Which state to put the mark in: `true` adds the file to the favorites of the calling account, `false` removes  it from them. Leaving the field out of the request removes the mark rather than setting it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func toggleFileFavoriteWithRequestBuilder(fileId: String, favorite: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        var localVariablePath = "/api/2.0/files/favorites/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "favorite": (wrappedValue: favorite?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Track an editing session
     
     See also:
     REST API Reference for trackEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/track-edit-file/
     - parameter fileId: (path) The file whose editing session is being tracked.      - parameter tabId: (query) The client tab that holds the session, a value the client makes up once and repeats on every call about that  tab. Two tabs sending different values are tracked as two sessions on the same file, while the all-zero value  belongs to a session claimed for a single editor. (optional)     - parameter docKeyForTrack: (query) The document key of the revision being edited, as `POST api/2.0/files/file/{fileId}/startedit` returned it. It  is checked against the file's current key on every call, so a key left over from an older revision is refused. (optional)     - parameter isFinish: (query) Ends the session for this tab and tells the other clients that editing has stopped. Left off, the session is  refreshed and the file stays marked as being edited. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ItemKeyValuePairBooleanStringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func trackEditFile(fileId: Int, tabId: UUID? = nil, docKeyForTrack: String? = nil, isFinish: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ItemKeyValuePairBooleanStringWrapper {
        return try await trackEditFileWithRequestBuilder(fileId: fileId, tabId: tabId, docKeyForTrack: docKeyForTrack, isFinish: isFinish, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Track an editing session
     
     See also:
     REST API Reference for trackEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/track-edit-file/
     
     - GET /api/2.0/files/file/{fileId}/trackeditfile
     - Keeps an editing session on the file alive, or ends it. An editor app calls it repeatedly while a document is  open. Pass in `docKeyForTrack` the key that `POST api/2.0/files/file/{fileId}/startedit` returned. If the key  matches neither the current revision nor the edited one, the call returns 403. The call tracks each `tabId`  separately, so several tabs and users can edit one file. With `isFinish` false, the call refreshes the entry,  and the file stays marked as edited. With `isFinish` true, the call deletes the entry of this tab. A refresh  requires the right to edit, review, comment, fill forms, or edit filters. Other callers get 403. An  anonymous caller needs an external link. Without a link, it gets 401. A refresh through a link that does not  allow editing also returns 401. The call changes data of the session, not the document. You can repeat it. On  success, `key` is true and `value` is empty. A failure returns an error code, not a false `key`. If the file  does not exist, the call returns 404. A refresh of a file that another user locked returns 403.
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
     - parameter fileId: (path) The file whose editing session is being tracked. 
     - parameter tabId: (query) The client tab that holds the session, a value the client makes up once and repeats on every call about that  tab. Two tabs sending different values are tracked as two sessions on the same file, while the all-zero value  belongs to a session claimed for a single editor. (optional)
     - parameter docKeyForTrack: (query) The document key of the revision being edited, as `POST api/2.0/files/file/{fileId}/startedit` returned it. It  is checked against the file's current key on every call, so a key left over from an older revision is refused. (optional)
     - parameter isFinish: (query) Ends the session for this tab and tells the other clients that editing has stopped. Left off, the session is  refreshed and the file stays marked as being edited. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ItemKeyValuePairBooleanStringWrapper> 
     */
    open class func trackEditFileWithRequestBuilder(fileId: Int, tabId: UUID? = nil, docKeyForTrack: String? = nil, isFinish: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ItemKeyValuePairBooleanStringWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/trackeditfile"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "tabId": (wrappedValue: tabId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "docKeyForTrack": (wrappedValue: docKeyForTrack?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isFinish": (wrappedValue: isFinish?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ItemKeyValuePairBooleanStringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Track an editing session (third-party storage)
     
     See also:
     REST API Reference for trackEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/track-edit-file/
     - parameter fileId: (path) The file whose editing session is being tracked.      - parameter tabId: (query) The client tab that holds the session, a value the client makes up once and repeats on every call about that  tab. Two tabs sending different values are tracked as two sessions on the same file, while the all-zero value  belongs to a session claimed for a single editor. (optional)     - parameter docKeyForTrack: (query) The document key of the revision being edited, as `POST api/2.0/files/file/{fileId}/startedit` returned it. It  is checked against the file's current key on every call, so a key left over from an older revision is refused. (optional)     - parameter isFinish: (query) Ends the session for this tab and tells the other clients that editing has stopped. Left off, the session is  refreshed and the file stays marked as being edited. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ItemKeyValuePairBooleanStringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func trackEditFile(fileId: String, tabId: UUID? = nil, docKeyForTrack: String? = nil, isFinish: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ItemKeyValuePairBooleanStringWrapper {
        return try await trackEditFileWithRequestBuilder(fileId: fileId, tabId: tabId, docKeyForTrack: docKeyForTrack, isFinish: isFinish, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Track an editing session (third-party storage)
     
     See also:
     REST API Reference for trackEditFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/track-edit-file/
     
     - GET /api/2.0/files/file/{fileId}/trackeditfile
     - Keeps an editing session on the file alive, or ends it. An editor app calls it repeatedly while a document is  open. Pass in `docKeyForTrack` the key that `POST api/2.0/files/file/{fileId}/startedit` returned. If the key  matches neither the current revision nor the edited one, the call returns 403. The call tracks each `tabId`  separately, so several tabs and users can edit one file. With `isFinish` false, the call refreshes the entry,  and the file stays marked as edited. With `isFinish` true, the call deletes the entry of this tab. A refresh  requires the right to edit, review, comment, fill forms, or edit filters. Other callers get 403. An  anonymous caller needs an external link. Without a link, it gets 401. A refresh through a link that does not  allow editing also returns 401. The call changes data of the session, not the document. You can repeat it. On  success, `key` is true and `value` is empty. A failure returns an error code, not a false `key`. If the file  does not exist, the call returns 404. A refresh of a file that another user locked returns 403.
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
     - parameter fileId: (path) The file whose editing session is being tracked. 
     - parameter tabId: (query) The client tab that holds the session, a value the client makes up once and repeats on every call about that  tab. Two tabs sending different values are tracked as two sessions on the same file, while the all-zero value  belongs to a session claimed for a single editor. (optional)
     - parameter docKeyForTrack: (query) The document key of the revision being edited, as `POST api/2.0/files/file/{fileId}/startedit` returned it. It  is checked against the file's current key on every call, so a key left over from an older revision is refused. (optional)
     - parameter isFinish: (query) Ends the session for this tab and tells the other clients that editing has stopped. Left off, the session is  refreshed and the file stays marked as being edited. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ItemKeyValuePairBooleanStringWrapper> 
     */
    open class func trackEditFileWithRequestBuilder(fileId: String, tabId: UUID? = nil, docKeyForTrack: String? = nil, isFinish: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ItemKeyValuePairBooleanStringWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}/trackeditfile"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "tabId": (wrappedValue: tabId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "docKeyForTrack": (wrappedValue: docKeyForTrack?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isFinish": (wrappedValue: isFinish?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ItemKeyValuePairBooleanStringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a file
     
     See also:
     REST API Reference for updateFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-file/
     - parameter fileId: (path) The file to update.      - parameter updateFileRequest: (body) The new title and the version to restore. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateFile(fileId: Int, updateFileRequest: UpdateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await updateFileWithRequestBuilder(fileId: fileId, updateFileRequest: updateFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a file
     
     See also:
     REST API Reference for updateFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-file/
     
     - PUT /api/2.0/files/file/{fileId}
     - Renames a file, restores one of its versions, or both, and returns the file. A non-empty `title` renames the  file but keeps the stored extension. So a rename cannot change the format. An empty `title` keeps the name. A  `lastVersion` above 0 restores that version as `POST api/2.0/files/file/{fileId}/restoreversion` does. With  both fields empty, the call only reads the file. Requires editing access to the file. Other callers get 403,  including a DocSpace admin who is not a room member. Renaming the file of another user also requires the room  manager role. A content creator can rename their own files. An anonymous caller without an external link  gets 401. The call changes data. You can repeat a rename with the same body, but each restore adds a version.  In Dropbox, SharePoint, and WebDAV storages, a rename changes the file id. A repeat then needs the new id from  the response. A rename marks the file as new for the other users who can read it. If `lastVersion` is the  current version, the call returns 400. A `lastVersion` above the current one copies the current version. If  the file or `lastVersion` does not exist, the call returns 404. For  a caller who may only fill forms, a form whose filling has not started also returns 404. If the restore  exceeds the room or user storage quota, the call returns 402. A file that another user locked also returns 403.  If the file is in a full connected storage other than SharePoint, the call can return 400. The user has to free  up space there first.  An encrypted file of a private room returns 403 for every caller.  Raises the `file.updated` webhook for a rename that takes effect, and again for a switch to `lastVersion`.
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
     - parameter fileId: (path) The file to update. 
     - parameter updateFileRequest: (body) The new title and the version to restore. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func updateFileWithRequestBuilder(fileId: Int, updateFileRequest: UpdateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a file (third-party storage)
     
     See also:
     REST API Reference for updateFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-file/
     - parameter fileId: (path) The file to update.      - parameter updateFileRequest: (body) The new title and the version to restore. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateFile(fileId: String, updateFileRequest: UpdateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await updateFileWithRequestBuilder(fileId: fileId, updateFileRequest: updateFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a file (third-party storage)
     
     See also:
     REST API Reference for updateFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-file/
     
     - PUT /api/2.0/files/file/{fileId}
     - Renames a file, restores one of its versions, or both, and returns the file. A non-empty `title` renames the  file but keeps the stored extension. So a rename cannot change the format. An empty `title` keeps the name. A  `lastVersion` above 0 restores that version as `POST api/2.0/files/file/{fileId}/restoreversion` does. With  both fields empty, the call only reads the file. Requires editing access to the file. Other callers get 403,  including a DocSpace admin who is not a room member. Renaming the file of another user also requires the room  manager role. A content creator can rename their own files. An anonymous caller without an external link  gets 401. The call changes data. You can repeat a rename with the same body, but each restore adds a version.  In Dropbox, SharePoint, and WebDAV storages, a rename changes the file id. A repeat then needs the new id from  the response. A rename marks the file as new for the other users who can read it. If `lastVersion` is the  current version, the call returns 400. A `lastVersion` above the current one copies the current version. If  the file or `lastVersion` does not exist, the call returns 404. For  a caller who may only fill forms, a form whose filling has not started also returns 404. If the restore  exceeds the room or user storage quota, the call returns 402. A file that another user locked also returns 403.  If the file is in a full connected storage other than SharePoint, the call can return 400. The user has to free  up space there first.  An encrypted file of a private room returns 403 for every caller.  Raises the `file.updated` webhook for a rename that takes effect, and again for a switch to `lastVersion`.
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
     - parameter fileId: (path) The file to update. 
     - parameter updateFileRequest: (body) The new title and the version to restore. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func updateFileWithRequestBuilder(fileId: String, updateFileRequest: UpdateFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/file/{fileId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
