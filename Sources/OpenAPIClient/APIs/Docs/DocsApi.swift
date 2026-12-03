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

open class DocsApi {

    /**
     Convert a file
     
     See also:
     REST API Reference for convertFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/convert-file/
     - parameter convertFileRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func convertFile(convertFileRequestDto: ConvertFileRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileWrapper {
        return try await convertFileWithRequestBuilder(convertFileRequestDto: convertFileRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Convert a file
     
     See also:
     REST API Reference for convertFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/convert-file/
     
     - POST /api/2.0/docs/converter
     - Converts a portal file to another format and saves the result as a new file. Requires read access to a file that  allows copying and the right to create files in the folder. Other callers get 403. It also returns 403 if the  file or folder is in a private room or a room with a watermark. Without `folderId`, the portal saves the result  in the My documents section of the caller. A guest has no such section, so a guest without `folderId` gets 400.  A plain conversion needs only `outputtype`. The call passes the other fields to the document service. The call  changes data, keeps the source, and returns the new file. Each repeated call adds another file with a free name.  In a room, the portal notifies the room members about each new file. The call returns only after the conversion  ends. So a large file keeps the request open. The call accepts only files stored in the portal itself. To convert  a file while you copy it to another folder, including a third-party one, use  `POST api/2.0/files/file/{fileId}/copyas`. To convert a file to the editable format of the portal next to the  source, use `PUT api/2.0/files/file/{fileId}/checkconversion`. The call returns 400 for a missing or unsupported  `outputtype`. It also returns 400 for a wrong or missing `password`, or a file too large to convert. Repeating  such a request does not help. The call returns 404 for an unknown file or folder. It returns 403 and 404 before  the conversion starts. The call returns 402 if the result exceeds the storage quota of the portal, the room, or  the caller. If the document service fails the conversion, the call returns 502. The service may be down, or the  file may be damaged. A retry helps only in the first case.  Raises the `file.created` webhook.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter convertFileRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileWrapper> 
     */
    open class func convertFileWithRequestBuilder(convertFileRequestDto: ConvertFileRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileWrapper> {
        let localVariablePath = "/api/2.0/docs/converter"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: convertFileRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Run a document builder script
     
     See also:
     REST API Reference for runBuilderScript Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/run-builder-script/
     - parameter runBuilderScriptRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileOperationWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func runBuilderScript(runBuilderScriptRequestDto: RunBuilderScriptRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileOperationWrapper {
        return try await runBuilderScriptWithRequestBuilder(runBuilderScriptRequestDto: runBuilderScriptRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Run a document builder script
     
     See also:
     REST API Reference for runBuilderScript Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/run-builder-script/
     
     - POST /api/2.0/docs/builder
     - Queues a document builder script to run in the background. The script can open only portal files, by id. Requires  edit and copy access to every file the script opens. Other callers get 403. Each file `outputs` replaces needs  edit access. Each target folder needs the right to create files. Without these rights, the call also returns 403.  It also returns 403 if a replaced file is locked, open in an editor, or in the trash. A file or folder in a  private room or a room with a watermark also returns 403. The call queues work and returns the started operation.  Do not repeat it. A caller can run one script at a time. A new call while an earlier script is queued or running  returns 403. After a run ends, each call runs the script again. It saves new files under free names. In a room,  the portal notifies the room members about each new file. It adds a new version to each replaced file. To track  the run, poll `GET api/2.0/files/fileops` with the returned `id` until `finished` is true. Then `files` lists the  saved files, including those saved before a failure. A replaced file appears with its new version. On a failure,  `error` gives the reason. The portal stops a build after 10 minutes and reports it as failed. The portal saves  files missing from `outputs` in `folderId` or the folder of the opened file. A script can call SaveFile in a loop  and build the name in code. Such a file cannot be listed in `outputs`. Give each file a name of its own, or only  one file keeps it. A loop cannot create or close a document. So create one before the loop and clear it with  `Api.GetDocument().RemoveAllElements()`. A run that saves more than 20 files fails and stores none. To only change  the format of a file, use `POST api/2.0/docs/converter`. The call returns 400 if the script has more than 20  OpenFile or SaveFile calls. It also returns 400 for an `outputs` key that the script never saves. It also returns 400 if an `outputs`  entry has both `fileId` and `folderId`, or neither. A replaced file keeps its title, so an entry with `fileId`  and `title` returns 400. It also returns 400 if the saved name has another extension than the file at `fileId`. A  malformed script or argument also returns 400, and so does a saved file with nowhere to go. The call returns 404  if an opened or replaced file, or a target folder, does not exist. The call returns these codes before it queues  the script.  Raises the `file.created` webhook for each new file the queued script saves. Raises the `file.updated` webhook for each existing file the queued script replaces.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter runBuilderScriptRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileOperationWrapper> 
     */
    open class func runBuilderScriptWithRequestBuilder(runBuilderScriptRequestDto: RunBuilderScriptRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileOperationWrapper> {
        let localVariablePath = "/api/2.0/docs/builder"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: runBuilderScriptRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileOperationWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
