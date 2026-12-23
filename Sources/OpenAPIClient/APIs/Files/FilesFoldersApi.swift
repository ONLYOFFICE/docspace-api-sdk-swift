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

open class FilesFoldersApi {

    /**
     Check for upload conflicts
     
     See also:
     REST API Reference for checkUpload Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-upload/
     - parameter folderId: (path) The folder whose contents the names are tested against; take the id from a listing such as  `GET api/2.0/files/@root`.      - parameter checkUploadRequest: (body) The names to test against the files the folder already holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkUpload(folderId: Int, checkUploadRequest: CheckUploadRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper {
        return try await checkUploadWithRequestBuilder(folderId: folderId, checkUploadRequest: checkUploadRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check for upload conflicts
     
     See also:
     REST API Reference for checkUpload Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-upload/
     
     - POST /api/2.0/files/{folderId}/upload/check
     - Returns the names from `filesTitle` that a file in the folder already has. Use it before an upload to choose  between a new version and another name. The match ignores case. The call skips encrypted files, since an  upload cannot replace them. Requires the right to create content in the folder. Other callers get 403. In a  room, its owner, room managers, and content creators have it. A guest has it there only as a content creator.  In My documents, the owner and anyone with read and write access to the folder have it. An archived room, the  Archive or room templates root, and an AI agent or AI project root also return 403. The call is read-only. The  list has no repeats and no order. An empty list means that every name is free. A missing folder returns 404.  The call returns 400 if `filesTitle` is missing. An empty `filesTitle` returns an empty list. In a form-filling  room template, a name without the `.pdf` extension returns 403.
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
     - parameter folderId: (path) The folder whose contents the names are tested against; take the id from a listing such as  `GET api/2.0/files/@root`. 
     - parameter checkUploadRequest: (body) The names to test against the files the folder already holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringArrayWrapper> 
     */
    open class func checkUploadWithRequestBuilder(folderId: Int, checkUploadRequest: CheckUploadRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/upload/check"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: checkUploadRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check for upload conflicts (third-party storage)
     
     See also:
     REST API Reference for checkUpload Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-upload/
     - parameter folderId: (path) The folder whose contents the names are tested against; take the id from a listing such as  `GET api/2.0/files/@root`.      - parameter checkUploadRequest: (body) The names to test against the files the folder already holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func checkUpload(folderId: String, checkUploadRequest: CheckUploadRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper {
        return try await checkUploadWithRequestBuilder(folderId: folderId, checkUploadRequest: checkUploadRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check for upload conflicts (third-party storage)
     
     See also:
     REST API Reference for checkUpload Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/check-upload/
     
     - POST /api/2.0/files/{folderId}/upload/check
     - Returns the names from `filesTitle` that a file in the folder already has. Use it before an upload to choose  between a new version and another name. The match ignores case. The call skips encrypted files, since an  upload cannot replace them. Requires the right to create content in the folder. Other callers get 403. In a  room, its owner, room managers, and content creators have it. A guest has it there only as a content creator.  In My documents, the owner and anyone with read and write access to the folder have it. An archived room, the  Archive or room templates root, and an AI agent or AI project root also return 403. The call is read-only. The  list has no repeats and no order. An empty list means that every name is free. A missing folder returns 404.  The call returns 400 if `filesTitle` is missing. An empty `filesTitle` returns an empty list. In a form-filling  room template, a name without the `.pdf` extension returns 403.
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
     - parameter folderId: (path) The folder whose contents the names are tested against; take the id from a listing such as  `GET api/2.0/files/@root`. 
     - parameter checkUploadRequest: (body) The names to test against the files the folder already holds. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringArrayWrapper> 
     */
    open class func checkUploadWithRequestBuilder(folderId: String, checkUploadRequest: CheckUploadRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/upload/check"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: checkUploadRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a folder
     
     See also:
     REST API Reference for createFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder/
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title.      - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFolder(folderId: Int, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await createFolderWithRequestBuilder(folderId: folderId, createFolderRequest: createFolderRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a folder
     
     See also:
     REST API Reference for createFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder/
     
     - POST /api/2.0/files/folder/{folderId}
     - Creates a folder in the parent folder named in the path. Requires the right to create content in the parent  folder. Other callers get 403. The room manager, a content creator, and the owner of a personal section have  this right. The call changes data. Do not repeat it. Each call creates one more folder. In portal storage, every  new folder has the same title. In a connected storage, a taken title gets a free name instead. The portal  notifies the room members about each new folder. Take the ID of the new folder from `id`. To upload files into  it, use `POST api/2.0/files/{folderId}/upload`. To create a room, use `POST api/2.0/files/rooms`. The call  returns 400 if the title is empty, has only spaces, or is too long. It returns 403 if the parent does not exist  or is in the archive. It also returns 403 in the Rooms, Forms, and AI agents section roots, which hold only  rooms. For a string ID that is not a folder of a connected storage, the call returns 404.  If the folder is in a full connected storage other than SharePoint, the call can return 400.  The user has to free up space there first.  Raises the `folder.created` webhook.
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
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title. 
     - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func createFolderWithRequestBuilder(folderId: Int, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createFolderRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a folder (third-party storage)
     
     See also:
     REST API Reference for createFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder/
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title.      - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFolder(folderId: String, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await createFolderWithRequestBuilder(folderId: folderId, createFolderRequest: createFolderRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a folder (third-party storage)
     
     See also:
     REST API Reference for createFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder/
     
     - POST /api/2.0/files/folder/{folderId}
     - Creates a folder in the parent folder named in the path. Requires the right to create content in the parent  folder. Other callers get 403. The room manager, a content creator, and the owner of a personal section have  this right. The call changes data. Do not repeat it. Each call creates one more folder. In portal storage, every  new folder has the same title. In a connected storage, a taken title gets a free name instead. The portal  notifies the room members about each new folder. Take the ID of the new folder from `id`. To upload files into  it, use `POST api/2.0/files/{folderId}/upload`. To create a room, use `POST api/2.0/files/rooms`. The call  returns 400 if the title is empty, has only spaces, or is too long. It returns 403 if the parent does not exist  or is in the archive. It also returns 403 in the Rooms, Forms, and AI agents section roots, which hold only  rooms. For a string ID that is not a folder of a connected storage, the call returns 404.  If the folder is in a full connected storage other than SharePoint, the call can return 400.  The user has to free up space there first.  Raises the `folder.created` webhook.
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
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title. 
     - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func createFolderWithRequestBuilder(folderId: String, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createFolderRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create the folder primary external link
     
     See also:
     REST API Reference for createFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder-primary-external-link/
     - parameter id: (path) The folder or room the link belongs to.      - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFolderPrimaryExternalLink(id: Int, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await createFolderPrimaryExternalLinkWithRequestBuilder(id: id, folderLinkRequest: folderLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create the folder primary external link
     
     See also:
     REST API Reference for createFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder-primary-external-link/
     
     - POST /api/2.0/files/folder/{id}/link
     - Returns the primary external link of a folder or a room, and creates it if it does not exist. The call uses the body  only when it creates the link. If the link exists, the call returns it unchanged. Requires the right to manage the  links of the folder. Other callers get 403. The room manager has this right, but a content creator does not. The  call changes data only when it creates the link. You can repeat it, and later calls return the same link. To change  a link, use `PUT api/2.0/files/folder/{id}/links`. If `access` grants nothing, the call creates no link and returns  an empty response. Read the address from `sharedTo.shareLink`. The call returns 400 if the title or password is too  long, or the password breaks the portal policy. It also returns 400 if `expirationDate` is more than 10 years ahead.  It also returns 403 if folder links cannot have this access level. The link limit and a ban on external links  outside public rooms also return 403. If the folder does not exist, the call returns 404. If the primary link was  revoked, the call creates a new one with a new ID. Until then, `GET api/2.0/files/folder/{id}/link` returns 404. On  an item of a private room, a link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. It may also carry  `linkSecretWraps`, the link's secret wrapped for the room owner and room managers. Such a link reads only and takes  `passwordRequired` instead of `password`. A new link without `passwordRequired` asks for a password. Only a file  link with `expirationDate` may set `passwordRequired` to false. On other items, the call ignores `passwordRequired`,  `linkSecretWraps`, and the key fields. A visitor opens such a link only with its proof, through `POST  api/2.0/files/share/{key}/password`. In a private room, only the room owner and room managers create links. Other  callers get 403. Such a link without key fields also returns 403. One with other access or with `denyDownload` also  returns 403. It also returns 403 if `passwordRequired` is false on any other link. Such links are closed while the  portal setting for them or the encrypted rooms app is off. An archived room and a Virtual Data Room that restricts  downloading also close them. Then the call returns 403. It returns 400 if `linkPublicKey` or `linkProofHash` is not  base64 of 32 bytes. An empty or too long `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A  wrap in `linkSecretWraps` for anybody but the room owner and room managers also returns 400.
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
     - parameter id: (path) The folder or room the link belongs to. 
     - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func createFolderPrimaryExternalLinkWithRequestBuilder(id: Int, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/link"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: folderLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create the folder primary external link (third-party storage)
     
     See also:
     REST API Reference for createFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder-primary-external-link/
     - parameter id: (path) The folder or room the link belongs to.      - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createFolderPrimaryExternalLink(id: String, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await createFolderPrimaryExternalLinkWithRequestBuilder(id: id, folderLinkRequest: folderLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create the folder primary external link (third-party storage)
     
     See also:
     REST API Reference for createFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-folder-primary-external-link/
     
     - POST /api/2.0/files/folder/{id}/link
     - Returns the primary external link of a folder or a room, and creates it if it does not exist. The call uses the body  only when it creates the link. If the link exists, the call returns it unchanged. Requires the right to manage the  links of the folder. Other callers get 403. The room manager has this right, but a content creator does not. The  call changes data only when it creates the link. You can repeat it, and later calls return the same link. To change  a link, use `PUT api/2.0/files/folder/{id}/links`. If `access` grants nothing, the call creates no link and returns  an empty response. Read the address from `sharedTo.shareLink`. The call returns 400 if the title or password is too  long, or the password breaks the portal policy. It also returns 400 if `expirationDate` is more than 10 years ahead.  It also returns 403 if folder links cannot have this access level. The link limit and a ban on external links  outside public rooms also return 403. If the folder does not exist, the call returns 404. If the primary link was  revoked, the call creates a new one with a new ID. Until then, `GET api/2.0/files/folder/{id}/link` returns 404. On  an item of a private room, a link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. It may also carry  `linkSecretWraps`, the link's secret wrapped for the room owner and room managers. Such a link reads only and takes  `passwordRequired` instead of `password`. A new link without `passwordRequired` asks for a password. Only a file  link with `expirationDate` may set `passwordRequired` to false. On other items, the call ignores `passwordRequired`,  `linkSecretWraps`, and the key fields. A visitor opens such a link only with its proof, through `POST  api/2.0/files/share/{key}/password`. In a private room, only the room owner and room managers create links. Other  callers get 403. Such a link without key fields also returns 403. One with other access or with `denyDownload` also  returns 403. It also returns 403 if `passwordRequired` is false on any other link. Such links are closed while the  portal setting for them or the encrypted rooms app is off. An archived room and a Virtual Data Room that restricts  downloading also close them. Then the call returns 403. It returns 400 if `linkPublicKey` or `linkProofHash` is not  base64 of 32 bytes. An empty or too long `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A  wrap in `linkSecretWraps` for anybody but the room owner and room managers also returns 400.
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
     - parameter id: (path) The folder or room the link belongs to. 
     - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func createFolderPrimaryExternalLinkWithRequestBuilder(id: String, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/link"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: folderLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Start the folder history report generation
     
     See also:
     REST API Reference for createReportFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-report-folder-history/
     - parameter folderId: (path) The folder whose history is exported; the report covers the folder itself and the entries inside it.      - parameter format: (query) The file format of the report: `Xlsx` for a spreadsheet, or `Csv` for a comma-separated text file. (optional)     - parameter from: (query) The earliest moment an exported entry may have, read in the time zone of the portal; left out, the report  starts at the oldest entry the portal still keeps. (optional)     - parameter to: (query) The latest moment an exported entry may have, read in the time zone of the portal; left out, the report ends  at the newest entry. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createReportFolderHistory(folderId: Int, format: AuditReportFormat? = nil, from: Date? = nil, to: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await createReportFolderHistoryWithRequestBuilder(folderId: folderId, format: format, from: from, to: to, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Start the folder history report generation
     
     See also:
     REST API Reference for createReportFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-report-folder-history/
     
     - POST /api/2.0/files/folder/{folderId}/log/report
     - Starts a job that saves the history of a folder as a report file in the caller's My documents. The file is  an XLSX spreadsheet, or a CSV file if `format` is `Csv`. If both `from` and `to` are left out, the report  covers the whole history. Any user with read access to the folder can call it, except a guest. Other callers  get 403. An AI project and the folders inside it have no history, so the call returns 403 for them. The call  queues work and returns the task, not the report. Repeat  `GET api/2.0/files/folder/{folderId}/log/report` until `isCompleted` is true. Then take the file from  `resultFileId` and `resultFileUrl`. For a CSV file too large for the editor, the URL downloads the file. You can  repeat the call. While a report of the same folder and caller runs, the call returns that task. It starts no  second report. After the report ends, a repeat starts a new report and saves one more file. An XLSX report keeps  at most the 200,000 most recent events by default, and fewer for long events. Its header says how many events it  left out. A CSV report has every event of the period. Only a DocSpace admin gets the IP address, browser, and  platform columns. To stop a running report, use `DELETE api/2.0/files/folder/{folderId}/log/report`. If the  folder does not exist, the call returns 404. It returns 402 only if the login history and audit trail section is  turned off for the portal.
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
     - parameter folderId: (path) The folder whose history is exported; the report covers the folder itself and the entries inside it. 
     - parameter format: (query) The file format of the report: `Xlsx` for a spreadsheet, or `Csv` for a comma-separated text file. (optional)
     - parameter from: (query) The earliest moment an exported entry may have, read in the time zone of the portal; left out, the report  starts at the oldest entry the portal still keeps. (optional)
     - parameter to: (query) The latest moment an exported entry may have, read in the time zone of the portal; left out, the report ends  at the newest entry. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func createReportFolderHistoryWithRequestBuilder(folderId: Int, format: AuditReportFormat? = nil, from: Date? = nil, to: Date? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/log/report"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "format": (wrappedValue: format?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "from": (wrappedValue: from?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "to": (wrappedValue: to?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<DocumentBuilderTaskWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a folder
     
     See also:
     REST API Reference for deleteFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-folder/
     - parameter folderId: (path) The folder to delete, together with everything it holds.      - parameter deleteFolderRequest: (body) How the deletion is to be carried out. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteFolder(folderId: Int, deleteFolderRequest: DeleteFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationArrayWrapper {
        return try await deleteFolderWithRequestBuilder(folderId: folderId, deleteFolderRequest: deleteFolderRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a folder
     
     See also:
     REST API Reference for deleteFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-folder/
     
     - DELETE /api/2.0/files/folder/{folderId}
     - Queues a job that deletes a folder with all its contents. It returns the file operations of the caller,  including the new job. Requires the right to delete the folder. Other callers get 403. The room manager and a  content creator who owns the folder have this right. Editing access is not enough, and a guest also gets 403.  The call queues work and changes data. Do not repeat it. A repeat deletes for good the folder that the first  call moved to the trash. After a deletion for good, a repeated call returns 404. The folder may still exist when  the response arrives. Repeat `GET api/2.0/files/fileops` until the job has `finished` set to true. Then read its  `error` to see if the deletion failed. If `deleteAfter` is true, `GET api/2.0/files/fileops` does not list the  job after it finishes. By default, the job moves the folder to the trash, where you can restore it. If  `immediately` is true, the deletion is final. The deletion is always final in the trash and for a private room  itself. Its subfolders go to the trash. The same applies to the root folder of a connected storage. If a file  inside is blocked, for example open for editing, the job deletes nothing. The call also returns 403 for a room  if `immediately` is not true. If the folder does not exist, the call returns 404. To delete several items in one  call, use `PUT api/2.0/files/fileops/delete`.  Raises the `folder.trashed` webhook for the folder only, when the queued job moves it to the trash. Raises the `folder.deleted` webhook instead when the job deletes the folder for good. Raises the `room.deleted` webhook instead when the folder is a room. Raises the `agent.deleted` webhook instead when it is an AI agent. Raises the `skillSet.deleted` webhook instead when it is a skill set. Raises the `knowledgeBase.deleted` webhook instead when it is a knowledge base.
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
     - parameter folderId: (path) The folder to delete, together with everything it holds. 
     - parameter deleteFolderRequest: (body) How the deletion is to be carried out. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationArrayWrapper> 
     */
    open class func deleteFolderWithRequestBuilder(folderId: Int, deleteFolderRequest: DeleteFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationArrayWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deleteFolderRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a folder (third-party storage)
     
     See also:
     REST API Reference for deleteFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-folder/
     - parameter folderId: (path) The folder to delete, together with everything it holds.      - parameter deleteFolderRequest: (body) How the deletion is to be carried out. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteFolder(folderId: String, deleteFolderRequest: DeleteFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationArrayWrapper {
        return try await deleteFolderWithRequestBuilder(folderId: folderId, deleteFolderRequest: deleteFolderRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a folder (third-party storage)
     
     See also:
     REST API Reference for deleteFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-folder/
     
     - DELETE /api/2.0/files/folder/{folderId}
     - Queues a job that deletes a folder with all its contents. It returns the file operations of the caller,  including the new job. Requires the right to delete the folder. Other callers get 403. The room manager and a  content creator who owns the folder have this right. Editing access is not enough, and a guest also gets 403.  The call queues work and changes data. Do not repeat it. A repeat deletes for good the folder that the first  call moved to the trash. After a deletion for good, a repeated call returns 404. The folder may still exist when  the response arrives. Repeat `GET api/2.0/files/fileops` until the job has `finished` set to true. Then read its  `error` to see if the deletion failed. If `deleteAfter` is true, `GET api/2.0/files/fileops` does not list the  job after it finishes. By default, the job moves the folder to the trash, where you can restore it. If  `immediately` is true, the deletion is final. The deletion is always final in the trash and for a private room  itself. Its subfolders go to the trash. The same applies to the root folder of a connected storage. If a file  inside is blocked, for example open for editing, the job deletes nothing. The call also returns 403 for a room  if `immediately` is not true. If the folder does not exist, the call returns 404. To delete several items in one  call, use `PUT api/2.0/files/fileops/delete`.  Raises the `folder.trashed` webhook for the folder only, when the queued job moves it to the trash. Raises the `folder.deleted` webhook instead when the job deletes the folder for good. Raises the `room.deleted` webhook instead when the folder is a room. Raises the `agent.deleted` webhook instead when it is an AI agent. Raises the `skillSet.deleted` webhook instead when it is a skill set. Raises the `knowledgeBase.deleted` webhook instead when it is a knowledge base.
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
     - parameter folderId: (path) The folder to delete, together with everything it holds. 
     - parameter deleteFolderRequest: (body) How the deletion is to be carried out. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationArrayWrapper> 
     */
    open class func deleteFolderWithRequestBuilder(folderId: String, deleteFolderRequest: DeleteFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationArrayWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deleteFolderRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Generate XLSX report by folder
     
     See also:
     REST API Reference for generateXlsxByFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/generate-xlsx-by-folder/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: XlsxReportResponseWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func generateXlsxByFolder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> XlsxReportResponseWrapper {
        return try await generateXlsxByFolderWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Generate XLSX report by folder
     
     See also:
     REST API Reference for generateXlsxByFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/generate-xlsx-by-folder/
     
     - POST /api/2.0/files/folder/{folderId}/xlsx
     - Rebuilds the spreadsheet with the answers to a form from the Complete folder of a form-filling room. Requires  the right to update the results of the form, which a room manager has. Other callers get 403. The call changes  data and queues work. You can repeat it. A repeat during a run returns that run. A later repeat rewrites the same  spreadsheet. If that spreadsheet was deleted or moved, it creates a new one. The call returns the original form  and the queued job in `task`. In `isNewFile`, it says whether it creates a new spreadsheet or rewrites the  existing one. The file is not ready yet. Repeat `GET api/2.0/files/file/{fileId}/xlsx` with the ID of the form  until the task is completed. The call returns 404 if the folder does not exist, holds no completed form, or the  original form is deleted. It also returns 403 for another kind of folder or room, or a form whose filling is not  started.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<XlsxReportResponseWrapper> 
     */
    open class func generateXlsxByFolderWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<XlsxReportResponseWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/xlsx"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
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
     Get the Favorites section
     
     See also:
     REST API Reference for getFavoritesFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-favorites-folder/
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The search string the section is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the section unfiltered. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFavoritesFolder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getFavoritesFolderWithRequestBuilder(userIdOrGroupId: userIdOrGroupId, filterType: filterType, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Favorites section
     
     See also:
     REST API Reference for getFavoritesFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-favorites-folder/
     
     - GET /api/2.0/files/@favorites
     - Returns one page of the files and folders that the caller marked as favorite. Each account has its own  favorites, so the marks of other members do not show here. Any signed-in user can call it. The call is  read-only, but a valid `sortBy` becomes the account's default order. The `CustomOrder` value is not saved. The  list shows folders first, then files, each in the `sortBy` order or the saved default. The `total` field counts  all matching entries. The list skips entries in the trash and entries that the caller can no longer read. Their  favorite marks stay. The call returns 400 if `metadataTemplateId` or `metadataFilters` names an unknown template  or field, or has a malformed condition. To add or remove favorites, use `POST api/2.0/files/favorites` or  `DELETE api/2.0/files/favorites`. To mark one file, you can also use `GET api/2.0/files/favorites/{fileId}`.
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
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)
     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The search string the section is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the section unfiltered. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getFavoritesFolderWithRequestBuilder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/@favorites"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Get used space of files
     
     See also:
     REST API Reference for getFilesUsedSpace Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-used-space/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: FilesStatisticsResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFilesUsedSpace(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FilesStatisticsResultWrapper {
        return try await getFilesUsedSpaceWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get used space of files
     
     See also:
     REST API Reference for getFilesUsedSpace Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-files-used-space/
     
     - GET /api/2.0/files/filesusedspace
     - Returns the storage space that documents take in each section of the portal, in bytes. The sections are My  documents, Trash, Rooms, Archive, and AI agents if that feature is on. They come in a fixed order. The  figures cover the whole portal, not the account of the caller. A file in the trash still takes space until the  trash is emptied. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call is read-only. The response does not include the portal quota or storage  outside documents.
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
     - returns: RequestBuilder<FilesStatisticsResultWrapper> 
     */
    open class func getFilesUsedSpaceWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FilesStatisticsResultWrapper> {
        let localVariablePath = "/api/2.0/files/filesusedspace"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FilesStatisticsResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get folder form filter
     
     See also:
     REST API Reference for getFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FormsItemArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FormsItemArrayWrapper {
        return try await getFolderWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get folder form filter
     
     See also:
     REST API Reference for getFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder/
     
     - GET /api/2.0/files/{folderId}/formfilter
     - Returns the fields of the completed forms in the Complete folder of a form-filling room. Each field has a  key and a value type. To filter by a field, pass a pair as `formsItemKey` and `formsItemType`  of `GET api/2.0/files/{folderId}`. That call then keeps only the completed forms whose field has a value.  Anyone can call it without signing in. The call is read-only. It reads the fields from the search index of  one completed form. So the list fills only after the portal indexes the first submitted form. For any other  folder, an unknown folder, or a folder without completed forms, the call returns an empty list.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FormsItemArrayWrapper> 
     */
    open class func getFolderWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FormsItemArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/formfilter"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FormsItemArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     * enum for parameter folderType
     */
    public enum FolderType_getFolderByFolderId: Int, Sendable, CaseIterable {
        case DEFAULT = 0
        case COMMON = 1
        case BUNCH = 2
        case TRASH = 3
        case USER = 5
        case SHARE = 6
        case Projects = 8
        case Favorites = 10
        case Recent = 11
        case Templates = 12
        case Privacy = 13
        case VirtualRooms = 14
        case FillingFormsRoom = 15
        case EditingRoom = 16
        case CustomRoom = 19
        case Archive = 20
        case ThirdpartyBackup = 21
        case PublicRoom = 22
        case ReadyFormFolder = 25
        case InProcessFormFolder = 26
        case FormFillingFolderDone = 27
        case FormFillingFolderInProgress = 28
        case VirtualDataRoom = 29
        case RoomTemplates = 30
        case AiRoom = 31
        case Knowledge = 32
        case ChatOutputs = 33
        case AiAgents = 34
        case DefaultTemplates = 35
        case Forms = 36
        case Ai = 37
        case InstructionsRoom = 38
        case KnowledgeRoom = 39
        case AiProjectRoom = 40
        case AiHub = 41
        case PrivateRooms = 42
    }

    /**
     Get a folder by ID
     
     See also:
     REST API Reference for getFolderByFolderId Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-by-folder-id/
     - parameter folderId: (path) The folder whose contents are listed. Each section root has an operation of its own, such as  `GET api/2.0/files/@my`, and every other folder is opened by the identifier a listing gave for it.      - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter sharedBy: (query) Restricts the listing to the entries this member shared, which narrows a shared listing down to what one  person handed out. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, spreadsheets, images or one type of room.  Omit it to list every kind the folder holds. (optional)     - parameter roomId: (query) Keeps only the entries that lie in this room, which matters when the listing being read gathers entries from  more than one of them. (optional)     - parameter folderType: (query) Keeps only the folders of these kinds, each given as the number of a folder type; it is how a listing is  narrowed down to, say, the form-filling folders of a room. (optional)     - parameter excludeSubject: (query) Turns `userIdOrGroupId` around: with true the entries of that member or group are the ones left out, with  false they are the only ones kept. (optional)     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)     - parameter withSubFolders: (query) Whether a narrowed request reaches into the subfolders: with true, which is what an omitted parameter means,  matching entries are gathered from the whole subtree, with false only the top level is read. It makes a  difference only once `filterType`, `userIdOrGroupId` or `filterValue` narrows the request, because an  unfiltered listing always shows the top level alone. (optional)     - parameter _extension: (query) Keeps only the files carrying one of these extensions, several of them separated by commas; the leading dot is  optional. (optional)     - parameter searchArea: (query) Which area a listing that spans several of them is taken from - the active rooms, the archive, the room  templates or the form-filling rooms. A folder that belongs to one area only settles the area itself and  ignores the parameter. (optional)     - parameter formsItemKey: (query) Keeps only the completed forms whose form field of this name holds a value. Take the name from  `GET api/2.0/files/{folderId}/formfilter`, and use it in the folder that gathers the completed copies of a  form-filling room. (optional)     - parameter formsItemType: (query) The kind of the form field named by `formsItemKey`, taken from the same list; the two are sent together. (optional)     - parameter count: (query) The size of one page of the listing. Pair it with `startIndex` to walk through the result, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. A recognized value other than `CustomOrder` is also saved as  the default order of the account and reused by later listings that omit the parameter. `CustomOrder` and a  value matching none of the fields leave that saved order in place. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. It is saved together with `sortBy` as the default order  of the account, unless `sortBy` is `CustomOrder`. (optional)     - parameter filterValue: (query) The search string the listing is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the folder unfiltered. (optional)     - parameter location: (query) Where the entries of a tag-based listing have to live to be kept: `Room` keeps what lies in a room,  `Documents` what lies in a personal section, and `Link` what was reached through an external link that is  still valid. It shapes the Favorites and Recent listings and does nothing in an ordinary folder. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  Supported for the rooms, the trash, the regular folders and the Shared with me, Recent and Favorites sections  (the third-party entries never carry metadata and are left out); the Templates and Private sections reject it with 400. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq (the whole value) or contains (a part of it); a number or a date field takes range with inclusive bounds,  or gt, gte, lt, lte with the single bound in value; a choice field takes in. A date-only bound covers the whole day,  so to:2026-06-30 includes the values stored on 30 June and gt:2026-06-30 starts after it.  A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}.  The same filter is taken as a typed request body by POST api/2.0/files/{folderId}/search. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderByFolderId(folderId: Int, userIdOrGroupId: UUID? = nil, sharedBy: UUID? = nil, filterType: FilterType? = nil, roomId: Int? = nil, folderType: [FolderType_getFolderByFolderId]? = nil, excludeSubject: Bool? = nil, applyFilterOption: ApplyFilterOption? = nil, withSubFolders: Bool? = nil, _extension: String? = nil, searchArea: SearchArea? = nil, formsItemKey: String? = nil, formsItemType: String? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, location: RequestLocation? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getFolderByFolderIdWithRequestBuilder(folderId: folderId, userIdOrGroupId: userIdOrGroupId, sharedBy: sharedBy, filterType: filterType, roomId: roomId, folderType: folderType, excludeSubject: excludeSubject, applyFilterOption: applyFilterOption, withSubFolders: withSubFolders, _extension: _extension, searchArea: searchArea, formsItemKey: formsItemKey, formsItemType: formsItemType, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, location: location, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a folder by ID
     
     See also:
     REST API Reference for getFolderByFolderId Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-by-folder-id/
     
     - GET /api/2.0/files/{folderId}
     - Returns one page of the contents of a folder. The response has the subfolders in `folders`, the files in  `files`, and the folder itself in `current`. The chain of parent folders is in `pathParts`. Requires read access  to the folder. Other callers get 403. Without signing in, a caller needs an external link to the folder. The  call changes data of the caller only. It clears the new-item marks of the folder. It also saves a valid `sortBy`  and `sortOrder` as the default order of the account. The `CustomOrder` value is not saved. It sorts by title  outside a room with indexing. You can repeat the call.  With a filter, the call searches the whole subtree by default. The AI rooms root, and the rooms root with  `searchArea` AiHub, list rooms only. An AI project lists no files or folders, with a `total` of 0. The text  filter also searches indexed document content. Indexing runs in the background, so a new file can be missing  from the results at first. Use `count` and `startIndex` to page through the result. The `total` field counts all  matching entries. To filter by metadata with a typed body, use `POST api/2.0/files/{folderId}/search`. The call  returns 400 for a wrong parameter type, a `count` out of range, or a negative `startIndex`. An invalid metadata  filter also returns 400. It also returns 400 if `roomId` is not a number but the folder ID is. It also returns  403 for a folder in the trash. If the folder does not exist, the call returns 404. For an anonymous caller, it  returns 403 instead. While the end-to-end encrypted rooms app is off, a private room and its items also return  404. If the connected storage of the folder does not answer or fails, the call returns 502.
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
     - parameter folderId: (path) The folder whose contents are listed. Each section root has an operation of its own, such as  `GET api/2.0/files/@my`, and every other folder is opened by the identifier a listing gave for it. 
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter sharedBy: (query) Restricts the listing to the entries this member shared, which narrows a shared listing down to what one  person handed out. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, spreadsheets, images or one type of room.  Omit it to list every kind the folder holds. (optional)
     - parameter roomId: (query) Keeps only the entries that lie in this room, which matters when the listing being read gathers entries from  more than one of them. (optional)
     - parameter folderType: (query) Keeps only the folders of these kinds, each given as the number of a folder type; it is how a listing is  narrowed down to, say, the form-filling folders of a room. (optional)
     - parameter excludeSubject: (query) Turns `userIdOrGroupId` around: with true the entries of that member or group are the ones left out, with  false they are the only ones kept. (optional)
     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)
     - parameter withSubFolders: (query) Whether a narrowed request reaches into the subfolders: with true, which is what an omitted parameter means,  matching entries are gathered from the whole subtree, with false only the top level is read. It makes a  difference only once `filterType`, `userIdOrGroupId` or `filterValue` narrows the request, because an  unfiltered listing always shows the top level alone. (optional)
     - parameter _extension: (query) Keeps only the files carrying one of these extensions, several of them separated by commas; the leading dot is  optional. (optional)
     - parameter searchArea: (query) Which area a listing that spans several of them is taken from - the active rooms, the archive, the room  templates or the form-filling rooms. A folder that belongs to one area only settles the area itself and  ignores the parameter. (optional)
     - parameter formsItemKey: (query) Keeps only the completed forms whose form field of this name holds a value. Take the name from  `GET api/2.0/files/{folderId}/formfilter`, and use it in the folder that gathers the completed copies of a  form-filling room. (optional)
     - parameter formsItemType: (query) The kind of the form field named by `formsItemKey`, taken from the same list; the two are sent together. (optional)
     - parameter count: (query) The size of one page of the listing. Pair it with `startIndex` to walk through the result, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. A recognized value other than `CustomOrder` is also saved as  the default order of the account and reused by later listings that omit the parameter. `CustomOrder` and a  value matching none of the fields leave that saved order in place. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. It is saved together with `sortBy` as the default order  of the account, unless `sortBy` is `CustomOrder`. (optional)
     - parameter filterValue: (query) The search string the listing is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the folder unfiltered. (optional)
     - parameter location: (query) Where the entries of a tag-based listing have to live to be kept: `Room` keeps what lies in a room,  `Documents` what lies in a personal section, and `Link` what was reached through an external link that is  still valid. It shapes the Favorites and Recent listings and does nothing in an ordinary folder. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  Supported for the rooms, the trash, the regular folders and the Shared with me, Recent and Favorites sections  (the third-party entries never carry metadata and are left out); the Templates and Private sections reject it with 400. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq (the whole value) or contains (a part of it); a number or a date field takes range with inclusive bounds,  or gt, gte, lt, lte with the single bound in value; a choice field takes in. A date-only bound covers the whole day,  so to:2026-06-30 includes the values stored on 30 June and gt:2026-06-30 starts after it.  A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}.  The same filter is taken as a typed request body by POST api/2.0/files/{folderId}/search. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getFolderByFolderIdWithRequestBuilder(folderId: Int, userIdOrGroupId: UUID? = nil, sharedBy: UUID? = nil, filterType: FilterType? = nil, roomId: Int? = nil, folderType: [FolderType_getFolderByFolderId]? = nil, excludeSubject: Bool? = nil, applyFilterOption: ApplyFilterOption? = nil, withSubFolders: Bool? = nil, _extension: String? = nil, searchArea: SearchArea? = nil, formsItemKey: String? = nil, formsItemType: String? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, location: RequestLocation? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sharedBy": (wrappedValue: sharedBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "roomId": (wrappedValue: roomId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "folderType": (wrappedValue: folderType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "excludeSubject": (wrappedValue: excludeSubject?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "applyFilterOption": (wrappedValue: applyFilterOption?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "withSubFolders": (wrappedValue: withSubFolders?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "extension": (wrappedValue: _extension?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "searchArea": (wrappedValue: searchArea?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "formsItemKey": (wrappedValue: formsItemKey?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "formsItemType": (wrappedValue: formsItemType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "location": (wrappedValue: location?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadataTemplateId": (wrappedValue: metadataTemplateId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadataFilters": (wrappedValue: metadataFilters?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "includeHiddenMetadata": (wrappedValue: includeHiddenMetadata?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Get a folder by ID (third-party storage)
     
     See also:
     REST API Reference for getFolderByFolderId Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-by-folder-id/
     - parameter folderId: (path) The folder whose contents are listed. Each section root has an operation of its own, such as  `GET api/2.0/files/@my`, and every other folder is opened by the identifier a listing gave for it.      - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter sharedBy: (query) Restricts the listing to the entries this member shared, which narrows a shared listing down to what one  person handed out. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, spreadsheets, images or one type of room.  Omit it to list every kind the folder holds. (optional)     - parameter roomId: (query) Keeps only the entries that lie in this room, which matters when the listing being read gathers entries from  more than one of them. (optional)     - parameter folderType: (query) Keeps only the folders of these kinds, each given as the number of a folder type; it is how a listing is  narrowed down to, say, the form-filling folders of a room. (optional)     - parameter excludeSubject: (query) Turns `userIdOrGroupId` around: with true the entries of that member or group are the ones left out, with  false they are the only ones kept. (optional)     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)     - parameter withSubFolders: (query) Whether a narrowed request reaches into the subfolders: with true, which is what an omitted parameter means,  matching entries are gathered from the whole subtree, with false only the top level is read. It makes a  difference only once `filterType`, `userIdOrGroupId` or `filterValue` narrows the request, because an  unfiltered listing always shows the top level alone. (optional)     - parameter _extension: (query) Keeps only the files carrying one of these extensions, several of them separated by commas; the leading dot is  optional. (optional)     - parameter searchArea: (query) Which area a listing that spans several of them is taken from - the active rooms, the archive, the room  templates or the form-filling rooms. A folder that belongs to one area only settles the area itself and  ignores the parameter. (optional)     - parameter formsItemKey: (query) Keeps only the completed forms whose form field of this name holds a value. Take the name from  `GET api/2.0/files/{folderId}/formfilter`, and use it in the folder that gathers the completed copies of a  form-filling room. (optional)     - parameter formsItemType: (query) The kind of the form field named by `formsItemKey`, taken from the same list; the two are sent together. (optional)     - parameter count: (query) The size of one page of the listing. Pair it with `startIndex` to walk through the result, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. A recognized value other than `CustomOrder` is also saved as  the default order of the account and reused by later listings that omit the parameter. `CustomOrder` and a  value matching none of the fields leave that saved order in place. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. It is saved together with `sortBy` as the default order  of the account, unless `sortBy` is `CustomOrder`. (optional)     - parameter filterValue: (query) The search string the listing is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the folder unfiltered. (optional)     - parameter location: (query) Where the entries of a tag-based listing have to live to be kept: `Room` keeps what lies in a room,  `Documents` what lies in a personal section, and `Link` what was reached through an external link that is  still valid. It shapes the Favorites and Recent listings and does nothing in an ordinary folder. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  Supported for the rooms, the trash, the regular folders and the Shared with me, Recent and Favorites sections  (the third-party entries never carry metadata and are left out); the Templates and Private sections reject it with 400. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq (the whole value) or contains (a part of it); a number or a date field takes range with inclusive bounds,  or gt, gte, lt, lte with the single bound in value; a choice field takes in. A date-only bound covers the whole day,  so to:2026-06-30 includes the values stored on 30 June and gt:2026-06-30 starts after it.  A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}.  The same filter is taken as a typed request body by POST api/2.0/files/{folderId}/search. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderByFolderId(folderId: String, userIdOrGroupId: UUID? = nil, sharedBy: UUID? = nil, filterType: FilterType? = nil, roomId: String? = nil, folderType: [FolderType_getFolderByFolderId]? = nil, excludeSubject: Bool? = nil, applyFilterOption: ApplyFilterOption? = nil, withSubFolders: Bool? = nil, _extension: String? = nil, searchArea: SearchArea? = nil, formsItemKey: String? = nil, formsItemType: String? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, location: RequestLocation? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderContentWrapper {
        return try await getFolderByFolderIdWithRequestBuilder(folderId: folderId, userIdOrGroupId: userIdOrGroupId, sharedBy: sharedBy, filterType: filterType, roomId: roomId, folderType: folderType, excludeSubject: excludeSubject, applyFilterOption: applyFilterOption, withSubFolders: withSubFolders, _extension: _extension, searchArea: searchArea, formsItemKey: formsItemKey, formsItemType: formsItemType, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, location: location, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a folder by ID (third-party storage)
     
     See also:
     REST API Reference for getFolderByFolderId Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-by-folder-id/
     
     - GET /api/2.0/files/{folderId}
     - Returns one page of the contents of a folder. The response has the subfolders in `folders`, the files in  `files`, and the folder itself in `current`. The chain of parent folders is in `pathParts`. Requires read access  to the folder. Other callers get 403. Without signing in, a caller needs an external link to the folder. The  call changes data of the caller only. It clears the new-item marks of the folder. It also saves a valid `sortBy`  and `sortOrder` as the default order of the account. The `CustomOrder` value is not saved. It sorts by title  outside a room with indexing. You can repeat the call.  With a filter, the call searches the whole subtree by default. The AI rooms root, and the rooms root with  `searchArea` AiHub, list rooms only. An AI project lists no files or folders, with a `total` of 0. The text  filter also searches indexed document content. Indexing runs in the background, so a new file can be missing  from the results at first. Use `count` and `startIndex` to page through the result. The `total` field counts all  matching entries. To filter by metadata with a typed body, use `POST api/2.0/files/{folderId}/search`. The call  returns 400 for a wrong parameter type, a `count` out of range, or a negative `startIndex`. An invalid metadata  filter also returns 400. It also returns 400 if `roomId` is not a number but the folder ID is. It also returns  403 for a folder in the trash. If the folder does not exist, the call returns 404. For an anonymous caller, it  returns 403 instead. While the end-to-end encrypted rooms app is off, a private room and its items also return  404. If the connected storage of the folder does not answer or fails, the call returns 502.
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
     - parameter folderId: (path) The folder whose contents are listed. Each section root has an operation of its own, such as  `GET api/2.0/files/@my`, and every other folder is opened by the identifier a listing gave for it. 
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter sharedBy: (query) Restricts the listing to the entries this member shared, which narrows a shared listing down to what one  person handed out. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, spreadsheets, images or one type of room.  Omit it to list every kind the folder holds. (optional)
     - parameter roomId: (query) Keeps only the entries that lie in this room, which matters when the listing being read gathers entries from  more than one of them. (optional)
     - parameter folderType: (query) Keeps only the folders of these kinds, each given as the number of a folder type; it is how a listing is  narrowed down to, say, the form-filling folders of a room. (optional)
     - parameter excludeSubject: (query) Turns `userIdOrGroupId` around: with true the entries of that member or group are the ones left out, with  false they are the only ones kept. (optional)
     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)
     - parameter withSubFolders: (query) Whether a narrowed request reaches into the subfolders: with true, which is what an omitted parameter means,  matching entries are gathered from the whole subtree, with false only the top level is read. It makes a  difference only once `filterType`, `userIdOrGroupId` or `filterValue` narrows the request, because an  unfiltered listing always shows the top level alone. (optional)
     - parameter _extension: (query) Keeps only the files carrying one of these extensions, several of them separated by commas; the leading dot is  optional. (optional)
     - parameter searchArea: (query) Which area a listing that spans several of them is taken from - the active rooms, the archive, the room  templates or the form-filling rooms. A folder that belongs to one area only settles the area itself and  ignores the parameter. (optional)
     - parameter formsItemKey: (query) Keeps only the completed forms whose form field of this name holds a value. Take the name from  `GET api/2.0/files/{folderId}/formfilter`, and use it in the folder that gathers the completed copies of a  form-filling room. (optional)
     - parameter formsItemType: (query) The kind of the form field named by `formsItemKey`, taken from the same list; the two are sent together. (optional)
     - parameter count: (query) The size of one page of the listing. Pair it with `startIndex` to walk through the result, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. A recognized value other than `CustomOrder` is also saved as  the default order of the account and reused by later listings that omit the parameter. `CustomOrder` and a  value matching none of the fields leave that saved order in place. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. It is saved together with `sortBy` as the default order  of the account, unless `sortBy` is `CustomOrder`. (optional)
     - parameter filterValue: (query) The search string the listing is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the folder unfiltered. (optional)
     - parameter location: (query) Where the entries of a tag-based listing have to live to be kept: `Room` keeps what lies in a room,  `Documents` what lies in a personal section, and `Link` what was reached through an external link that is  still valid. It shapes the Favorites and Recent listings and does nothing in an ordinary folder. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  Supported for the rooms, the trash, the regular folders and the Shared with me, Recent and Favorites sections  (the third-party entries never carry metadata and are left out); the Templates and Private sections reject it with 400. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq (the whole value) or contains (a part of it); a number or a date field takes range with inclusive bounds,  or gt, gte, lt, lte with the single bound in value; a choice field takes in. A date-only bound covers the whole day,  so to:2026-06-30 includes the values stored on 30 June and gt:2026-06-30 starts after it.  A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}.  The same filter is taken as a typed request body by POST api/2.0/files/{folderId}/search. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderContentWrapper> 
     */
    open class func getFolderByFolderIdWithRequestBuilder(folderId: String, userIdOrGroupId: UUID? = nil, sharedBy: UUID? = nil, filterType: FilterType? = nil, roomId: String? = nil, folderType: [FolderType_getFolderByFolderId]? = nil, excludeSubject: Bool? = nil, applyFilterOption: ApplyFilterOption? = nil, withSubFolders: Bool? = nil, _extension: String? = nil, searchArea: SearchArea? = nil, formsItemKey: String? = nil, formsItemType: String? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, location: RequestLocation? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderContentWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sharedBy": (wrappedValue: sharedBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "roomId": (wrappedValue: roomId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: false),
            "folderType": (wrappedValue: folderType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "excludeSubject": (wrappedValue: excludeSubject?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "applyFilterOption": (wrappedValue: applyFilterOption?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "withSubFolders": (wrappedValue: withSubFolders?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "extension": (wrappedValue: _extension?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "searchArea": (wrappedValue: searchArea?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "formsItemKey": (wrappedValue: formsItemKey?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "formsItemType": (wrappedValue: formsItemType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "location": (wrappedValue: location?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadataTemplateId": (wrappedValue: metadataTemplateId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "metadataFilters": (wrappedValue: metadataFilters?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "includeHiddenMetadata": (wrappedValue: includeHiddenMetadata?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderContentWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get folder history
     
     See also:
     REST API Reference for getFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-history/
     - parameter folderId: (path) The folder whose activity log is read; the log covers the folder itself and the entries inside it.      - parameter fromDate: (query) The earliest moment an entry may have, read in the time zone of the portal; left out, the log starts at the  oldest entry the portal still keeps. (optional)     - parameter toDate: (query) The latest moment an entry may have, read in the time zone of the portal; left out, the log ends at the newest  entry. (optional)     - parameter count: (query) How many history records one page covers. (optional)     - parameter startIndex: (query) How many history records to skip before the page begins, counted from the newest one. To take the next page,  add the page size to it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: HistoryArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderHistory(folderId: Int, fromDate: Date? = nil, toDate: Date? = nil, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> HistoryArrayWrapper {
        return try await getFolderHistoryWithRequestBuilder(folderId: folderId, fromDate: fromDate, toDate: toDate, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get folder history
     
     See also:
     REST API Reference for getFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-history/
     
     - GET /api/2.0/files/folder/{folderId}/log
     - Returns the history of a folder and of the entries inside it. Each record names the action, its time, and the  user who did it. The records of one action form one entry, and its other records are in `related`. The list  starts with the most recent entry. Paging with `startIndex` and `count` counts records, so a page can hold  fewer entries. The response headers carry the total number of records, and the body does not. Requires read  access to the folder. Other callers get 403. An AI project and the folders inside it have no history. For them  the call returns 403 to everyone. A caller who only fills forms in a form-filling folder sees only  the entries available to them. The call is read-only. If the folder does not exist,  the call returns 404. The call returns 400 if `count` is out of range or a date has a wrong format. To get  the history as a file, use `POST api/2.0/files/folder/{folderId}/log/report`.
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
     - parameter folderId: (path) The folder whose activity log is read; the log covers the folder itself and the entries inside it. 
     - parameter fromDate: (query) The earliest moment an entry may have, read in the time zone of the portal; left out, the log starts at the  oldest entry the portal still keeps. (optional)
     - parameter toDate: (query) The latest moment an entry may have, read in the time zone of the portal; left out, the log ends at the newest  entry. (optional)
     - parameter count: (query) How many history records one page covers. (optional)
     - parameter startIndex: (query) How many history records to skip before the page begins, counted from the newest one. To take the next page,  add the page size to it. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<HistoryArrayWrapper> 
     */
    open class func getFolderHistoryWithRequestBuilder(folderId: Int, fromDate: Date? = nil, toDate: Date? = nil, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<HistoryArrayWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/log"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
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
     Get folder information
     
     See also:
     REST API Reference for getFolderInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-info/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderInfo(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await getFolderInfoWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get folder information
     
     See also:
     REST API Reference for getFolderInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-info/
     
     - GET /api/2.0/files/folder/{folderId}
     - Returns the properties of one folder or room, without its contents. Requires read access to the folder. Other  callers get 403. Without signing in, a caller needs an external link to the folder. Without such a link, the  call returns 401. The call is read-only. It does not clear the new-item marks of the folder. If the folder does  not exist, the call returns 404. To list the contents, use `GET api/2.0/files/{folderId}`. To get the chain of  parent folders, use `GET api/2.0/files/folder/{folderId}/path`. While the end-to-end encrypted rooms app is off,  a private room and its items also return 404.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func getFolderInfoWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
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
     Get folder information (third-party storage)
     
     See also:
     REST API Reference for getFolderInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-info/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderInfo(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await getFolderInfoWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get folder information (third-party storage)
     
     See also:
     REST API Reference for getFolderInfo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-info/
     
     - GET /api/2.0/files/folder/{folderId}
     - Returns the properties of one folder or room, without its contents. Requires read access to the folder. Other  callers get 403. Without signing in, a caller needs an external link to the folder. Without such a link, the  call returns 401. The call is read-only. It does not clear the new-item marks of the folder. If the folder does  not exist, the call returns 404. To list the contents, use `GET api/2.0/files/{folderId}`. To get the chain of  parent folders, use `GET api/2.0/files/folder/{folderId}/path`. While the end-to-end encrypted rooms app is off,  a private room and its items also return 404.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func getFolderInfoWithRequestBuilder(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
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
     Get folder external links
     
     See also:
     REST API Reference for getFolderLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-links/
     - parameter id: (path) The folder or room whose external links are listed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderLinks(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getFolderLinksWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get folder external links
     
     See also:
     REST API Reference for getFolderLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-links/
     
     - GET /api/2.0/files/folder/{id}/links
     - Returns the external links of a folder or a room, including the primary link. The call returns at most the first  100 links, without paging. Requires read access if the folder is a room. Other callers get 403. A caller who can  read the room but may not see its links gets an empty list. In other folders, a caller who cannot manage links  gets an empty list. In a public room, an unreadable folder returns 403. So an empty list does not prove that the  folder has no links. The call is read-only. If the folder does not exist, the call returns 404. To change or  revoke a link, pass its ID to `PUT api/2.0/files/folder/{id}/links`. To get only the primary link, use `GET  api/2.0/files/folder/{id}/link`.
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
     - parameter id: (path) The folder or room whose external links are listed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getFolderLinksWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/links"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get folder external links (third-party storage)
     
     See also:
     REST API Reference for getFolderLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-links/
     - parameter id: (path) The folder or room whose external links are listed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderLinks(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareArrayWrapper {
        return try await getFolderLinksWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get folder external links (third-party storage)
     
     See also:
     REST API Reference for getFolderLinks Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-links/
     
     - GET /api/2.0/files/folder/{id}/links
     - Returns the external links of a folder or a room, including the primary link. The call returns at most the first  100 links, without paging. Requires read access if the folder is a room. Other callers get 403. A caller who can  read the room but may not see its links gets an empty list. In other folders, a caller who cannot manage links  gets an empty list. In a public room, an unreadable folder returns 403. So an empty list does not prove that the  folder has no links. The call is read-only. If the folder does not exist, the call returns 404. To change or  revoke a link, pass its ID to `PUT api/2.0/files/folder/{id}/links`. To get only the primary link, use `GET  api/2.0/files/folder/{id}/link`.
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
     - parameter id: (path) The folder or room whose external links are listed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareArrayWrapper> 
     */
    open class func getFolderLinksWithRequestBuilder(id: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareArrayWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/links"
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

        let localVariableRequestBuilder: RequestBuilder<FileShareArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the folder path
     
     See also:
     REST API Reference for getFolderPath Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-path/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderPath(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseArrayWrapper {
        return try await getFolderPathWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the folder path
     
     See also:
     REST API Reference for getFolderPath Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-path/
     
     - GET /api/2.0/files/folder/{folderId}/path
     - Returns the chain of folders from the section root down to the given folder. The folder itself is the last  entry. Use it for a breadcrumb trail or to find the section of a folder. Requires read access to the folder.  Other callers get 403. The call is read-only. The chain has only the folders that the caller can see. So a user  with access to a deep folder gets a shorter chain than the room manager. The call returns the whole chain,  without paging. If the folder does not exist, the call returns 404. To list the contents of a folder, use  `GET api/2.0/files/{folderId}`.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseArrayWrapper> 
     */
    open class func getFolderPathWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/path"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the folder path (third-party storage)
     
     See also:
     REST API Reference for getFolderPath Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-path/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderPath(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseArrayWrapper {
        return try await getFolderPathWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the folder path (third-party storage)
     
     See also:
     REST API Reference for getFolderPath Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-path/
     
     - GET /api/2.0/files/folder/{folderId}/path
     - Returns the chain of folders from the section root down to the given folder. The folder itself is the last  entry. Use it for a breadcrumb trail or to find the section of a folder. Requires read access to the folder.  Other callers get 403. The call is read-only. The chain has only the folders that the caller can see. So a user  with access to a deep folder gets a shorter chain than the room manager. The call returns the whole chain,  without paging. If the folder does not exist, the call returns 404. To list the contents of a folder, use  `GET api/2.0/files/{folderId}`.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseArrayWrapper> 
     */
    open class func getFolderPathWithRequestBuilder(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/path"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the folder primary external link
     
     See also:
     REST API Reference for getFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-primary-external-link/
     - parameter id: (path) The folder or room the operation addresses. A folder stored on the portal is numbered, while a folder in a  connected third-party account is named by an opaque string.      - parameter count: (query) How many entries at most to answer with, in the operations of this folder that return a list; an operation  that answers with a single object is not affected by it. (optional)     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderPrimaryExternalLink(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await getFolderPrimaryExternalLinkWithRequestBuilder(id: id, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the folder primary external link
     
     See also:
     REST API Reference for getFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-primary-external-link/
     
     - GET /api/2.0/files/folder/{id}/link
     - Returns the primary external link of a folder or a room, and creates it if the folder has none. A new link gives  read access, with no password and no expiry. Read the address from `sharedTo.shareLink`. Requires the right to  manage the links of the folder. Other callers get 403. The room manager has this right, but a user with read  access does not. In a private room, the call never creates a link and returns 403 if the folder has none. A  caller who is not signed in and has no external link gets 401. The first call can change data. Later calls are  read-only and return the same link. If the primary link was revoked, the call returns 404 and creates no new  one. If the folder does not exist, the call also returns 404. If a string `id` points to a storage account that  is not connected, the call returns 400. To list all external links of the folder, use `GET  api/2.0/files/folder/{id}/links`.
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
     - parameter id: (path) The folder or room the operation addresses. A folder stored on the portal is numbered, while a folder in a  connected third-party account is named by an opaque string. 
     - parameter count: (query) How many entries at most to answer with, in the operations of this folder that return a list; an operation  that answers with a single object is not affected by it. (optional)
     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func getFolderPrimaryExternalLinkWithRequestBuilder(id: Int, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/link"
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
     Get the folder primary external link (third-party storage)
     
     See also:
     REST API Reference for getFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-primary-external-link/
     - parameter id: (path) The folder or room the operation addresses. A folder stored on the portal is numbered, while a folder in a  connected third-party account is named by an opaque string.      - parameter count: (query) How many entries at most to answer with, in the operations of this folder that return a list; an operation  that answers with a single object is not affected by it. (optional)     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderPrimaryExternalLink(id: String, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await getFolderPrimaryExternalLinkWithRequestBuilder(id: id, count: count, startIndex: startIndex, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the folder primary external link (third-party storage)
     
     See also:
     REST API Reference for getFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-primary-external-link/
     
     - GET /api/2.0/files/folder/{id}/link
     - Returns the primary external link of a folder or a room, and creates it if the folder has none. A new link gives  read access, with no password and no expiry. Read the address from `sharedTo.shareLink`. Requires the right to  manage the links of the folder. Other callers get 403. The room manager has this right, but a user with read  access does not. In a private room, the call never creates a link and returns 403 if the folder has none. A  caller who is not signed in and has no external link gets 401. The first call can change data. Later calls are  read-only and return the same link. If the primary link was revoked, the call returns 404 and creates no new  one. If the folder does not exist, the call also returns 404. If a string `id` points to a storage account that  is not connected, the call returns 400. To list all external links of the folder, use `GET  api/2.0/files/folder/{id}/links`.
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
     - parameter id: (path) The folder or room the operation addresses. A folder stored on the portal is numbered, while a folder in a  connected third-party account is named by an opaque string. 
     - parameter count: (query) How many entries at most to answer with, in the operations of this folder that return a list; an operation  that answers with a single object is not affected by it. (optional)
     - parameter startIndex: (query) How many entries of such a list to skip before answering, used together with `count` to walk through it page  by page. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func getFolderPrimaryExternalLinkWithRequestBuilder(id: String, count: Int? = nil, startIndex: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/link"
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
     Get subfolders
     
     See also:
     REST API Reference for getFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folders/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolders(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseArrayWrapper {
        return try await getFoldersWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get subfolders
     
     See also:
     REST API Reference for getFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folders/
     
     - GET /api/2.0/files/{folderId}/subfolders
     - Returns the subfolders directly inside a folder, ordered by title. The list has no files and no contents of the  subfolders. Requires read access to the folder. Other callers get 403. The call is read-only, and it does not  clear the new-item marks. The list has only the subfolders that the caller can see. The call returns the  whole list in one response, without paging and filters. If the folder does not exist or was deleted for good, the call  returns 404. To page, filter, or get the files too, use `GET api/2.0/files/{folderId}`.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseArrayWrapper> 
     */
    open class func getFoldersWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/subfolders"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get subfolders (third-party storage)
     
     See also:
     REST API Reference for getFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folders/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolders(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseArrayWrapper {
        return try await getFoldersWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get subfolders (third-party storage)
     
     See also:
     REST API Reference for getFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folders/
     
     - GET /api/2.0/files/{folderId}/subfolders
     - Returns the subfolders directly inside a folder, ordered by title. The list has no files and no contents of the  subfolders. Requires read access to the folder. Other callers get 403. The call is read-only, and it does not  clear the new-item marks. The list has only the subfolders that the caller can see. The call returns the  whole list in one response, without paging and filters. If the folder does not exist or was deleted for good, the call  returns 404. To page, filter, or get the files too, use `GET api/2.0/files/{folderId}`.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseArrayWrapper> 
     */
    open class func getFoldersWithRequestBuilder(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/subfolders"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Forms section
     
     See also:
     REST API Reference for getFormsFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-forms-folder/
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The search string the section is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the section unfiltered. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFormsFolder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getFormsFolderWithRequestBuilder(userIdOrGroupId: userIdOrGroupId, filterType: filterType, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Forms section
     
     See also:
     REST API Reference for getFormsFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-forms-folder/
     
     - GET /api/2.0/files/@forms
     - Returns one page of the Forms section, the list of form-filling rooms that the caller can read. The  call does not open the rooms, so `files` is empty. To read a room, use `GET api/2.0/files/{folderId}` with  its ID. Any signed-in user can call it. The call is read-only, but a valid `sortBy` becomes the  account's default order. The `CustomOrder` value is not saved. The `total` field counts all matching rooms. The  call returns 400 if `metadataTemplateId` or `metadataFilters` names an unknown template or field, or has a  malformed condition. In `GET api/2.0/files/rooms`, these rooms show only when `searchArea` is `Forms`.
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
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)
     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The search string the section is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the section unfiltered. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getFormsFolderWithRequestBuilder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/@forms"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Get the My documents section
     
     See also:
     REST API Reference for getMyFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-my-folder/
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The text to search for in the section. Omit it to list the section unfiltered. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getMyFolder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, applyFilterOption: ApplyFilterOption? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getMyFolderWithRequestBuilder(userIdOrGroupId: userIdOrGroupId, filterType: filterType, applyFilterOption: applyFilterOption, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the My documents section
     
     See also:
     REST API Reference for getMyFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-my-folder/
     
     - GET /api/2.0/files/@my
     - Returns one page of the caller's personal My documents section. Other members  do not see its entries until the owner shares them. Any signed-in user can call it. A guest usually has no  personal section, and the call then returns 404. The call is read-only, but a valid `sortBy` becomes  the account's default order. The `CustomOrder` value is not saved. Without filters, the call lists only the top  level of the section. With `filterType`, `userIdOrGroupId`, `filterValue`, or a metadata filter, it searches the  whole section. It matches `filterValue` against titles and indexed document content. A new file can be missing  from that search until the portal indexes it. The `total` field counts all matching entries. The call returns  400 if `metadataTemplateId` or `metadataFilters` names an unknown template or field, or has a malformed  condition. To open a folder of the section, use `GET api/2.0/files/{folderId}`.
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
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)
     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)
     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The text to search for in the section. Omit it to list the section unfiltered. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getMyFolderWithRequestBuilder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, applyFilterOption: ApplyFilterOption? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/@my"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "applyFilterOption": (wrappedValue: applyFilterOption?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Get new folder items
     
     See also:
     REST API Reference for getNewFolderItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-folder-items/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getNewFolderItems(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseArrayWrapper {
        return try await getNewFolderItemsWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get new folder items
     
     See also:
     REST API Reference for getNewFolderItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-folder-items/
     
     - GET /api/2.0/files/{folderId}/news
     - Returns the entries of a folder that are new for the caller. These are files and folders created or changed  since the caller last opened the folder. The list starts with the most recently changed entry. Each user gets  their own list. Requires read access to the folder. Other callers get 403. The call is read-only. It does not  clear the new-item marks, so a repeated call returns the same entries. To clear them, open the folder with  `GET api/2.0/files/{folderId}`. A mark disappears when its entry is deleted or moved out of reach. The call  returns the whole list in one response, without paging and filters. It also returns 403 for a folder in the trash. If  the folder does not exist, the call returns 404.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseArrayWrapper> 
     */
    open class func getNewFolderItemsWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/news"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get new folder items (third-party storage)
     
     See also:
     REST API Reference for getNewFolderItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-folder-items/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileEntryBaseArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getNewFolderItems(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileEntryBaseArrayWrapper {
        return try await getNewFolderItemsWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get new folder items (third-party storage)
     
     See also:
     REST API Reference for getNewFolderItems Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-new-folder-items/
     
     - GET /api/2.0/files/{folderId}/news
     - Returns the entries of a folder that are new for the caller. These are files and folders created or changed  since the caller last opened the folder. The list starts with the most recently changed entry. Each user gets  their own list. Requires read access to the folder. Other callers get 403. The call is read-only. It does not  clear the new-item marks, so a repeated call returns the same entries. To clear them, open the folder with  `GET api/2.0/files/{folderId}`. A mark disappears when its entry is deleted or moved out of reach. The call  returns the whole list in one response, without paging and filters. It also returns 403 for a folder in the trash. If  the folder does not exist, the call returns 404.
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
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileEntryBaseArrayWrapper> 
     */
    open class func getNewFolderItemsWithRequestBuilder(folderId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileEntryBaseArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/news"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileEntryBaseArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the private rooms section
     
     See also:
     REST API Reference for getPrivateRoomsFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-private-rooms-folder/
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The search string the section is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the section unfiltered. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPrivateRoomsFolder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getPrivateRoomsFolderWithRequestBuilder(userIdOrGroupId: userIdOrGroupId, filterType: filterType, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the private rooms section
     
     See also:
     REST API Reference for getPrivateRoomsFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-private-rooms-folder/
     
     - GET /api/2.0/files/@encrypted
     - Returns the private rooms section: the flat list of end-to-end encrypted rooms the caller is a member of. Such  rooms are stored under the Rooms tree but are surfaced only here, so `GET api/2.0/files/rooms` leaves them out of  the active area and lists them when `searchArea` names the private rooms area instead. An administrator who is not  a member does not see a private room here either. The section is not expanded into room content, so `folders`  carries the rooms while `files` comes back empty; to read what is inside one of them, call  `GET api/2.0/files/{folderId}` with the room identifier. Nothing is modified, though passing `sortBy` saves the  requested order as the default order for this account. The `CustomOrder` value is not saved. `filterType`,  `filterValue`, `userIdOrGroupId` and the sorting parameters narrow and order the room list, `metadataTemplateId`  and `metadataFilters` keep only the rooms carrying the template and matching the conditions, `count` and  `startIndex` page through it, `total` reports how many rooms match the request in full, and `current` describes  the section folder itself. Archived private rooms stay in the archive area; narrow it with `privacyFilter` of  `GET api/2.0/files/rooms`.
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
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)
     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The search string the section is filtered by: it is matched as a substring of entry titles and, for files,  against the indexed document content as well. Omit it to list the section unfiltered. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getPrivateRoomsFolderWithRequestBuilder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/@encrypted"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Get the Recent section
     
     See also:
     REST API Reference for getRecentFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-recent-folder/
     - parameter userIdOrGroupId: (query) Restricts the listing to the files authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list the whole history. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of file, such as documents, spreadsheets or images. Omit it to list every  kind the history holds. (optional)     - parameter excludeSubject: (query) Inverts `userIdOrGroupId`: with `true` the files of that member or group are the ones left out of the listing  instead of the only ones kept. (optional)     - parameter applyFilterOption: (query) Accepted for compatibility with the other folder listings and ignored: the Recent section holds files only. (optional)     - parameter searchArea: (query) The section of the portal that the recent files must come from. `Active`, which is what an omitted parameter  means, stands for the personal sections and the rooms other than form-filling rooms; `Forms` stands for the  form-filling rooms. (optional)     - parameter _extension: (query) The file extensions the listing is limited to, matched against the end of the file name. The leading dot is  optional, and the parameter is repeated once per extension. (optional)     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The search string the history is filtered by: it is matched as a substring of file titles and against the  indexed document content as well. Omit it to list the whole history. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the recent files must be assigned to. On its own it narrows the listing to the files  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party files never carry metadata and are left out when the filter is set. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRecentFolder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, excludeSubject: Bool? = nil, applyFilterOption: ApplyFilterOption? = nil, searchArea: SearchArea? = nil, _extension: [String]? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getRecentFolderWithRequestBuilder(userIdOrGroupId: userIdOrGroupId, filterType: filterType, excludeSubject: excludeSubject, applyFilterOption: applyFilterOption, searchArea: searchArea, _extension: _extension, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Recent section
     
     See also:
     REST API Reference for getRecentFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-recent-folder/
     
     - GET /api/2.0/files/recent
     - Returns one page of the files that the caller opened recently. Each account has its own history, and the  section holds files only, so `folders` is empty. Any signed-in user can call it. The call is read-only, but  a valid `sortBy` becomes the account's default order. The `CustomOrder` value is not saved. The call always  sorts the list by the last opening time, newest first. So `sortBy` and `sortOrder` do not change the order here.  Without `searchArea`, or with `Active`, the call lists files from personal sections and rooms, except  form-filling rooms. With `searchArea` set to `Forms`, it lists only files from form-filling rooms. If  `searchArea` is `PrivateRooms`, the call returns 400. Any other `searchArea` value lists all recent files. The  call ignores `applyFilterOption`. The `total` field counts all matching files. The call also returns 400 if  `metadataTemplateId` or `metadataFilters` names an unknown template or field, or has a malformed condition. The  portal adds a file to the section when the caller opens it. To add a file without opening it, use `POST  api/2.0/files/file/{fileId}/recent`. To clear the history, use `DELETE api/2.0/files/recent`. This call works  whether `PUT api/2.0/files/displayrecent` shows or hides the section.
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
     - parameter userIdOrGroupId: (query) Restricts the listing to the files authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list the whole history. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of file, such as documents, spreadsheets or images. Omit it to list every  kind the history holds. (optional)
     - parameter excludeSubject: (query) Inverts `userIdOrGroupId`: with `true` the files of that member or group are the ones left out of the listing  instead of the only ones kept. (optional)
     - parameter applyFilterOption: (query) Accepted for compatibility with the other folder listings and ignored: the Recent section holds files only. (optional)
     - parameter searchArea: (query) The section of the portal that the recent files must come from. `Active`, which is what an omitted parameter  means, stands for the personal sections and the rooms other than form-filling rooms; `Forms` stands for the  form-filling rooms. (optional)
     - parameter _extension: (query) The file extensions the listing is limited to, matched against the end of the file name. The leading dot is  optional, and the parameter is repeated once per extension. (optional)
     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The search string the history is filtered by: it is matched as a substring of file titles and against the  indexed document content as well. Omit it to list the whole history. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the recent files must be assigned to. On its own it narrows the listing to the files  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party files never carry metadata and are left out when the filter is set. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getRecentFolderWithRequestBuilder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, excludeSubject: Bool? = nil, applyFilterOption: ApplyFilterOption? = nil, searchArea: SearchArea? = nil, _extension: [String]? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/recent"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "excludeSubject": (wrappedValue: excludeSubject?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "applyFilterOption": (wrappedValue: applyFilterOption?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "searchArea": (wrappedValue: searchArea?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "extension": (wrappedValue: _extension?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Get the folder history report generation status
     
     See also:
     REST API Reference for getReportFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-report-folder-history/
     - parameter folderId: (path) The ID of the folder that was passed to              `POST api/2.0/files/folder/{folderId}/log/report`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: DocumentBuilderTaskWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getReportFolderHistory(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> DocumentBuilderTaskWrapper {
        return try await getReportFolderHistoryWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the folder history report generation status
     
     See also:
     REST API Reference for getReportFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-report-folder-history/
     
     - GET /api/2.0/files/folder/{folderId}/log/report
     - Returns the state of the history report that the caller started for a folder. Each caller sees only their own  report. Any user with read access to the folder can call it, except a guest. Other callers get 403. For an AI  project and the folders inside it, the call returns 403. The call is read-only. This is the call to poll  after `POST api/2.0/files/folder/{folderId}/log/report`. Repeat it  until `isCompleted` is true. It becomes true however the job ends. If the job fails, `error` gives the reason.  After a success, `resultFileId`, `resultFileName`, and `resultFileUrl` name the file in My  documents. If the caller has no report for this folder, the response is empty. If the folder does not exist,  the call returns 404. It returns 402 if the login history and audit trail section is turned off for the  portal.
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
     - parameter folderId: (path) The ID of the folder that was passed to              `POST api/2.0/files/folder/{folderId}/log/report`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<DocumentBuilderTaskWrapper> 
     */
    open class func getReportFolderHistoryWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<DocumentBuilderTaskWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/log/report"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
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
     Get filtered sections
     
     See also:
     REST API Reference for getRootFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-root-folders/
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter filterType: (query) Narrows the content listed inside every returned section to a single kind of entry, such as documents, images  or one type of room. Omit it to list every kind the sections hold. (optional)     - parameter withoutTrash: (query) Set it to `true` to leave the Trash section out of the returned set of sections; with `false`, or when the  parameter is omitted, the section is returned whenever the account has one of its own. (optional)     - parameter count: (query) The size of the content page returned for each section separately, so a value of 1 yields one entry per  section rather than one entry in total. (optional)     - parameter startIndex: (query) The number of matching entries skipped in each section before its page begins; add `count` to it to ask for  the next page of every section. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The search string the content of every section is filtered by: it is matched as a substring of entry titles  and, for files, against the indexed document content as well. Omit it to list the sections unfiltered. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getRootFolders(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, withoutTrash: Bool? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentArrayWrapper {
        return try await getRootFoldersWithRequestBuilder(userIdOrGroupId: userIdOrGroupId, filterType: filterType, withoutTrash: withoutTrash, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get filtered sections
     
     See also:
     REST API Reference for getRootFolders Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-root-folders/
     
     - GET /api/2.0/files/@root
     - Returns every top-level section that the caller can see, each with its first page of content. Sections come  in this order: Favorites, Recent, Shared with me, My documents, Trash, Rooms, Forms, and  Archive. While the private rooms app is on, Private rooms comes before Archive. While AI access is on for  the portal, the AI agents and AI hub sections follow. AI hub lists at most five AI projects that the caller  created or was invited to. Pinned projects come first, then the others. Each group is sorted by `updated`,  newest first. The list has  Recent only after `PUT api/2.0/files/displayrecent` turns it on. It skips My documents if the account has  none, which is usual for a guest. To skip Trash, set `withoutTrash` to `true`. Any signed-in user can call  it. The call is read-only, but a valid `sortBy` becomes the account's default order. The `CustomOrder` value is  not saved. It does not clear new-item marks. The filters, `count`, and `startIndex` apply to each section except  AI hub. So `count=1` returns one entry per other section, each with its own `total`. For AI hub, `total` is the  number of listed projects. This is the most expensive listing of the module. When you need one section, read it  directly, for example with `GET api/2.0/files/@my`. The call returns 400 if `count` is outside its allowed  range.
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
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter filterType: (query) Narrows the content listed inside every returned section to a single kind of entry, such as documents, images  or one type of room. Omit it to list every kind the sections hold. (optional)
     - parameter withoutTrash: (query) Set it to `true` to leave the Trash section out of the returned set of sections; with `false`, or when the  parameter is omitted, the section is returned whenever the account has one of its own. (optional)
     - parameter count: (query) The size of the content page returned for each section separately, so a value of 1 yields one entry per  section rather than one entry in total. (optional)
     - parameter startIndex: (query) The number of matching entries skipped in each section before its page begins; add `count` to it to ask for  the next page of every section. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The search string the content of every section is filtered by: it is matched as a substring of entry titles  and, for files, against the indexed document content as well. Omit it to list the sections unfiltered. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentArrayWrapper> 
     */
    open class func getRootFoldersWithRequestBuilder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, withoutTrash: Bool? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentArrayWrapper> {
        let localVariablePath = "/api/2.0/files/@root"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "withoutTrash": (wrappedValue: withoutTrash?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "fields": fields,
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderContentArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the Trash section
     
     See also:
     REST API Reference for getTrashFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-trash-folder/
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)     - parameter filterValue: (query) The text to search for in the section. Omit it to list the section unfiltered. (optional)     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTrashFolder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, applyFilterOption: ApplyFilterOption? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await getTrashFolderWithRequestBuilder(userIdOrGroupId: userIdOrGroupId, filterType: filterType, applyFilterOption: applyFilterOption, count: count, startIndex: startIndex, sortBy: sortBy, sortOrder: sortOrder, filterValue: filterValue, metadataTemplateId: metadataTemplateId, metadataFilters: metadataFilters, includeHiddenMetadata: includeHiddenMetadata, fields: fields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the Trash section
     
     See also:
     REST API Reference for getTrashFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-trash-folder/
     
     - GET /api/2.0/files/@trash
     - Returns one page of the caller's Trash section, which holds the entries that this account deleted. Each  account has its own trash. Any signed-in user can call it. An account without its own trash gets 404. The call  is read-only, but a valid `sortBy` becomes the account's default order. The `CustomOrder` value is not saved.  The call lists only the top level, so it does not expand deleted folders. It matches `filterValue` against  titles only, not document content. The `total` field counts all matching entries. The call returns 400 if  `metadataTemplateId` or `metadataFilters` names an unknown template or field, or has a malformed condition. To  restore an entry, move it with `PUT api/2.0/files/fileops/move`. To delete all entries for good, use `PUT  api/2.0/files/fileops/emptytrash`. Both calls start a background job. Then repeat `GET api/2.0/files/fileops`  until `finished` is true.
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
     - parameter userIdOrGroupId: (query) Restricts the listing to the entries authored by this portal member, or by the members of this group; the same  parameter accepts either kind of identifier. Omit it to list everything the caller can read. (optional)
     - parameter filterType: (query) Narrows the listing to a single kind of entry, such as documents, images or one type of room. Omit it to list  every kind the section holds. (optional)
     - parameter applyFilterOption: (query) Chooses which half of the listing `filterType` and `filterValue` are applied to: with `Files` the folders come  back unfiltered, with `Folders` the files do, and with `All` both halves are filtered. (optional)
     - parameter count: (query) The size of one page of section content. Pair it with `startIndex` to walk the listing, and compare the two  with `total` in the response to see when the last page has been read. (optional)
     - parameter startIndex: (query) The number of matching entries to skip before the returned page begins; add `count` to it to ask for the next  page. (optional)
     - parameter sortBy: (query) The name of the field the entries are ordered by, matched case-insensitively against the file sort fields:  `DateAndTime`, `AZ`, `Size`, `Author`, `Type`, `New`, `DateAndTimeCreation`, `RoomType`, `Tags`, `Room`,  `CustomOrder`, `LastOpened` and `UsedSpace`. Omit it to use the saved default order of the account. (optional)
     - parameter sortOrder: (query) The direction in which the `sortBy` field is ordered. (optional)
     - parameter filterValue: (query) The text to search for in the section. Omit it to list the section unfiltered. (optional)
     - parameter metadataTemplateId: (query) The ID of the metadata template the entries must be assigned to. On its own it narrows the listing to the entries  carrying the template; together with the metadata filters it also pins the template the filtered fields belong to.  The third-party entries never carry metadata and are left out when the filter is set. (optional)
     - parameter metadataFilters: (query) The URL-encoded JSON array of the metadata filter conditions,  e.g. [{fieldId:1,op:contains,value:ACME},{fieldId:2,op:range,from:2026-01-01,to:2026-06-30},{fieldId:3,op:in,optionIds:[...]}].  A string field takes eq or contains; a number or a date field takes range with inclusive bounds, or gt, gte, lt, lte with the bound in value;  a date-only bound covers the whole day. A custom field is addressed by its name instead of the fieldId: {name:Client,op:eq,value:ACME}. (optional)
     - parameter includeHiddenMetadata: (query) Whether the text search, and the metadataMatches it reports, also look at the values of the hidden metadata  templates (created with visible false for the metadata a service keeps for itself, which the web client never  shows). False, the default, leaves them out, so an entry is not found by such a value; true takes them in.  metadataTemplateId and metadataFilters are not concerned: a hidden template or field named there is searched  either way. (optional)
     - parameter fields: (header) A comma-separated list of the response fields to return (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func getTrashFolderWithRequestBuilder(userIdOrGroupId: UUID? = nil, filterType: FilterType? = nil, applyFilterOption: ApplyFilterOption? = nil, count: Int? = nil, startIndex: Int? = nil, sortBy: String? = nil, sortOrder: SortOrder? = nil, filterValue: String? = nil, metadataTemplateId: Int? = nil, metadataFilters: String? = nil, includeHiddenMetadata: Bool? = nil, fields: String? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        let localVariablePath = "/api/2.0/files/@trash"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "userIdOrGroupId": (wrappedValue: userIdOrGroupId?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterType": (wrappedValue: filterType?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "applyFilterOption": (wrappedValue: applyFilterOption?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "count": (wrappedValue: count?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "startIndex": (wrappedValue: startIndex?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortBy": (wrappedValue: sortBy?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "sortOrder": (wrappedValue: sortOrder?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "filterValue": (wrappedValue: filterValue?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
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
     Insert a file
     
     See also:
     REST API Reference for insertFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/insert-file/
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not.      - parameter insertFileFile: (form) The content to store, sent as a `multipart/form-data` part. The same content may instead be sent as the raw  request body, which is what a client that cannot build a form does; when both are present the form part wins. (optional)     - parameter insertFileTitle: (form) The name to store the file under, extension included. It wins over the name of the uploaded part, which is the  reason to choose this operation over the plain upload, and it is the only name available when the content  arrives as a raw body. Characters a title cannot hold are replaced with underscores and the name is cut to 170  characters before the file is stored. (optional)     - parameter insertFileCreateNewIfExist: (form) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)     - parameter insertFileKeepConvertStatus: (form) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)     - parameter insertFileStreamCanRead: (form)  (optional)     - parameter insertFileStreamCanWrite: (form)  (optional)     - parameter insertFileStreamCanSeek: (form)  (optional)     - parameter insertFileStreamCanTimeout: (form)  (optional)     - parameter insertFileStreamLength: (form)  (optional)     - parameter insertFileStreamPosition: (form)  (optional)     - parameter insertFileStreamReadTimeout: (form)  (optional)     - parameter insertFileStreamWriteTimeout: (form)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func insertFile(folderId: Int, insertFileFile: URL? = nil, insertFileTitle: String? = nil, insertFileCreateNewIfExist: Bool? = nil, insertFileKeepConvertStatus: Bool? = nil, insertFileStreamCanRead: Bool? = nil, insertFileStreamCanWrite: Bool? = nil, insertFileStreamCanSeek: Bool? = nil, insertFileStreamCanTimeout: Bool? = nil, insertFileStreamLength: Int64? = nil, insertFileStreamPosition: Int64? = nil, insertFileStreamReadTimeout: Int? = nil, insertFileStreamWriteTimeout: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await insertFileWithRequestBuilder(folderId: folderId, insertFileFile: insertFileFile, insertFileTitle: insertFileTitle, insertFileCreateNewIfExist: insertFileCreateNewIfExist, insertFileKeepConvertStatus: insertFileKeepConvertStatus, insertFileStreamCanRead: insertFileStreamCanRead, insertFileStreamCanWrite: insertFileStreamCanWrite, insertFileStreamCanSeek: insertFileStreamCanSeek, insertFileStreamCanTimeout: insertFileStreamCanTimeout, insertFileStreamLength: insertFileStreamLength, insertFileStreamPosition: insertFileStreamPosition, insertFileStreamReadTimeout: insertFileStreamReadTimeout, insertFileStreamWriteTimeout: insertFileStreamWriteTimeout, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Insert a file
     
     See also:
     REST API Reference for insertFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/insert-file/
     
     - POST /api/2.0/files/{folderId}/insert
     - Uploads a file to the folder in one request and names it by `title`. The content can be a multipart part or  the raw request body. To name the file by the uploaded part, use `POST api/2.0/files/{folderId}/upload`.  Requires the right to create content in the folder. Other callers get 403. In a room, its owner, room managers,  and content creators have it. A guest has it there only as a content creator. In My documents, the owner and  anyone with read and write access to the folder have it. A section root, an archived or private room, and an  AI agent or AI project root also return 403. The call changes data. It removes characters that a title cannot  have and shortens a long name. If the folder has a file with this name, `createNewIfExist` true stores a copy  with a numeric suffix. With false, the call adds a new version to that file if the caller can edit it.  Otherwise, it stores a second file with the same name. A guest never adds a version this way. So a repeated  call adds another version or another file. A `version` above 1 in the response means that the call added a  version. The portal converts some formats in the background after the upload. To read that result with  `GET api/2.0/files/file/{fileId}/checkconversion`, pass `keepConvertStatus`. A missing folder returns 404.  The call returns 402 if the file is over the upload limit or a storage quota. If the installation does not  allow uploads with this extension, the call returns 415. If the file is not a PDF and the room is a  form-filling room, the call returns 403. To upload a large file, use `POST api/2.0/files/{folderId}/session`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` and `file.uploaded` webhooks for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not. 
     - parameter insertFileFile: (form) The content to store, sent as a `multipart/form-data` part. The same content may instead be sent as the raw  request body, which is what a client that cannot build a form does; when both are present the form part wins. (optional)
     - parameter insertFileTitle: (form) The name to store the file under, extension included. It wins over the name of the uploaded part, which is the  reason to choose this operation over the plain upload, and it is the only name available when the content  arrives as a raw body. Characters a title cannot hold are replaced with underscores and the name is cut to 170  characters before the file is stored. (optional)
     - parameter insertFileCreateNewIfExist: (form) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)
     - parameter insertFileKeepConvertStatus: (form) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)
     - parameter insertFileStreamCanRead: (form)  (optional)
     - parameter insertFileStreamCanWrite: (form)  (optional)
     - parameter insertFileStreamCanSeek: (form)  (optional)
     - parameter insertFileStreamCanTimeout: (form)  (optional)
     - parameter insertFileStreamLength: (form)  (optional)
     - parameter insertFileStreamPosition: (form)  (optional)
     - parameter insertFileStreamReadTimeout: (form)  (optional)
     - parameter insertFileStreamWriteTimeout: (form)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func insertFileWithRequestBuilder(folderId: Int, insertFileFile: URL? = nil, insertFileTitle: String? = nil, insertFileCreateNewIfExist: Bool? = nil, insertFileKeepConvertStatus: Bool? = nil, insertFileStreamCanRead: Bool? = nil, insertFileStreamCanWrite: Bool? = nil, insertFileStreamCanSeek: Bool? = nil, insertFileStreamCanTimeout: Bool? = nil, insertFileStreamLength: Int64? = nil, insertFileStreamPosition: Int64? = nil, insertFileStreamReadTimeout: Int? = nil, insertFileStreamWriteTimeout: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/insert"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "insertFile.file": insertFileFile?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.title": insertFileTitle?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.createNewIfExist": insertFileCreateNewIfExist?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.keepConvertStatus": insertFileKeepConvertStatus?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canRead": insertFileStreamCanRead?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canWrite": insertFileStreamCanWrite?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canSeek": insertFileStreamCanSeek?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canTimeout": insertFileStreamCanTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.length": insertFileStreamLength?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.position": insertFileStreamPosition?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.readTimeout": insertFileStreamReadTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.writeTimeout": insertFileStreamWriteTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Insert a file (third-party storage)
     
     See also:
     REST API Reference for insertFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/insert-file/
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not.      - parameter insertFileFile: (form) The content to store, sent as a `multipart/form-data` part. The same content may instead be sent as the raw  request body, which is what a client that cannot build a form does; when both are present the form part wins. (optional)     - parameter insertFileTitle: (form) The name to store the file under, extension included. It wins over the name of the uploaded part, which is the  reason to choose this operation over the plain upload, and it is the only name available when the content  arrives as a raw body. Characters a title cannot hold are replaced with underscores and the name is cut to 170  characters before the file is stored. (optional)     - parameter insertFileCreateNewIfExist: (form) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)     - parameter insertFileKeepConvertStatus: (form) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)     - parameter insertFileStreamCanRead: (form)  (optional)     - parameter insertFileStreamCanWrite: (form)  (optional)     - parameter insertFileStreamCanSeek: (form)  (optional)     - parameter insertFileStreamCanTimeout: (form)  (optional)     - parameter insertFileStreamLength: (form)  (optional)     - parameter insertFileStreamPosition: (form)  (optional)     - parameter insertFileStreamReadTimeout: (form)  (optional)     - parameter insertFileStreamWriteTimeout: (form)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func insertFile(folderId: String, insertFileFile: URL? = nil, insertFileTitle: String? = nil, insertFileCreateNewIfExist: Bool? = nil, insertFileKeepConvertStatus: Bool? = nil, insertFileStreamCanRead: Bool? = nil, insertFileStreamCanWrite: Bool? = nil, insertFileStreamCanSeek: Bool? = nil, insertFileStreamCanTimeout: Bool? = nil, insertFileStreamLength: Int64? = nil, insertFileStreamPosition: Int64? = nil, insertFileStreamReadTimeout: Int? = nil, insertFileStreamWriteTimeout: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileWrapper {
        return try await insertFileWithRequestBuilder(folderId: folderId, insertFileFile: insertFileFile, insertFileTitle: insertFileTitle, insertFileCreateNewIfExist: insertFileCreateNewIfExist, insertFileKeepConvertStatus: insertFileKeepConvertStatus, insertFileStreamCanRead: insertFileStreamCanRead, insertFileStreamCanWrite: insertFileStreamCanWrite, insertFileStreamCanSeek: insertFileStreamCanSeek, insertFileStreamCanTimeout: insertFileStreamCanTimeout, insertFileStreamLength: insertFileStreamLength, insertFileStreamPosition: insertFileStreamPosition, insertFileStreamReadTimeout: insertFileStreamReadTimeout, insertFileStreamWriteTimeout: insertFileStreamWriteTimeout, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Insert a file (third-party storage)
     
     See also:
     REST API Reference for insertFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/insert-file/
     
     - POST /api/2.0/files/{folderId}/insert
     - Uploads a file to the folder in one request and names it by `title`. The content can be a multipart part or  the raw request body. To name the file by the uploaded part, use `POST api/2.0/files/{folderId}/upload`.  Requires the right to create content in the folder. Other callers get 403. In a room, its owner, room managers,  and content creators have it. A guest has it there only as a content creator. In My documents, the owner and  anyone with read and write access to the folder have it. A section root, an archived or private room, and an  AI agent or AI project root also return 403. The call changes data. It removes characters that a title cannot  have and shortens a long name. If the folder has a file with this name, `createNewIfExist` true stores a copy  with a numeric suffix. With false, the call adds a new version to that file if the caller can edit it.  Otherwise, it stores a second file with the same name. A guest never adds a version this way. So a repeated  call adds another version or another file. A `version` above 1 in the response means that the call added a  version. The portal converts some formats in the background after the upload. To read that result with  `GET api/2.0/files/file/{fileId}/checkconversion`, pass `keepConvertStatus`. A missing folder returns 404.  The call returns 402 if the file is over the upload limit or a storage quota. If the installation does not  allow uploads with this extension, the call returns 415. If the file is not a PDF and the room is a  form-filling room, the call returns 403. To upload a large file, use `POST api/2.0/files/{folderId}/session`.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` and `file.uploaded` webhooks for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not. 
     - parameter insertFileFile: (form) The content to store, sent as a `multipart/form-data` part. The same content may instead be sent as the raw  request body, which is what a client that cannot build a form does; when both are present the form part wins. (optional)
     - parameter insertFileTitle: (form) The name to store the file under, extension included. It wins over the name of the uploaded part, which is the  reason to choose this operation over the plain upload, and it is the only name available when the content  arrives as a raw body. Characters a title cannot hold are replaced with underscores and the name is cut to 170  characters before the file is stored. (optional)
     - parameter insertFileCreateNewIfExist: (form) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)
     - parameter insertFileKeepConvertStatus: (form) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)
     - parameter insertFileStreamCanRead: (form)  (optional)
     - parameter insertFileStreamCanWrite: (form)  (optional)
     - parameter insertFileStreamCanSeek: (form)  (optional)
     - parameter insertFileStreamCanTimeout: (form)  (optional)
     - parameter insertFileStreamLength: (form)  (optional)
     - parameter insertFileStreamPosition: (form)  (optional)
     - parameter insertFileStreamReadTimeout: (form)  (optional)
     - parameter insertFileStreamWriteTimeout: (form)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileWrapper> 
     */
    open class func insertFileWithRequestBuilder(folderId: String, insertFileFile: URL? = nil, insertFileTitle: String? = nil, insertFileCreateNewIfExist: Bool? = nil, insertFileKeepConvertStatus: Bool? = nil, insertFileStreamCanRead: Bool? = nil, insertFileStreamCanWrite: Bool? = nil, insertFileStreamCanSeek: Bool? = nil, insertFileStreamCanTimeout: Bool? = nil, insertFileStreamLength: Int64? = nil, insertFileStreamPosition: Int64? = nil, insertFileStreamReadTimeout: Int? = nil, insertFileStreamWriteTimeout: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/insert"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "insertFile.file": insertFileFile?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.title": insertFileTitle?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.createNewIfExist": insertFileCreateNewIfExist?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.keepConvertStatus": insertFileKeepConvertStatus?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canRead": insertFileStreamCanRead?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canWrite": insertFileStreamCanWrite?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canSeek": insertFileStreamCanSeek?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.canTimeout": insertFileStreamCanTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.length": insertFileStreamLength?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.position": insertFileStreamPosition?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.readTimeout": insertFileStreamReadTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "insertFile.stream.writeTimeout": insertFileStreamWriteTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Insert a file into My documents
     
     See also:
     REST API Reference for insertFileToMyFromBody Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/insert-file-to-my-from-body/
     - parameter file: (form) The content to store, sent as a `multipart/form-data` part. The same content may instead be sent as the raw  request body, which is what a client that cannot build a form does; when both are present the form part wins. (optional)     - parameter title: (form) The name to store the file under, extension included. It wins over the name of the uploaded part, which is the  reason to choose this operation over the plain upload, and it is the only name available when the content  arrives as a raw body. Characters a title cannot hold are replaced with underscores and the name is cut to 170  characters before the file is stored. (optional)     - parameter createNewIfExist: (form) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)     - parameter keepConvertStatus: (form) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)     - parameter streamCanRead: (form)  (optional)     - parameter streamCanWrite: (form)  (optional)     - parameter streamCanSeek: (form)  (optional)     - parameter streamCanTimeout: (form)  (optional)     - parameter streamLength: (form)  (optional)     - parameter streamPosition: (form)  (optional)     - parameter streamReadTimeout: (form)  (optional)     - parameter streamWriteTimeout: (form)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func insertFileToMyFromBody(file: URL? = nil, title: String? = nil, createNewIfExist: Bool? = nil, keepConvertStatus: Bool? = nil, streamCanRead: Bool? = nil, streamCanWrite: Bool? = nil, streamCanSeek: Bool? = nil, streamCanTimeout: Bool? = nil, streamLength: Int64? = nil, streamPosition: Int64? = nil, streamReadTimeout: Int? = nil, streamWriteTimeout: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await insertFileToMyFromBodyWithRequestBuilder(file: file, title: title, createNewIfExist: createNewIfExist, keepConvertStatus: keepConvertStatus, streamCanRead: streamCanRead, streamCanWrite: streamCanWrite, streamCanSeek: streamCanSeek, streamCanTimeout: streamCanTimeout, streamLength: streamLength, streamPosition: streamPosition, streamReadTimeout: streamReadTimeout, streamWriteTimeout: streamWriteTimeout, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Insert a file into My documents
     
     See also:
     REST API Reference for insertFileToMyFromBody Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/insert-file-to-my-from-body/
     
     - POST /api/2.0/files/@my/insert
     - Stores one file in My documents of the caller and returns it. Send the content as a `multipart/form-data` part  or as the raw request body. The call names the file by `title`, not by the name of the part. Any signed-in  user can call it, except a guest. A guest has no My documents, so the call returns 404. If the account cannot  create files there, the call returns 403. The call changes data. By default, a file with the same title gets a  new version. If that file is locked or open in the editor, the call stores a second file with the same title.  With `createNewIfExist` set to true, the call adds a numeric suffix to the new title. Do not repeat the call.  Each call adds a version or a file. The portal queues the conversion of the formats in `extsMustConvert` of  `GET api/2.0/files/settings`. The call returns 402 if the file is over the size limit of one request or the  storage quota. Send a large file through `POST api/2.0/files/{folderId}/upload/create_session`. If the  installation does not allow the file extension, the call returns 415. To store a file in another folder, use  `POST api/2.0/files/{folderId}/insert`.  Raises the `file.created` and `file.uploaded` webhooks for a new file and for a new version of an existing file.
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
     - parameter file: (form) The content to store, sent as a `multipart/form-data` part. The same content may instead be sent as the raw  request body, which is what a client that cannot build a form does; when both are present the form part wins. (optional)
     - parameter title: (form) The name to store the file under, extension included. It wins over the name of the uploaded part, which is the  reason to choose this operation over the plain upload, and it is the only name available when the content  arrives as a raw body. Characters a title cannot hold are replaced with underscores and the name is cut to 170  characters before the file is stored. (optional)
     - parameter createNewIfExist: (form) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)
     - parameter keepConvertStatus: (form) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)
     - parameter streamCanRead: (form)  (optional)
     - parameter streamCanWrite: (form)  (optional)
     - parameter streamCanSeek: (form)  (optional)
     - parameter streamCanTimeout: (form)  (optional)
     - parameter streamLength: (form)  (optional)
     - parameter streamPosition: (form)  (optional)
     - parameter streamReadTimeout: (form)  (optional)
     - parameter streamWriteTimeout: (form)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func insertFileToMyFromBodyWithRequestBuilder(file: URL? = nil, title: String? = nil, createNewIfExist: Bool? = nil, keepConvertStatus: Bool? = nil, streamCanRead: Bool? = nil, streamCanWrite: Bool? = nil, streamCanSeek: Bool? = nil, streamCanTimeout: Bool? = nil, streamLength: Int64? = nil, streamPosition: Int64? = nil, streamReadTimeout: Int? = nil, streamWriteTimeout: Int? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        let localVariablePath = "/api/2.0/files/@my/insert"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "file": file?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "title": title?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "createNewIfExist": createNewIfExist?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "keepConvertStatus": keepConvertStatus?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.canRead": streamCanRead?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.canWrite": streamCanWrite?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.canSeek": streamCanSeek?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.canTimeout": streamCanTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.length": streamLength?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.position": streamPosition?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.readTimeout": streamReadTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
            "stream.writeTimeout": streamWriteTimeout?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Rename a folder
     
     See also:
     REST API Reference for renameFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/rename-folder/
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title.      - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func renameFolder(folderId: Int, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await renameFolderWithRequestBuilder(folderId: folderId, createFolderRequest: createFolderRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Rename a folder
     
     See also:
     REST API Reference for renameFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/rename-folder/
     
     - PUT /api/2.0/files/folder/{folderId}
     - Renames a folder or a room. Requires the right to rename the folder. Other callers get 403. The room manager, a  content creator who owns the folder, and the owner of a personal section have this right. For a room, the  call requires the right to edit the room. A guest gets 403 in any case. The call changes data. If the title is  the same as the current one, the call changes nothing, so you can repeat it. In a connected storage, the  folder ID can change with the title. So take the ID from the response. The call returns 400 if the title is  empty, has only spaces, or is too long. It also returns 403 for a folder in the trash or in the archive. If  the folder does not exist, the call returns 404. To change the other settings of a room, use  `PUT api/2.0/files/rooms/{id}`. If the folder is in a full connected storage other than SharePoint, the call  can return 400. The user has to free up space there first.  Raises the `folder.updated` webhook when the title changes. Raises the `room.updated` webhook instead when the folder is a room. Raises the `agent.updated` webhook instead when it is an AI agent. Raises the `skillSet.updated` webhook instead when it is a skill set. Raises the `knowledgeBase.updated` webhook instead when it is a knowledge base.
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
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title. 
     - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func renameFolderWithRequestBuilder(folderId: Int, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createFolderRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Rename a folder (third-party storage)
     
     See also:
     REST API Reference for renameFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/rename-folder/
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title.      - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func renameFolder(folderId: String, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await renameFolderWithRequestBuilder(folderId: folderId, createFolderRequest: createFolderRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Rename a folder (third-party storage)
     
     See also:
     REST API Reference for renameFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/rename-folder/
     
     - PUT /api/2.0/files/folder/{folderId}
     - Renames a folder or a room. Requires the right to rename the folder. Other callers get 403. The room manager, a  content creator who owns the folder, and the owner of a personal section have this right. For a room, the  call requires the right to edit the room. A guest gets 403 in any case. The call changes data. If the title is  the same as the current one, the call changes nothing, so you can repeat it. In a connected storage, the  folder ID can change with the title. So take the ID from the response. The call returns 400 if the title is  empty, has only spaces, or is too long. It also returns 403 for a folder in the trash or in the archive. If  the folder does not exist, the call returns 404. To change the other settings of a room, use  `PUT api/2.0/files/rooms/{id}`. If the folder is in a full connected storage other than SharePoint, the call  can return 400. The user has to free up space there first.  Raises the `folder.updated` webhook when the title changes. Raises the `room.updated` webhook instead when the folder is a room. Raises the `agent.updated` webhook instead when it is an AI agent. Raises the `skillSet.updated` webhook instead when it is a skill set. Raises the `knowledgeBase.updated` webhook instead when it is a knowledge base.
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
     - parameter folderId: (path) The folder the request is addressed to: when a folder is created it is the parent that receives the new  folder, and when a folder is renamed it is the folder that gets the new title. 
     - parameter createFolderRequest: (body) The title carried by the request body. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func renameFolderWithRequestBuilder(folderId: String, createFolderRequest: CreateFolderRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createFolderRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Search a folder by metadata
     
     See also:
     REST API Reference for searchFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/search-folder/
     - parameter folderId: (path) The folder or room to search in; take the id from a listing such as `GET api/2.0/files/@root`. A numeric id  addresses a folder of the portal, a string one a folder in a connected third-party storage.      - parameter folderMetadataSearch: (body) The search parameters. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func searchFolder(folderId: Int, folderMetadataSearch: FolderMetadataSearch, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderContentWrapper {
        return try await searchFolderWithRequestBuilder(folderId: folderId, folderMetadataSearch: folderMetadataSearch, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Search a folder by metadata
     
     See also:
     REST API Reference for searchFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/search-folder/
     
     - POST /api/2.0/files/{folderId}/search
     - Returns one page of the contents of a folder, filtered by metadata. The response has the same shape as for  `GET api/2.0/files/{folderId}`. Requires read access to the folder. Other callers get 403. The call changes  data of the caller only. It clears the new-item marks of the folder. It also saves a valid `sortBy` as the  default order of the account. The `CustomOrder` value is not saved. The call ignores an unknown `sortBy`. You  can repeat it. All conditions of `metadataFilters` must match. Without a template, conditions, and  `filterValue`, the call lists the folder unfiltered. By default, the search covers the whole subtree. The AI  rooms root lists rooms only. Use `count` and `startIndex` to page through the result. The `total` field counts  all matches. Take the template and field IDs from `GET api/2.0/files/metadata/templates`. A folder of a  connected storage has no metadata, so a filter there returns an empty page. The call returns 400 for an unknown  template or field, or a field outside the named template. It also returns 400 for more than 20 conditions or a  filter in the Templates or Private section. If the folder does not exist, the call returns 404. To combine  metadata with the user, extension, or form filters, use `GET api/2.0/files/{folderId}`. If the connected storage  of the folder does not answer or fails, the call returns 502.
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
     - parameter folderId: (path) The folder or room to search in; take the id from a listing such as `GET api/2.0/files/@root`. A numeric id  addresses a folder of the portal, a string one a folder in a connected third-party storage. 
     - parameter folderMetadataSearch: (body) The search parameters. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderContentWrapper> 
     */
    open class func searchFolderWithRequestBuilder(folderId: Int, folderMetadataSearch: FolderMetadataSearch, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderContentWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/search"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: folderMetadataSearch, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderContentWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Search a folder by metadata (third-party storage)
     
     See also:
     REST API Reference for searchFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/search-folder/
     - parameter folderId: (path) The folder or room to search in; take the id from a listing such as `GET api/2.0/files/@root`. A numeric id  addresses a folder of the portal, a string one a folder in a connected third-party storage.      - parameter folderMetadataSearch: (body) The search parameters. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderContentWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func searchFolder(folderId: String, folderMetadataSearch: FolderMetadataSearch, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderContentWrapper {
        return try await searchFolderWithRequestBuilder(folderId: folderId, folderMetadataSearch: folderMetadataSearch, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Search a folder by metadata (third-party storage)
     
     See also:
     REST API Reference for searchFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/search-folder/
     
     - POST /api/2.0/files/{folderId}/search
     - Returns one page of the contents of a folder, filtered by metadata. The response has the same shape as for  `GET api/2.0/files/{folderId}`. Requires read access to the folder. Other callers get 403. The call changes  data of the caller only. It clears the new-item marks of the folder. It also saves a valid `sortBy` as the  default order of the account. The `CustomOrder` value is not saved. The call ignores an unknown `sortBy`. You  can repeat it. All conditions of `metadataFilters` must match. Without a template, conditions, and  `filterValue`, the call lists the folder unfiltered. By default, the search covers the whole subtree. The AI  rooms root lists rooms only. Use `count` and `startIndex` to page through the result. The `total` field counts  all matches. Take the template and field IDs from `GET api/2.0/files/metadata/templates`. A folder of a  connected storage has no metadata, so a filter there returns an empty page. The call returns 400 for an unknown  template or field, or a field outside the named template. It also returns 400 for more than 20 conditions or a  filter in the Templates or Private section. If the folder does not exist, the call returns 404. To combine  metadata with the user, extension, or form filters, use `GET api/2.0/files/{folderId}`. If the connected storage  of the folder does not answer or fails, the call returns 502.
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
     - parameter folderId: (path) The folder or room to search in; take the id from a listing such as `GET api/2.0/files/@root`. A numeric id  addresses a folder of the portal, a string one a folder in a connected third-party storage. 
     - parameter folderMetadataSearch: (body) The search parameters. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderContentWrapper> 
     */
    open class func searchFolderWithRequestBuilder(folderId: String, folderMetadataSearch: FolderMetadataSearch, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderContentWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/search"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: folderMetadataSearch, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderContentWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set folder order
     
     See also:
     REST API Reference for setFolderOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-order/
     - parameter folderId: (path) The folder to move.      - parameter orderRequestDto: (body) The position the folder is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFolderOrder(folderId: Int, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderWrapper {
        return try await setFolderOrderWithRequestBuilder(folderId: folderId, orderRequestDto: orderRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set folder order
     
     See also:
     REST API Reference for setFolderOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-order/
     
     - PUT /api/2.0/files/folder/{folderId}/order
     - Moves a folder to a position among the entries of its parent folder. Requires editing access to the folder.  Other callers get 403. The room manager and content creators have this access. The call changes data. You can  repeat it with the same body. The entry at that position and all entries after it move down by one. A  position after the end puts the folder last. The order matters only in rooms with indexing turned on.  Elsewhere the call saves it, but nothing uses it. The response has the new position in `order`. The call  returns 400 if `order` is below 1 or has a wrong format. If the folder does not exist, the call returns 404.  To move several entries in one call, use `PUT api/2.0/files/order`.  Raises the `folder.updated` webhook when the order changes.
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
     - parameter folderId: (path) The folder to move. 
     - parameter orderRequestDto: (body) The position the folder is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FolderWrapper> 
     */
    open class func setFolderOrderWithRequestBuilder(folderId: Int, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/order"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: orderRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set folder order (third-party storage)
     
     See also:
     REST API Reference for setFolderOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-order/
     - parameter folderId: (path) The folder to move.      - parameter orderRequestDto: (body) The position the folder is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFolderWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFolderOrder(folderId: String, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFolderWrapper {
        return try await setFolderOrderWithRequestBuilder(folderId: folderId, orderRequestDto: orderRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set folder order (third-party storage)
     
     See also:
     REST API Reference for setFolderOrder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-order/
     
     - PUT /api/2.0/files/folder/{folderId}/order
     - Moves a folder to a position among the entries of its parent folder. Requires editing access to the folder.  Other callers get 403. The room manager and content creators have this access. The call changes data. You can  repeat it with the same body. The entry at that position and all entries after it move down by one. A  position after the end puts the folder last. The order matters only in rooms with indexing turned on.  Elsewhere the call saves it, but nothing uses it. The response has the new position in `order`. The call  returns 400 if `order` is below 1 or has a wrong format. If the folder does not exist, the call returns 404.  To move several entries in one call, use `PUT api/2.0/files/order`.  Raises the `folder.updated` webhook when the order changes.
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
     - parameter folderId: (path) The folder to move. 
     - parameter orderRequestDto: (body) The position the folder is to take. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFolderWrapper> 
     */
    open class func setFolderOrderWithRequestBuilder(folderId: String, orderRequestDto: OrderRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFolderWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/order"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: orderRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFolderWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the folder external link
     
     See also:
     REST API Reference for setFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-primary-external-link/
     - parameter id: (path) The folder or room the link belongs to.      - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFolderPrimaryExternalLink(id: Int, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await setFolderPrimaryExternalLinkWithRequestBuilder(id: id, folderLinkRequest: folderLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the folder external link
     
     See also:
     REST API Reference for setFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-primary-external-link/
     
     - PUT /api/2.0/files/folder/{id}/links
     - Creates or changes an external link of a folder or a room, or revokes it. The `linkId` field selects the link. A  new or empty ID creates a link, and an existing ID changes that link. The call applies all fields every time, so  a missing field gets its default value. Requires the right to manage the links of the folder. Other callers get  403. The room manager has this right. The call changes data. A repeated call with an existing `linkId` changes  nothing. A repeated call with an empty `linkId` creates one more link. If `access` grants nothing, the call  revokes the link and returns an empty response. A later read does not recreate a revoked primary link. In a  public room or a form-filling room, revoking the primary link creates a new one with default settings. The call  then returns the new link. A repeated revocation finds no link and returns an empty response. If the link limit  is reached, it returns 403 instead. The call returns 400 if the title or password is too long, or the password  breaks the portal policy. It also returns 400 if `expirationDate` is more than 10 years ahead. A past  `expirationDate` leaves the date of the link as it is. It also returns 403 if folder links cannot have this access level or the link limit is reached. The admin's restriction on  external links can also return 403. If the folder does not exist, the call returns 404. On an item of a private  room, a new link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. A change of a link may leave  them out. It may send only `linkSecretWraps`, to add a manager's wrap of the link's secret. A new password sends  a new `linkPrivateKeyEnc` and `linkProofHash` with the same `linkPublicKey`. Such a link reads only and takes  `passwordRequired` instead of `password`. A new link without `passwordRequired` asks for a password. A changed  link keeps its value, and only new key fields may change it. Only a file link with `expirationDate` may set  `passwordRequired` to false. On other items, the call ignores `passwordRequired`, `linkSecretWraps`, and the key  fields. A visitor opens such a link only with its proof, through `POST api/2.0/files/share/{key}/password`. In a  private room, only the room owner and room managers set and revoke links. Other callers get 403. A new such link  without key fields also returns 403. One with other access or with `denyDownload` also returns 403. It also  returns 403 if `passwordRequired` is false on any other link. Such links are closed while the portal setting for  them or the encrypted rooms app is off. An archived room and a Virtual Data Room that restricts downloading also  close them. Then setting a link returns 403. Revoking returns 403 too in an archived room and while the app is  off. It returns 400 if `linkPublicKey` or `linkProofHash` is not base64 of 32 bytes. An empty or too long  `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A wrap in `linkSecretWraps` for  anybody but the room owner and room managers also returns 400. A new `linkId` that belongs to a user, a group,  or another link also returns 400. A changed link with another `linkPublicKey` also returns 400. A changed  `passwordRequired` without new key fields also returns 400. A change that meets a revocation of the link under  way returns 404. A change sent after the revocation sets a new link under that id.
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
     - parameter id: (path) The folder or room the link belongs to. 
     - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func setFolderPrimaryExternalLinkWithRequestBuilder(id: Int, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: folderLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the folder external link (third-party storage)
     
     See also:
     REST API Reference for setFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-primary-external-link/
     - parameter id: (path) The folder or room the link belongs to.      - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileShareWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFolderPrimaryExternalLink(id: String, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileShareWrapper {
        return try await setFolderPrimaryExternalLinkWithRequestBuilder(id: id, folderLinkRequest: folderLinkRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the folder external link (third-party storage)
     
     See also:
     REST API Reference for setFolderPrimaryExternalLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-primary-external-link/
     
     - PUT /api/2.0/files/folder/{id}/links
     - Creates or changes an external link of a folder or a room, or revokes it. The `linkId` field selects the link. A  new or empty ID creates a link, and an existing ID changes that link. The call applies all fields every time, so  a missing field gets its default value. Requires the right to manage the links of the folder. Other callers get  403. The room manager has this right. The call changes data. A repeated call with an existing `linkId` changes  nothing. A repeated call with an empty `linkId` creates one more link. If `access` grants nothing, the call  revokes the link and returns an empty response. A later read does not recreate a revoked primary link. In a  public room or a form-filling room, revoking the primary link creates a new one with default settings. The call  then returns the new link. A repeated revocation finds no link and returns an empty response. If the link limit  is reached, it returns 403 instead. The call returns 400 if the title or password is too long, or the password  breaks the portal policy. It also returns 400 if `expirationDate` is more than 10 years ahead. A past  `expirationDate` leaves the date of the link as it is. It also returns 403 if folder links cannot have this access level or the link limit is reached. The admin's restriction on  external links can also return 403. If the folder does not exist, the call returns 404. On an item of a private  room, a new link needs `linkPublicKey`, `linkPrivateKeyEnc`, and `linkProofHash`. A change of a link may leave  them out. It may send only `linkSecretWraps`, to add a manager's wrap of the link's secret. A new password sends  a new `linkPrivateKeyEnc` and `linkProofHash` with the same `linkPublicKey`. Such a link reads only and takes  `passwordRequired` instead of `password`. A new link without `passwordRequired` asks for a password. A changed  link keeps its value, and only new key fields may change it. Only a file link with `expirationDate` may set  `passwordRequired` to false. On other items, the call ignores `passwordRequired`, `linkSecretWraps`, and the key  fields. A visitor opens such a link only with its proof, through `POST api/2.0/files/share/{key}/password`. In a  private room, only the room owner and room managers set and revoke links. Other callers get 403. A new such link  without key fields also returns 403. One with other access or with `denyDownload` also returns 403. It also  returns 403 if `passwordRequired` is false on any other link. Such links are closed while the portal setting for  them or the encrypted rooms app is off. An archived room and a Virtual Data Room that restricts downloading also  close them. Then setting a link returns 403. Revoking returns 403 too in an archived room and while the app is  off. It returns 400 if `linkPublicKey` or `linkProofHash` is not base64 of 32 bytes. An empty or too long  `linkPrivateKeyEnc` also returns 400. A sent `password` also returns 400. A wrap in `linkSecretWraps` for  anybody but the room owner and room managers also returns 400. A new `linkId` that belongs to a user, a group,  or another link also returns 400. A changed link with another `linkPublicKey` also returns 400. A changed  `passwordRequired` without new key fields also returns 400. A change that meets a revocation of the link under  way returns 404. A change sent after the revocation sets a new link under that id.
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
     - parameter id: (path) The folder or room the link belongs to. 
     - parameter folderLinkRequest: (body) The link and the way it is to be shaped. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileShareWrapper> 
     */
    open class func setFolderPrimaryExternalLinkWithRequestBuilder(id: String, folderLinkRequest: FolderLinkRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileShareWrapper> {
        var localVariablePath = "/api/2.0/files/folder/{id}/links"
        let idPreEscape = "\(APIHelper.mapValueToPathItem(id))"
        let idPostEscape = idPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{id}", with: idPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: folderLinkRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileShareWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Terminate the folder history report generation
     
     See also:
     REST API Reference for terminateReportFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-report-folder-history/
     - parameter folderId: (path) The ID of the folder that was passed to              `POST api/2.0/files/folder/{folderId}/log/report`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func terminateReportFolderHistory(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await terminateReportFolderHistoryWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Terminate the folder history report generation
     
     See also:
     REST API Reference for terminateReportFolderHistory Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/terminate-report-folder-history/
     
     - DELETE /api/2.0/files/folder/{folderId}/log/report
     - Stops the history report that the caller started for a folder with  `POST api/2.0/files/folder/{folderId}/log/report`. Each caller can stop only their own report. Any user with  read access to the folder can call it, except a guest. Other callers get 403. For an AI project and the  folders inside it, the call returns 403. The call only queues a request to stop the job and returns no body. To see the task end as cancelled, use  `GET api/2.0/files/folder/{folderId}/log/report`. If no report runs, the call changes nothing, so you can  repeat it. A finished report stays, and its file remains in My documents. If the folder does not exist, the  call returns 404. It returns 402 if the login history and audit trail section is turned off for the portal.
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
     - parameter folderId: (path) The ID of the folder that was passed to              `POST api/2.0/files/folder/{folderId}/log/report`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func terminateReportFolderHistoryWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/folder/{folderId}/log/report"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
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
     Upload a file
     
     See also:
     REST API Reference for uploadFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-file/
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not.      - parameter createNewIfExist: (query) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)     - parameter storeOriginalFile: (query) Reaches further than this request: it writes a setting on the calling account, the same one  `PUT api/2.0/files/storeoriginal` writes, and it stays in force for later uploads. True keeps both the  uploaded file and the copy the portal converts it into, false replaces the uploaded file with the converted  one, and leaving it out keeps whatever the account already has. (optional)     - parameter keepConvertStatus: (query) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)     - parameter file: (form) The content to store, sent as a `multipart/form-data` part; the name of that part becomes the title of the  stored file, with characters a title cannot hold replaced and the name cut to 170 characters. A request  without it is rejected as invalid. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadFile(folderId: Int, createNewIfExist: Bool? = nil, storeOriginalFile: Bool? = nil, keepConvertStatus: Bool? = nil, file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileArrayWrapper {
        return try await uploadFileWithRequestBuilder(folderId: folderId, createNewIfExist: createNewIfExist, storeOriginalFile: storeOriginalFile, keepConvertStatus: keepConvertStatus, file: file, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Upload a file
     
     See also:
     REST API Reference for uploadFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-file/
     
     - POST /api/2.0/files/{folderId}/upload
     - Uploads a file to the folder in one multipart request and names it by the uploaded part. To give the name  separately or send a raw body, use `POST api/2.0/files/{folderId}/insert`. Requires the right to create  content in the folder. Other callers get 403. In a room, its owner, room managers, and content creators have  it. A guest has it there only as a content creator. In My documents, the owner and anyone with read and write  access to the folder have it. A section root, an archived or private room, and an AI agent or AI project root  also return 403. The call changes data. If the folder has a file with this name, `createNewIfExist` true stores  a copy with a numeric suffix. With false, the call adds a new version to that file if the caller can edit it.  Otherwise, it stores a second file with the same name. A guest never adds a version this way. So a repeated  call adds another version or another file. The response is a list with exactly one file. The call saves  `storeOriginalFile` as a setting of the caller, like `PUT api/2.0/files/storeoriginal`. It saves the setting  even when the upload then fails. Later uploads use it too. The call returns 400 if the request has no file  part. A missing folder returns 404. It returns 402 if the file is over the upload limit or a storage quota. If  the installation does not allow uploads with this extension, the call returns 415. If the file is not a PDF  and the room is a form-filling room, the call returns 403.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` and `file.uploaded` webhooks for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not. 
     - parameter createNewIfExist: (query) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)
     - parameter storeOriginalFile: (query) Reaches further than this request: it writes a setting on the calling account, the same one  `PUT api/2.0/files/storeoriginal` writes, and it stays in force for later uploads. True keeps both the  uploaded file and the copy the portal converts it into, false replaces the uploaded file with the converted  one, and leaving it out keeps whatever the account already has. (optional)
     - parameter keepConvertStatus: (query) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)
     - parameter file: (form) The content to store, sent as a `multipart/form-data` part; the name of that part becomes the title of the  stored file, with characters a title cannot hold replaced and the name cut to 170 characters. A request  without it is rejected as invalid. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileArrayWrapper> 
     */
    open class func uploadFileWithRequestBuilder(folderId: Int, createNewIfExist: Bool? = nil, storeOriginalFile: Bool? = nil, keepConvertStatus: Bool? = nil, file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/upload"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "file": file?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "createNewIfExist": (wrappedValue: createNewIfExist?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "storeOriginalFile": (wrappedValue: storeOriginalFile?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "keepConvertStatus": (wrappedValue: keepConvertStatus?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Upload a file (third-party storage)
     
     See also:
     REST API Reference for uploadFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-file/
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not.      - parameter createNewIfExist: (query) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)     - parameter storeOriginalFile: (query) Reaches further than this request: it writes a setting on the calling account, the same one  `PUT api/2.0/files/storeoriginal` writes, and it stays in force for later uploads. True keeps both the  uploaded file and the copy the portal converts it into, false replaces the uploaded file with the converted  one, and leaving it out keeps whatever the account already has. (optional)     - parameter keepConvertStatus: (query) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)     - parameter file: (form) The content to store, sent as a `multipart/form-data` part; the name of that part becomes the title of the  stored file, with characters a title cannot hold replaced and the name cut to 170 characters. A request  without it is rejected as invalid. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThirdPartyFileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadFile(folderId: String, createNewIfExist: Bool? = nil, storeOriginalFile: Bool? = nil, keepConvertStatus: Bool? = nil, file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThirdPartyFileArrayWrapper {
        return try await uploadFileWithRequestBuilder(folderId: folderId, createNewIfExist: createNewIfExist, storeOriginalFile: storeOriginalFile, keepConvertStatus: keepConvertStatus, file: file, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Upload a file (third-party storage)
     
     See also:
     REST API Reference for uploadFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-file/
     
     - POST /api/2.0/files/{folderId}/upload
     - Uploads a file to the folder in one multipart request and names it by the uploaded part. To give the name  separately or send a raw body, use `POST api/2.0/files/{folderId}/insert`. Requires the right to create  content in the folder. Other callers get 403. In a room, its owner, room managers, and content creators have  it. A guest has it there only as a content creator. In My documents, the owner and anyone with read and write  access to the folder have it. A section root, an archived or private room, and an AI agent or AI project root  also return 403. The call changes data. If the folder has a file with this name, `createNewIfExist` true stores  a copy with a numeric suffix. With false, the call adds a new version to that file if the caller can edit it.  Otherwise, it stores a second file with the same name. A guest never adds a version this way. So a repeated  call adds another version or another file. The response is a list with exactly one file. The call saves  `storeOriginalFile` as a setting of the caller, like `PUT api/2.0/files/storeoriginal`. It saves the setting  even when the upload then fails. Later uploads use it too. The call returns 400 if the request has no file  part. A missing folder returns 404. It returns 402 if the file is over the upload limit or a storage quota. If  the installation does not allow uploads with this extension, the call returns 415. If the file is not a PDF  and the room is a form-filling room, the call returns 403.  If the folder is in a full connected storage other than SharePoint, the call returns 400.  The user has to free up space there first.  Raises the `file.created` and `file.uploaded` webhooks for a new file and for a new version of an existing file.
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
     - parameter folderId: (path) The folder that receives the file; take the id from a listing such as `GET api/2.0/files/@root`. A room or an  ordinary folder inside one is accepted, a section root is not. 
     - parameter createNewIfExist: (query) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)
     - parameter storeOriginalFile: (query) Reaches further than this request: it writes a setting on the calling account, the same one  `PUT api/2.0/files/storeoriginal` writes, and it stays in force for later uploads. True keeps both the  uploaded file and the copy the portal converts it into, false replaces the uploaded file with the converted  one, and leaving it out keeps whatever the account already has. (optional)
     - parameter keepConvertStatus: (query) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)
     - parameter file: (form) The content to store, sent as a `multipart/form-data` part; the name of that part becomes the title of the  stored file, with characters a title cannot hold replaced and the name cut to 170 characters. A request  without it is rejected as invalid. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThirdPartyFileArrayWrapper> 
     */
    open class func uploadFileWithRequestBuilder(folderId: String, createNewIfExist: Bool? = nil, storeOriginalFile: Bool? = nil, keepConvertStatus: Bool? = nil, file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThirdPartyFileArrayWrapper> {
        var localVariablePath = "/api/2.0/files/{folderId}/upload"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "file": file?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "createNewIfExist": (wrappedValue: createNewIfExist?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "storeOriginalFile": (wrappedValue: storeOriginalFile?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "keepConvertStatus": (wrappedValue: keepConvertStatus?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThirdPartyFileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Upload a file to My documents
     
     See also:
     REST API Reference for uploadFileToMy Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-file-to-my/
     - parameter createNewIfExist: (query) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)     - parameter storeOriginalFile: (query) Reaches further than this request: it writes a setting on the calling account, the same one  `PUT api/2.0/files/storeoriginal` writes, and it stays in force for later uploads. True keeps both the  uploaded file and the copy the portal converts it into, false replaces the uploaded file with the converted  one, and leaving it out keeps whatever the account already has. (optional)     - parameter keepConvertStatus: (query) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)     - parameter file: (form) The content to store, sent as a `multipart/form-data` part; the name of that part becomes the title of the  stored file, with characters a title cannot hold replaced and the name cut to 170 characters. A request  without it is rejected as invalid. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadFileToMy(createNewIfExist: Bool? = nil, storeOriginalFile: Bool? = nil, keepConvertStatus: Bool? = nil, file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileArrayWrapper {
        return try await uploadFileToMyWithRequestBuilder(createNewIfExist: createNewIfExist, storeOriginalFile: storeOriginalFile, keepConvertStatus: keepConvertStatus, file: file, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Upload a file to My documents
     
     See also:
     REST API Reference for uploadFileToMy Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-file-to-my/
     
     - POST /api/2.0/files/@my/upload
     - Uploads one file to My documents of the caller and returns it in an array with one item. Send it as a  `multipart/form-data` part. The file takes the name of the part. To set another name, use  `POST api/2.0/files/@my/insert`. Any signed-in user can call it, except a guest. A guest has no My documents,  so the call returns 404. If the account cannot create files there, the call returns 403. The call changes  data. By default, a file with the same title gets a new version. If that file is locked or open in the editor,  the call stores a second file with the same title. With `createNewIfExist` set to true, the call adds a  numeric suffix to the new title. Do not repeat the call. Each call adds a version or a file. The  `storeOriginalFile` flag also changes an account setting for later uploads, like  `PUT api/2.0/files/storeoriginal`. The portal queues the conversion of the formats in `extsMustConvert` of  `GET api/2.0/files/settings`. If the request has no file part, the call returns 400. The call returns 402 if  the file is over the size limit of one request or the storage quota. Send a large file through  `POST api/2.0/files/{folderId}/upload/create_session`. If the installation does not allow the file extension,  the call returns 415.  Raises the `file.created` and `file.uploaded` webhooks for a new file and for a new version of an existing file.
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
     - parameter createNewIfExist: (query) Settles the clash with a file already carrying that title: left out, the content is written as the next  version of that file; set to true, both survive and the new one gets a numeric suffix in its title. (optional)
     - parameter storeOriginalFile: (query) Reaches further than this request: it writes a setting on the calling account, the same one  `PUT api/2.0/files/storeoriginal` writes, and it stays in force for later uploads. True keeps both the  uploaded file and the copy the portal converts it into, false replaces the uploaded file with the converted  one, and leaving it out keeps whatever the account already has. (optional)
     - parameter keepConvertStatus: (query) Decides whether the outcome of the background conversion outlives the conversion itself. True keeps the queue  record, so `GET api/2.0/files/file/{fileId}/checkconversion` can still report the result or the error; left  out, the record is cleared the moment the conversion ends and that call finds nothing. (optional)
     - parameter file: (form) The content to store, sent as a `multipart/form-data` part; the name of that part becomes the title of the  stored file, with characters a title cannot hold replaced and the name cut to 170 characters. A request  without it is rejected as invalid. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileArrayWrapper> 
     */
    open class func uploadFileToMyWithRequestBuilder(createNewIfExist: Bool? = nil, storeOriginalFile: Bool? = nil, keepConvertStatus: Bool? = nil, file: URL? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileArrayWrapper> {
        let localVariablePath = "/api/2.0/files/@my/upload"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "file": file?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "createNewIfExist": (wrappedValue: createNewIfExist?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "storeOriginalFile": (wrappedValue: storeOriginalFile?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "keepConvertStatus": (wrappedValue: keepConvertStatus?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
