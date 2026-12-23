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

open class AIAttachmentsApi {

    /**
     Delete one attachment
     
     See also:
     REST API Reference for aiAttachmentsDelete Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-delete/
     - parameter aiAttachmentsDeleteRequest: (body) The ID of the attachment to delete, as a bare JSON string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSuccessResponse
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsDelete(aiAttachmentsDeleteRequest: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSuccessResponse {
        return try await aiAttachmentsDeleteWithRequestBuilder(aiAttachmentsDeleteRequest: aiAttachmentsDeleteRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete one attachment
     
     See also:
     REST API Reference for aiAttachmentsDelete Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-delete/
     
     - DELETE /api/2.0/ai/attachments/delete
     - Hands one of the caller's own drafts to the background cleanup, which removes it at its next pass (every 15 minutes by default); until then the draft can still be read and linked to a message. When the draft was made from a file uploaded or copied into an AI project and not sent yet, that file is deleted immediately, past the trash, and its size is returned to the project; if that fails, the background pass deletes it. An attachment already bound to a message is left as it is, and so is a file outside a project. The ID has to be present; its form is not validated here, so a malformed one surfaces as an error relayed from storage, and an ID that does not exist or belongs to another user answers success without changing anything. Once the pass has run, the deletion cannot be undone.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsDeleteRequest: (body) The ID of the attachment to delete, as a bare JSON string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSuccessResponse> 
     */
    open class func aiAttachmentsDeleteWithRequestBuilder(aiAttachmentsDeleteRequest: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSuccessResponse> {
        let localVariablePath = "/api/2.0/ai/attachments/delete"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsDeleteRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSuccessResponse>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete many
     
     See also:
     REST API Reference for aiAttachmentsDeleteMany Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-delete-many/
     - parameter aiAttachmentsDeleteManyRequest: (body) The IDs of the attachments to delete, as a bare JSON array of strings. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSuccessResponse
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsDeleteMany(aiAttachmentsDeleteManyRequest: [String], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSuccessResponse {
        return try await aiAttachmentsDeleteManyWithRequestBuilder(aiAttachmentsDeleteManyRequest: aiAttachmentsDeleteManyRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete many
     
     See also:
     REST API Reference for aiAttachmentsDeleteMany Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-delete-many/
     
     - DELETE /api/2.0/ai/attachments/delete-many
     - Hands several of the caller's own drafts to the background cleanup in one round trip; the cleanup removes them at its next pass (every 15 minutes by default), and until then they can still be read and linked to a message. The file of a draft made from a file uploaded or copied into an AI project and not sent yet is deleted immediately, past the trash, and its size is returned to the project; if that fails, the background pass deletes it. Attachments already bound to a message are left as they are, and so are files outside a project. `ids` is optional and an absent value is treated as an empty list, so a malformed request quietly changes nothing instead of failing. IDs that do not exist or belong to another user are skipped without being reported, so the answer confirms only that the call was accepted. Once the pass has run, the deletions cannot be undone.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsDeleteManyRequest: (body) The IDs of the attachments to delete, as a bare JSON array of strings. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSuccessResponse> 
     */
    open class func aiAttachmentsDeleteManyWithRequestBuilder(aiAttachmentsDeleteManyRequest: [String], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSuccessResponse> {
        let localVariablePath = "/api/2.0/ai/attachments/delete-many"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsDeleteManyRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSuccessResponse>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get one attachment
     
     See also:
     REST API Reference for aiAttachmentsGet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-get/
     - parameter aiAttachmentsGetRequest: (body) The ID of the attachment to read, as a bare JSON string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiAttachment
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsGet(aiAttachmentsGetRequest: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiAttachment {
        return try await aiAttachmentsGetWithRequestBuilder(aiAttachmentsGetRequest: aiAttachmentsGetRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get one attachment
     
     See also:
     REST API Reference for aiAttachmentsGet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-get/
     
     - POST /api/2.0/ai/attachments/get
     - Returns one attachment by its ID, whether it is still a draft or already bound to a message. The ID is required and has to be a non-empty string. An ID that no longer exists is not reported as 404: the answer is a null body with status 200, so treat a missing payload as no such attachment. Use `POST api/2.0/ai/attachments/get-many` to read several at once.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsGetRequest: (body) The ID of the attachment to read, as a bare JSON string. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiAttachment> 
     */
    open class func aiAttachmentsGetWithRequestBuilder(aiAttachmentsGetRequest: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiAttachment> {
        let localVariablePath = "/api/2.0/ai/attachments/get"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsGetRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiAttachment>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get many
     
     See also:
     REST API Reference for aiAttachmentsGetMany Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-get-many/
     - parameter aiAttachmentsGetManyRequest: (body) The IDs of the attachments to read, as a bare JSON array of strings. The answer is aligned with this array by position. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: [AiAttachment]
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsGetMany(aiAttachmentsGetManyRequest: [String], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> [AiAttachment] {
        return try await aiAttachmentsGetManyWithRequestBuilder(aiAttachmentsGetManyRequest: aiAttachmentsGetManyRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get many
     
     See also:
     REST API Reference for aiAttachmentsGetMany Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-get-many/
     
     - POST /api/2.0/ai/attachments/get-many
     - Returns several attachments in one call, aligned by position with the `ids` that were sent, so the answer can be zipped straight onto the request. An ID that no longer exists leaves its slot empty rather than shortening the list, which is how a caller tells which of them are gone. `ids` has to be present and non-empty - an empty batch is rejected rather than answered with an empty list - and names at most 100 attachments. Nothing is changed by the call.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsGetManyRequest: (body) The IDs of the attachments to read, as a bare JSON array of strings. The answer is aligned with this array by position. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<[AiAttachment]> 
     */
    open class func aiAttachmentsGetManyWithRequestBuilder(aiAttachmentsGetManyRequest: [String], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<[AiAttachment]> {
        let localVariablePath = "/api/2.0/ai/attachments/get-many"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsGetManyRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<[AiAttachment]>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get suggested questions
     
     See also:
     REST API Reference for aiAttachmentsGetSuggestedQuestions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-get-suggested-questions/
     - parameter aiAttachmentsGetSuggestedQuestionsRequest: (body) The ID of the attachment the form was attached under, as a bare JSON string. `{ id: ... }` is accepted as well. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSuggestedQuestionsResult
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsGetSuggestedQuestions(aiAttachmentsGetSuggestedQuestionsRequest: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSuggestedQuestionsResult {
        return try await aiAttachmentsGetSuggestedQuestionsWithRequestBuilder(aiAttachmentsGetSuggestedQuestionsRequest: aiAttachmentsGetSuggestedQuestionsRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get suggested questions
     
     See also:
     REST API Reference for aiAttachmentsGetSuggestedQuestions Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-get-suggested-questions/
     
     - POST /api/2.0/ai/attachments/suggested-questions
     - Returns the starter questions proposed for a form attached to a chat. The body is the attachment ID itself, as a bare JSON string. The questions are generated by the model of the `FormAnalysis` slot, or of the `Default` slot when that one is empty. The first call answers `status: pending` with no questions and starts the generation in the background; once it succeeds the questions are stored, pushed over the socket as the `form-suggested-questions` event to the room `{tenant}-form-analysis-{attachmentId}`, and every later call answers `status: ready` with up to four questions, each with the prompt sent when the user picks it. `status: unavailable` means the attachment is not a form that can be analysed, and asking again does not change it. A generation that finds no model, fails, or returns no usable question stores nothing, so the next call answers `pending` again and starts a new generation - a model call each time, and with no model configured the answer stays `pending` for good. Wait for the socket event rather than polling, and give up after a timeout.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsGetSuggestedQuestionsRequest: (body) The ID of the attachment the form was attached under, as a bare JSON string. `{ id: ... }` is accepted as well. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSuggestedQuestionsResult> 
     */
    open class func aiAttachmentsGetSuggestedQuestionsWithRequestBuilder(aiAttachmentsGetSuggestedQuestionsRequest: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSuggestedQuestionsResult> {
        let localVariablePath = "/api/2.0/ai/attachments/suggested-questions"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsGetSuggestedQuestionsRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSuggestedQuestionsResult>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Link to message
     
     See also:
     REST API Reference for aiAttachmentsLinkToMessage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-link-to-message/
     - parameter aiAttachmentsLinkToMessageRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSuccessResponse
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsLinkToMessage(aiAttachmentsLinkToMessageRequest: AiAttachmentsLinkToMessageRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSuccessResponse {
        return try await aiAttachmentsLinkToMessageWithRequestBuilder(aiAttachmentsLinkToMessageRequest: aiAttachmentsLinkToMessageRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Link to message
     
     See also:
     REST API Reference for aiAttachmentsLinkToMessage Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-link-to-message/
     
     - POST /api/2.0/ai/attachments/link-to-message
     - Binds draft attachments to the chat message that owns them, after that message has been persisted, so that deleting the message removes them too. All three of `ids`, `messageId` and `threadId` are required, `ids` names at most 100 attachments, and the references are verified rather than trusted: an unknown message answers 404, a message that belongs to a different thread answers 400, and attachments that no longer exist answer 404 naming each missing ID. That verification exists because the underlying binding call skips unknown IDs silently, which used to report success for a link that had not happened. Drafts stay unbound until this succeeds.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsLinkToMessageRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSuccessResponse> 
     */
    open class func aiAttachmentsLinkToMessageWithRequestBuilder(aiAttachmentsLinkToMessageRequest: AiAttachmentsLinkToMessageRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSuccessResponse> {
        let localVariablePath = "/api/2.0/ai/attachments/link-to-message"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsLinkToMessageRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSuccessResponse>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save file
     
     See also:
     REST API Reference for aiAttachmentsSaveFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-save-file/
     - parameter aiAttachmentsSaveFileRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiAttachment
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsSaveFile(aiAttachmentsSaveFileRequest: AiAttachmentsSaveFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiAttachment {
        return try await aiAttachmentsSaveFileWithRequestBuilder(aiAttachmentsSaveFileRequest: aiAttachmentsSaveFileRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save file
     
     See also:
     REST API Reference for aiAttachmentsSaveFile Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-save-file/
     
     - POST /api/2.0/ai/attachments/save-file
     - Stores one file attachment as a draft and returns it, so its ID can be attached to a message later. `input` carries the host `path` - the DocSpace entry ID the AI backend resolves server-side - a `content` that is required and discarded, the ONLYOFFICE numeric file `type`, and optionally a `title`. The text the model reads is extracted from the file by the portal: a `.txt`, `.md`, `.json` or `.csv` file is read as UTF-8, a byte order mark honoured, so a file in a single-byte encoding comes back with U+FFFD in place of each byte that is not UTF-8; such a file is refused when its first 8192 characters hold a C0 control character (U+0000 to U+001F) other than tab, line feed, vertical tab, form feed, carriage return, Ctrl-Z or escape, which also refuses a document renamed to `.txt`. A file with no text to extract is refused, and so are archives, whatever their declared name says. Drafts are not bound to a conversation until `POST api/2.0/ai/attachments/link-to-message` is called, so an unlinked draft outlives the round that created it.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsSaveFileRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiAttachment> 
     */
    open class func aiAttachmentsSaveFileWithRequestBuilder(aiAttachmentsSaveFileRequest: AiAttachmentsSaveFileRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiAttachment> {
        let localVariablePath = "/api/2.0/ai/attachments/save-file"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsSaveFileRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiAttachment>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save files many
     
     See also:
     REST API Reference for aiAttachmentsSaveFilesMany Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-save-files-many/
     - parameter aiAttachmentsSaveFilesManyRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: [AiAttachment]
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiAttachmentsSaveFilesMany(aiAttachmentsSaveFilesManyRequest: AiAttachmentsSaveFilesManyRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> [AiAttachment] {
        return try await aiAttachmentsSaveFilesManyWithRequestBuilder(aiAttachmentsSaveFilesManyRequest: aiAttachmentsSaveFilesManyRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save files many
     
     See also:
     REST API Reference for aiAttachmentsSaveFilesMany Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-attachments-save-files-many/
     
     - POST /api/2.0/ai/attachments/save-files-many
     - Stores several file attachments as drafts in one round trip and returns them in the order they were sent. Each entry is validated exactly as the single-file operation validates its `input`, and the first bad one rejects the whole batch with its index named in the message - nothing is stored. `inputs` has to be present and an array: an absent or null value is a malformed request rather than an empty batch, and only an explicit empty array means no files. A batch names at most 100 files. Follow up with `POST api/2.0/ai/attachments/link-to-message` to bind the drafts to a message.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiAttachmentsSaveFilesManyRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<[AiAttachment]> 
     */
    open class func aiAttachmentsSaveFilesManyWithRequestBuilder(aiAttachmentsSaveFilesManyRequest: AiAttachmentsSaveFilesManyRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<[AiAttachment]> {
        let localVariablePath = "/api/2.0/ai/attachments/save-files-many"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiAttachmentsSaveFilesManyRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<[AiAttachment]>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
