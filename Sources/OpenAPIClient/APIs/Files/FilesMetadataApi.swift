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

open class FilesMetadataApi {

    /**
     Assign templates to a file
     
     See also:
     REST API Reference for assignFileTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/assign-file-templates/
     - parameter fileId: (path) The file ID.      - parameter assignMetadataTemplates: (body) The parameters for assigning templates. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func assignFileTemplates(fileId: Int, assignMetadataTemplates: AssignMetadataTemplates, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await assignFileTemplatesWithRequestBuilder(fileId: fileId, assignMetadataTemplates: assignMetadataTemplates, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Assign templates to a file
     
     See also:
     REST API Reference for assignFileTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/assign-file-templates/
     
     - PUT /api/2.0/files/metadata/file/{fileId}/templates
     - Assigns metadata templates to a file. After this call, fill their fields with  `PUT api/2.0/files/metadata/file/{fileId}/values`. Requires editing access to the file. Other callers get 403. The  call changes data but writes no values. You can repeat it with the same body. The call skips templates that the  file already has, and an empty list changes nothing. If the file or any template does not exist, the call returns  404 and assigns nothing. The call returns 400 if the body has no `templateIds`. To remove a template, use  `DELETE api/2.0/files/metadata/file/{fileId}/templates/{templateId}`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter fileId: (path) The file ID. 
     - parameter assignMetadataTemplates: (body) The parameters for assigning templates. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func assignFileTemplatesWithRequestBuilder(fileId: Int, assignMetadataTemplates: AssignMetadataTemplates, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/metadata/file/{fileId}/templates"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: assignMetadataTemplates, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Assign templates to a folder
     
     See also:
     REST API Reference for assignFolderTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/assign-folder-templates/
     - parameter folderId: (path) The folder ID.      - parameter assignMetadataTemplates: (body) The parameters for assigning templates. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func assignFolderTemplates(folderId: Int, assignMetadataTemplates: AssignMetadataTemplates, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataOperationWrapper {
        return try await assignFolderTemplatesWithRequestBuilder(folderId: folderId, assignMetadataTemplates: assignMetadataTemplates, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Assign templates to a folder
     
     See also:
     REST API Reference for assignFolderTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/assign-folder-templates/
     
     - PUT /api/2.0/files/metadata/folder/{folderId}/templates
     - Assigns metadata templates to a folder or a room. With `cascade` true, it also passes them down to the content.  Requires the right to create content in the folder, or a room manager for a room itself. Other callers  get 403. The root folders of sections also return 403. The call changes data but writes no values.  With `cascade` false, the assignment ends in the request. The response is then a completed operation without an  ID. With `cascade` true, the call also queues a pass over all folders and files below. The pass assigns the  templates and copies the values of the folder. The response is that pass with the `templateIds` it passes down.  Repeat `GET api/2.0/files/metadata/folder/{folderId}/templates/progress` until `isCompleted` is true. A failed  pass reports its `error` there. The `conflictResolveType` value `Skip` keeps an existing value below, and  `Overwrite` replaces it with the folder value. A folder below that cascades the same template keeps its own values for its  content. A template that already cascades keeps cascading. To turn a cascade off, use  `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`. You can repeat the call. With `cascade`  true, each call queues a new pass. It runs after the earlier passes in the same room or section. If a pass with  the same templates and `conflictResolveType` has not started yet, the call returns it instead. An empty list  changes nothing. If the folder or any template does not exist, the call returns 404. The call returns 400 if the  body has no `templateIds`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter folderId: (path) The folder ID. 
     - parameter assignMetadataTemplates: (body) The parameters for assigning templates. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataOperationWrapper> 
     */
    open class func assignFolderTemplatesWithRequestBuilder(folderId: Int, assignMetadataTemplates: AssignMetadataTemplates, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataOperationWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/folder/{folderId}/templates"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: assignMetadataTemplates, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Add a metadata field
     
     See also:
     REST API Reference for createField Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-field/
     - parameter templateId: (path) The template ID.      - parameter metadataFieldRequest: (body) The parameters of the field. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataFieldWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createField(templateId: Int, metadataFieldRequest: MetadataFieldRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataFieldWrapper {
        return try await createFieldWithRequestBuilder(templateId: templateId, metadataFieldRequest: metadataFieldRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Add a metadata field
     
     See also:
     REST API Reference for createField Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-field/
     
     - POST /api/2.0/files/metadata/templates/{templateId}/fields
     - Adds a field to a metadata template. Requires a DocSpace admin. Other callers get 403. The call changes data. A  repeated call returns 400, since the field name is then taken. A field without `order` goes after the last field  of the template. Entries with the template get the field without a value. The response is the created field with  the generated option IDs. If no template has this ID, the call returns 404. The call returns 400 if the name is  empty, over 255 characters, or taken in any case. It also returns 400 for an unknown type or wrong options. A  choice field needs at least one option, and its options must be unique. Other field types take no options.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter templateId: (path) The template ID. 
     - parameter metadataFieldRequest: (body) The parameters of the field. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataFieldWrapper> 
     */
    open class func createFieldWithRequestBuilder(templateId: Int, metadataFieldRequest: MetadataFieldRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataFieldWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/templates/{templateId}/fields"
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: metadataFieldRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataFieldWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Create a metadata template
     
     See also:
     REST API Reference for createTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-template/
     - parameter createMetadataTemplateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataTemplateWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createTemplate(createMetadataTemplateRequestDto: CreateMetadataTemplateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateWrapper {
        return try await createTemplateWithRequestBuilder(createMetadataTemplateRequestDto: createMetadataTemplateRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create a metadata template
     
     See also:
     REST API Reference for createTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-template/
     
     - POST /api/2.0/files/metadata/templates
     - Creates a metadata template of the portal together with its fields. Requires a DocSpace admin. Other callers  get 403. The call changes data. A repeated call returns 400, since the name is then taken. A field without `order` goes  after the fields with one, in the order of the request. The response is the created template with the generated  option IDs. The values of `PUT api/2.0/files/metadata/file/{fileId}/values` refer to these IDs. To add fields  later, use `POST api/2.0/files/metadata/templates/{templateId}/fields`. The call compares names regardless of case.  It returns 400 if `fields` is empty, or the name is empty, `System`, or taken. It also returns 400 for a name  over 255 characters, repeated field names, an unknown field type, or wrong options. A choice field needs at least  one option, and its options must be unique. Other field types take no options. If any field is invalid, the call  creates nothing.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter createMetadataTemplateRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataTemplateWrapper> 
     */
    open class func createTemplateWithRequestBuilder(createMetadataTemplateRequestDto: CreateMetadataTemplateRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataTemplateWrapper> {
        let localVariablePath = "/api/2.0/files/metadata/templates"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: createMetadataTemplateRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataTemplateWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a metadata field
     
     See also:
     REST API Reference for deleteField Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-field/
     - parameter templateId: (path) The template ID.      - parameter fieldId: (path) The field ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteField(templateId: Int, fieldId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteFieldWithRequestBuilder(templateId: templateId, fieldId: fieldId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a metadata field
     
     See also:
     REST API Reference for deleteField Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-field/
     
     - DELETE /api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}
     - Deletes a metadata field with its values on all files, folders, and rooms. Requires a DocSpace admin. Other callers  get 403. The deletion cannot be undone. The template and its other fields stay. A template always keeps at least  one field. If this is the last field, the call returns 400 and deletes nothing. To delete the whole template, use  `DELETE api/2.0/files/metadata/templates/{templateId}`. If the template has no field with this ID, the call  returns 404. So a repeated call also returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter templateId: (path) The template ID. 
     - parameter fieldId: (path) The field ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteFieldWithRequestBuilder(templateId: Int, fieldId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}"
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
        let fieldIdPreEscape = "\(APIHelper.mapValueToPathItem(fieldId))"
        let fieldIdPostEscape = fieldIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fieldId}", with: fieldIdPostEscape, options: .literal, range: nil)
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
     Delete a metadata template
     
     See also:
     REST API Reference for deleteTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-template/
     - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteTemplate(templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await deleteTemplateWithRequestBuilder(templateId: templateId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a metadata template
     
     See also:
     REST API Reference for deleteTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-template/
     
     - DELETE /api/2.0/files/metadata/templates/{templateId}
     - Deletes a metadata template with its fields, assignments, and the values of its fields on all files, folders,  and rooms. Requires a DocSpace admin. Other callers get 403. The deletion cannot be undone, and the call asks for  no confirmation. All entries lose the template immediately. The call returns 404 for an unknown ID, so a repeated  call also returns 404. To remove the template from one entry only, use  `DELETE api/2.0/files/metadata/file/{fileId}/templates/{templateId}` or  `DELETE api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func deleteTemplateWithRequestBuilder(templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/metadata/templates/{templateId}"
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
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
     Get cascade progress
     
     See also:
     REST API Reference for getCascadeProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-cascade-progress/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCascadeProgress(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataOperationWrapper {
        return try await getCascadeProgressWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get cascade progress
     
     See also:
     REST API Reference for getCascadeProgress Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-cascade-progress/
     
     - GET /api/2.0/files/metadata/folder/{folderId}/templates/progress
     - Returns the running cascade pass of a folder, or the most recent one if none is running. A pass starts with  `PUT api/2.0/files/metadata/folder/{folderId}/templates` or  `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`. Requires read access to the folder. Other  callers get 403. The call is read-only. This is the call to poll. Repeat it until `isCompleted` is true. The  `templateIds` field names the templates of the pass. The `progress` field is the share of the subtree done. A  failed pass has an `error`. A completed pass without an error has written all its templates and values. If the  folder has no pass to report, the response is a completed operation with empty `templateIds`. If no folder or room  has this ID, the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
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
     - returns: RequestBuilder<MetadataOperationWrapper> 
     */
    open class func getCascadeProgressWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataOperationWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/folder/{folderId}/templates/progress"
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

        let localVariableRequestBuilder: RequestBuilder<MetadataOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get file metadata
     
     See also:
     REST API Reference for getFileMetadata Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-metadata/
     - parameter fileId: (path) The file the operation addresses. Take the identifier from a listing such as `GET api/2.0/files/{folderId}`: a  file stored on the portal is numbered, while a file in a connected third-party account is named by an opaque  string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EntryMetadataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFileMetadata(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper {
        return try await getFileMetadataWithRequestBuilder(fileId: fileId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get file metadata
     
     See also:
     REST API Reference for getFileMetadata Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-file-metadata/
     
     - GET /api/2.0/files/metadata/file/{fileId}
     - Returns the metadata templates of a file with their fields and values, and the custom text fields of the file. A  template can be assigned directly or inherited from a cascading folder above. The response does not tell these  apart. Requires read access to the file. Other callers get 403. An anonymous caller can use an external link to  the file or to a folder above it. Pass the link key in the `Request-Token` header or the `share` query parameter.  Without a session or a link key, the call returns 401. The call is read-only. A field without a value on the file  has no `value`. For a file, `cascade` is always false, and `conflictResolveType` is absent. The custom fields are  name and value pairs outside any template. A file without metadata returns empty lists. The `hasMetadataFields`  flag is true if a visible template has a field or the file has a custom field. After a write,  `PUT api/2.0/files/metadata/file/{fileId}/values` returns the same object. If no file has this ID, the call  returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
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
     - returns: RequestBuilder<EntryMetadataWrapper> 
     */
    open class func getFileMetadataWithRequestBuilder(fileId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EntryMetadataWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/file/{fileId}"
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

        let localVariableRequestBuilder: RequestBuilder<EntryMetadataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get folder metadata
     
     See also:
     REST API Reference for getFolderMetadata Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-metadata/
     - parameter folderId: (path) The folder the operation acts on. Take the identifier from a listing such as `GET api/2.0/files/@root` or  `GET api/2.0/files/{folderId}`: a folder stored in the portal is numbered, while a folder in a connected  third-party account is named by an opaque string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EntryMetadataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getFolderMetadata(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper {
        return try await getFolderMetadataWithRequestBuilder(folderId: folderId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get folder metadata
     
     See also:
     REST API Reference for getFolderMetadata Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-folder-metadata/
     
     - GET /api/2.0/files/metadata/folder/{folderId}
     - Returns the metadata templates of a folder or a room with their fields and values, and its custom text fields. A  template can be assigned directly or inherited from a cascading folder above. Requires read access to the folder.  Other callers get 403. An anonymous caller can use an external link to the folder or to a folder above it. Pass  the link key in the `Request-Token` header or the `share` query parameter. Without a session or a link key, the  call returns 401. The call is read-only. A field without a value on the folder has no `value`. A template has  `cascade` true if this folder passes it down to its content. Then `conflictResolveType` gives the rule for  existing values. Otherwise, `conflictResolveType` is absent. The custom fields are name and value pairs outside any  template. A folder without metadata returns empty lists. The `hasMetadataFields` flag is true if a visible  template has a field or the folder has a custom field. To turn a cascade on or off, use  `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`. If no folder or room has this ID, the call  returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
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
     - returns: RequestBuilder<EntryMetadataWrapper> 
     */
    open class func getFolderMetadataWithRequestBuilder(folderId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EntryMetadataWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/folder/{folderId}"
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

        let localVariableRequestBuilder: RequestBuilder<EntryMetadataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a metadata template
     
     See also:
     REST API Reference for getTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-template/
     - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataTemplateWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTemplate(templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateWrapper {
        return try await getTemplateWithRequestBuilder(templateId: templateId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a metadata template
     
     See also:
     REST API Reference for getTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-template/
     
     - GET /api/2.0/files/metadata/templates/{templateId}
     - Returns one metadata template with its fields and the options of its choice fields. The fields come in display  order. Any signed-in user can call it. The call is read-only. Use it to get the names and fields of the IDs  in `assignedMetadataTemplates` of a file or a folder. If no template has this ID, the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataTemplateWrapper> 
     */
    open class func getTemplateWithRequestBuilder(templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataTemplateWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/templates/{templateId}"
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataTemplateWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get metadata templates
     
     See also:
     REST API Reference for getTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-templates/
     - parameter visible: (query) Filters the templates by their visibility. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataTemplateArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTemplates(visible: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateArrayWrapper {
        return try await getTemplatesWithRequestBuilder(visible: visible, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get metadata templates
     
     See also:
     REST API Reference for getTemplates Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-templates/
     
     - GET /api/2.0/files/metadata/templates
     - Returns the metadata templates of the portal with their fields. A template is a set of fields that describes a file,  a folder, or a room. Any signed-in user can call it. The call is read-only. Every caller gets the same list. The  templates come in the order of their creation. Their fields come in display order, with the options of choice  fields. Without `visible`, the call returns both shown and hidden templates. The author and the last editor of a  template come as user objects. An empty list means the portal has no templates. The custom text fields of entries  are not templates, and the call does not return them. To read them, use `GET api/2.0/files/metadata/file/{fileId}`  or `GET api/2.0/files/metadata/folder/{folderId}`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter visible: (query) Filters the templates by their visibility. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataTemplateArrayWrapper> 
     */
    open class func getTemplatesWithRequestBuilder(visible: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataTemplateArrayWrapper> {
        let localVariablePath = "/api/2.0/files/metadata/templates"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "visible": (wrappedValue: visible?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataTemplateArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set file custom fields
     
     See also:
     REST API Reference for setFileCustomFields Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-custom-fields/
     - parameter fileId: (path) The file ID.      - parameter setCustomFields: (body) The custom fields to set. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomFieldValueArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFileCustomFields(fileId: Int, setCustomFields: SetCustomFields, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomFieldValueArrayWrapper {
        return try await setFileCustomFieldsWithRequestBuilder(fileId: fileId, setCustomFields: setCustomFields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set file custom fields
     
     See also:
     REST API Reference for setFileCustomFields Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-custom-fields/
     
     - PUT /api/2.0/files/metadata/file/{fileId}/customfields
     - Sets the custom text fields of a file. These are name and value pairs that need no template. Requires editing  access to the file. Other callers get 403. The call changes data, and you can repeat it with the same body. The  call matches names regardless of case. A listed name gets the value, and a null or empty value removes the field.  The call leaves the names that are not listed unchanged. A new name creates the field for the whole portal. When no  entry has a value for a name, the portal deletes that field. The text search and the `metadataFilters` of listings  find the values. The response is the custom fields of the file after the write. The call returns 400 for an empty  list, or a blank or repeated name. It also returns 400 for a name over 255 characters or a value over 8000. It  also returns 400 if the file would have more than 50 custom fields. If no file has this ID, the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter fileId: (path) The file ID. 
     - parameter setCustomFields: (body) The custom fields to set. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CustomFieldValueArrayWrapper> 
     */
    open class func setFileCustomFieldsWithRequestBuilder(fileId: Int, setCustomFields: SetCustomFields, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomFieldValueArrayWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/file/{fileId}/customfields"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setCustomFields, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomFieldValueArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set file metadata values
     
     See also:
     REST API Reference for setFileValues Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-values/
     - parameter fileId: (path) The file ID.      - parameter setMetadataValues: (body) The parameters for setting values. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EntryMetadataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFileValues(fileId: Int, setMetadataValues: SetMetadataValues, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper {
        return try await setFileValuesWithRequestBuilder(fileId: fileId, setMetadataValues: setMetadataValues, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set file metadata values
     
     See also:
     REST API Reference for setFileValues Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-file-values/
     
     - PUT /api/2.0/files/metadata/file/{fileId}/values
     - Writes the values of metadata fields on a file. Requires editing access to the file. Other callers get 403. An  anonymous caller can use an external link that grants editing. Pass the link key in the `Request-Token` header or  the `share` query parameter. A link for viewing, commenting, reviewing, or form filling gets 403. Without a session  or a link key, the call returns 401. The call changes data, and you can repeat it with the same body. Each field  must belong to a template of the file, assigned with `PUT api/2.0/files/metadata/file/{fileId}/templates` or  inherited. Fill only the member for the field type: `stringValue`, `numberValue`, `dateValue`, or `optionIds`. A  text value has at most 8000 characters. A single-choice field takes one option. An empty value clears the field.  The metadata filters of listings find the new values immediately. To set the custom text fields, use  `PUT api/2.0/files/metadata/file/{fileId}/customFields`. The response is the whole metadata of the file, as  `GET api/2.0/files/metadata/file/{fileId}` returns it. The call returns 400 if a value does not fit the field type  or limits. It also returns 400 for a field listed twice, a custom field, or a field of another template. If any  value is invalid, the call writes nothing. If the file or a field does not exist, the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter fileId: (path) The file ID. 
     - parameter setMetadataValues: (body) The parameters for setting values. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EntryMetadataWrapper> 
     */
    open class func setFileValuesWithRequestBuilder(fileId: Int, setMetadataValues: SetMetadataValues, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EntryMetadataWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/file/{fileId}/values"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setMetadataValues, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EntryMetadataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set folder custom fields
     
     See also:
     REST API Reference for setFolderCustomFields Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-custom-fields/
     - parameter folderId: (path) The folder ID.      - parameter setCustomFields: (body) The custom fields to set. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomFieldValueArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFolderCustomFields(folderId: Int, setCustomFields: SetCustomFields, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomFieldValueArrayWrapper {
        return try await setFolderCustomFieldsWithRequestBuilder(folderId: folderId, setCustomFields: setCustomFields, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set folder custom fields
     
     See also:
     REST API Reference for setFolderCustomFields Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-custom-fields/
     
     - PUT /api/2.0/files/metadata/folder/{folderId}/customfields
     - Sets the custom text fields of a folder or a room. These are name and value pairs that need no template. Requires  the right to create content in the folder, or a room manager for a room itself. Other callers  get 403. The root folders of sections also return 403. The call changes data, and you can repeat it with the same  body. The call matches names regardless of case. A listed name gets the value, and a null or empty value removes  the field. The call leaves the names that are not listed unchanged. A new name creates the field for the whole  portal. When no entry has a value for a name, the portal deletes that field. The custom fields never cascade to the  content of the folder. The response is the custom fields of the folder after the write. The call returns 400 for  an empty list, or a blank or repeated name. It also returns 400 for a name over 255 characters or a value  over 8000. It also returns 400 if the folder would have more than 50 custom fields. If no folder or room has this ID,  the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter folderId: (path) The folder ID. 
     - parameter setCustomFields: (body) The custom fields to set. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CustomFieldValueArrayWrapper> 
     */
    open class func setFolderCustomFieldsWithRequestBuilder(folderId: Int, setCustomFields: SetCustomFields, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomFieldValueArrayWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/folder/{folderId}/customfields"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setCustomFields, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomFieldValueArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set folder metadata values
     
     See also:
     REST API Reference for setFolderValues Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-values/
     - parameter folderId: (path) The folder ID.      - parameter setMetadataValues: (body) The parameters for setting values. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EntryMetadataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setFolderValues(folderId: Int, setMetadataValues: SetMetadataValues, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EntryMetadataWrapper {
        return try await setFolderValuesWithRequestBuilder(folderId: folderId, setMetadataValues: setMetadataValues, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set folder metadata values
     
     See also:
     REST API Reference for setFolderValues Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-folder-values/
     
     - PUT /api/2.0/files/metadata/folder/{folderId}/values
     - Writes the values of metadata fields on a folder or a room. Requires the right to create content in the folder,  or a room manager for a room itself. Other callers get 403. The root folders of sections also  return 403. The call changes data, and you can repeat it with the same body. Each field must belong to a template  of the folder, assigned with `PUT api/2.0/files/metadata/folder/{folderId}/templates` or inherited. Fill only the  member for the field type: `stringValue`, `numberValue`, `dateValue`, or `optionIds`. A text value has at most  8000 characters. A single-choice field takes one option. An empty value clears the field. The call writes on the  folder only. To pass the new values down, run the cascade again with `Overwrite`. To set the custom text fields,  use `PUT api/2.0/files/metadata/folder/{folderId}/customFields`. The response is the whole metadata of the folder.  The call returns 400 if a value does not fit the field type or limits. It also returns 400 for a field listed  twice, a custom field, or a field of another template. If any value is invalid, the call writes nothing. If the  folder or a field does not exist, the call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter folderId: (path) The folder ID. 
     - parameter setMetadataValues: (body) The parameters for setting values. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EntryMetadataWrapper> 
     */
    open class func setFolderValuesWithRequestBuilder(folderId: Int, setMetadataValues: SetMetadataValues, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EntryMetadataWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/folder/{folderId}/values"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: setMetadataValues, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EntryMetadataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Unassign a template from a file
     
     See also:
     REST API Reference for unassignFileTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unassign-file-template/
     - parameter fileId: (path) The file ID.      - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unassignFileTemplate(fileId: Int, templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await unassignFileTemplateWithRequestBuilder(fileId: fileId, templateId: templateId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unassign a template from a file
     
     See also:
     REST API Reference for unassignFileTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unassign-file-template/
     
     - DELETE /api/2.0/files/metadata/file/{fileId}/templates/{templateId}
     - Removes a metadata template from a file, together with the values of its fields. Requires editing access to the  file. Other callers get 403. The deletion of the values cannot be undone. The template stays on the portal and on other  entries. The call also removes a template inherited from a cascading folder. A later cascade from that folder  assigns it again. A repeated call changes nothing. If the file or the template does not exist, the call  returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter fileId: (path) The file ID. 
     - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func unassignFileTemplateWithRequestBuilder(fileId: Int, templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/metadata/file/{fileId}/templates/{templateId}"
        let fileIdPreEscape = "\(APIHelper.mapValueToPathItem(fileId))"
        let fileIdPostEscape = fileIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fileId}", with: fileIdPostEscape, options: .literal, range: nil)
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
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
     Unassign a template from a folder
     
     See also:
     REST API Reference for unassignFolderTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unassign-folder-template/
     - parameter folderId: (path) The folder ID.      - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func unassignFolderTemplate(folderId: Int, templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await unassignFolderTemplateWithRequestBuilder(folderId: folderId, templateId: templateId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Unassign a template from a folder
     
     See also:
     REST API Reference for unassignFolderTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/unassign-folder-template/
     
     - DELETE /api/2.0/files/metadata/folder/{folderId}/templates/{templateId}
     - Removes a metadata template from a folder or a room, together with the values of its fields. Requires the right to  create content in the folder, or a room manager for a room itself. Other callers get 403. The root folders  of sections also return 403. The deletion of the values cannot be undone. If this folder cascaded the  template, the cascade stops here. A running pass also stops for this template. The folders and files below keep  the template and their values as direct assignments. To remove it from them, call this operation or  `DELETE api/2.0/files/metadata/file/{fileId}/templates/{templateId}` on each entry. To stop the cascade but keep  the template and values on the folder, use `PUT api/2.0/files/metadata/folder/{folderId}/templates/{templateId}`.  Set `cascade` to false there. A repeated call changes nothing. If the folder or the template does not exist, the  call returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter folderId: (path) The folder ID. 
     - parameter templateId: (path) The template ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<Void> 
     */
    open class func unassignFolderTemplateWithRequestBuilder(folderId: Int, templateId: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        var localVariablePath = "/api/2.0/files/metadata/folder/{folderId}/templates/{templateId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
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
     Update a metadata field
     
     See also:
     REST API Reference for updateField Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-field/
     - parameter templateId: (path) The template ID.      - parameter fieldId: (path) The field ID.      - parameter updateMetadataFieldRequest: (body) The parameters of the field update. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataFieldWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateField(templateId: Int, fieldId: Int, updateMetadataFieldRequest: UpdateMetadataFieldRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataFieldWrapper {
        return try await updateFieldWithRequestBuilder(templateId: templateId, fieldId: fieldId, updateMetadataFieldRequest: updateMetadataFieldRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a metadata field
     
     See also:
     REST API Reference for updateField Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-field/
     
     - PUT /api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}
     - Changes the name, the type, the options, or the display order of a metadata field. Requires a DocSpace admin.  Other callers get 403. The call changes data. A property left out keeps its value. The `options` list replaces  all options of the field. Send a new option without an ID. The response gives it a new ID. So a repeat replaces  the options of the first call with new options and new IDs. If an entry has selected one of them by then, the  repeat returns 400. To repeat safely, send the options with the IDs from the response. The values already written  stay as they are. The call returns 400 if another field of the template has the new name in any case. It also  returns 400 if you change the type of a field with values. It also returns 400 if you remove an option that an  entry has selected, or if the field is invalid. If the template has no field with this ID, the call returns 404.  A field of another template also returns 404.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter templateId: (path) The template ID. 
     - parameter fieldId: (path) The field ID. 
     - parameter updateMetadataFieldRequest: (body) The parameters of the field update. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataFieldWrapper> 
     */
    open class func updateFieldWithRequestBuilder(templateId: Int, fieldId: Int, updateMetadataFieldRequest: UpdateMetadataFieldRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataFieldWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}"
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
        let fieldIdPreEscape = "\(APIHelper.mapValueToPathItem(fieldId))"
        let fieldIdPostEscape = fieldIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{fieldId}", with: fieldIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateMetadataFieldRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataFieldWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a template assignment on a folder
     
     See also:
     REST API Reference for updateFolderTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-folder-template/
     - parameter folderId: (path) The folder ID.      - parameter templateId: (path) The ID of a template the folder already carries.      - parameter updateFolderMetadataTemplateRequest: (body) The new state of the assignment. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateFolderTemplate(folderId: Int, templateId: Int, updateFolderMetadataTemplateRequest: UpdateFolderMetadataTemplateRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataOperationWrapper {
        return try await updateFolderTemplateWithRequestBuilder(folderId: folderId, templateId: templateId, updateFolderMetadataTemplateRequest: updateFolderMetadataTemplateRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a template assignment on a folder
     
     See also:
     REST API Reference for updateFolderTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-folder-template/
     
     - PUT /api/2.0/files/metadata/folder/{folderId}/templates/{templateId}
     - Turns the cascade of a metadata template on a folder or a room on or off. The template stays on the folder. First,  assign the template with `PUT api/2.0/files/metadata/folder/{folderId}/templates`, or inherit it from a folder  above. Requires the right to create content in the folder, or a room manager for a room itself. Other  callers get 403. The root folders of sections also return 403. The call changes data. With `cascade` true, the  template cascades with the given `conflictResolveType`. An inherited assignment becomes the folder's own. The call  queues a pass, even if the cascade was already on. The response is that pass. Repeat  `GET api/2.0/files/metadata/folder/{folderId}/templates/progress` until `isCompleted` is true. With `cascade`  false or left out, the call turns the cascade off. The folder then keeps the template and its values. The entries  below keep them as their own assignments. New entries no longer inherit the template from this folder. A running  pass stops at its next batch. The response is then a completed operation without an ID, and the call ignores  `conflictResolveType`. You can repeat the call. With `cascade` true, each call queues a new pass. It runs after  the earlier passes in the same room or section. If a pass of this template with the same `conflictResolveType`  has not started yet, the call returns it instead. The call returns 404 if the folder or template does not exist,  or the template is not on the folder. If the body cannot be read, the call returns 400.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter folderId: (path) The folder ID. 
     - parameter templateId: (path) The ID of a template the folder already carries. 
     - parameter updateFolderMetadataTemplateRequest: (body) The new state of the assignment. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataOperationWrapper> 
     */
    open class func updateFolderTemplateWithRequestBuilder(folderId: Int, templateId: Int, updateFolderMetadataTemplateRequest: UpdateFolderMetadataTemplateRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataOperationWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/folder/{folderId}/templates/{templateId}"
        let folderIdPreEscape = "\(APIHelper.mapValueToPathItem(folderId))"
        let folderIdPostEscape = folderIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{folderId}", with: folderIdPostEscape, options: .literal, range: nil)
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateFolderMetadataTemplateRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a metadata template
     
     See also:
     REST API Reference for updateTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-template/
     - parameter templateId: (path) The template ID.      - parameter updateMetadataTemplate: (body) The parameters for updating the template. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: MetadataTemplateWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateTemplate(templateId: Int, updateMetadataTemplate: UpdateMetadataTemplate, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> MetadataTemplateWrapper {
        return try await updateTemplateWithRequestBuilder(templateId: templateId, updateMetadataTemplate: updateMetadataTemplate, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a metadata template
     
     See also:
     REST API Reference for updateTemplate Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-template/
     
     - PUT /api/2.0/files/metadata/templates/{templateId}
     - Renames a metadata template or changes whether it is shown in the pickers. Requires a DocSpace admin. Other  callers get 403. The call changes data, and you can repeat it with the same body. A property left out keeps its  value. This call does not change the fields. To change a field, use  `PUT api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}`. With `visible` false, the template keeps its  assignments and values. Its fields leave the pickers, the filling, and the default text search. An entry with the  template then has `hasMetadataFields` false if no other visible template or custom field gives it fields. With  `visible` true, the call reverses this. The response is the whole template with its fields. If no template has  this ID, the call returns 404. The call returns 400 if another template has the new name in any case. It also  returns 400 for a name over 255 characters.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter templateId: (path) The template ID. 
     - parameter updateMetadataTemplate: (body) The parameters for updating the template. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<MetadataTemplateWrapper> 
     */
    open class func updateTemplateWithRequestBuilder(templateId: Int, updateMetadataTemplate: UpdateMetadataTemplate, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<MetadataTemplateWrapper> {
        var localVariablePath = "/api/2.0/files/metadata/templates/{templateId}"
        let templateIdPreEscape = "\(APIHelper.mapValueToPathItem(templateId))"
        let templateIdPostEscape = templateIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{templateId}", with: templateIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updateMetadataTemplate, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<MetadataTemplateWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
