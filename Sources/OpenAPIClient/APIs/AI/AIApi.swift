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

open class AIApi {

    /**
     Approve tool call
     
     See also:
     REST API Reference for aiApproveToolCall Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-approve-tool-call/
     - parameter aiApproveToolCallRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSendWithStream200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiApproveToolCall(aiApproveToolCallRequest: AiApproveToolCallRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response {
        return try await aiApproveToolCallWithRequestBuilder(aiApproveToolCallRequest: aiApproveToolCallRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Approve tool call
     
     See also:
     REST API Reference for aiApproveToolCall Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-approve-tool-call/
     
     - POST /api/2.0/ai/ai/approve-tool-call
     - Resumes a chat round that a tool call has paused, and streams the continuation as newline-delimited `ChatEvent` objects. The result supplied in the request is persisted onto the assistant message that issued the call, so the tool is not executed here - the caller runs it and reports the outcome. The round continues against the augmented history and may pause again on a further tool call. Call `POST api/2.0/ai/ai/deny-tool-call` instead to refuse the call and let the model answer without it. The project context is applied again on resume: when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. A `queueId` lets `POST api/2.0/ai/ai/queue-messages` hand the round messages the user writes while it runs; `queuedMessages` carries those queued before the request left, stored once every tool call of the answer has its result. A `queueId` that a running round of the caller still holds is refused with 409.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiApproveToolCallRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSendWithStream200Response> 
     */
    open class func aiApproveToolCallWithRequestBuilder(aiApproveToolCallRequest: AiApproveToolCallRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSendWithStream200Response> {
        let localVariablePath = "/api/2.0/ai/ai/approve-tool-call"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiApproveToolCallRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSendWithStream200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Deny tool call
     
     See also:
     REST API Reference for aiDenyToolCall Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-deny-tool-call/
     - parameter aiToolCallData: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSendWithStream200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiDenyToolCall(aiToolCallData: AiToolCallData, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response {
        return try await aiDenyToolCallWithRequestBuilder(aiToolCallData: aiToolCallData, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Deny tool call
     
     See also:
     REST API Reference for aiDenyToolCall Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-deny-tool-call/
     
     - POST /api/2.0/ai/ai/deny-tool-call
     - Refuses the tool call a chat round is paused on and resumes it immediately, streaming the continuation as newline-delimited `ChatEvent` objects. The literal `User deny tool call` is persisted in place of the tool result, so the model sees an explicit refusal rather than a missing answer and may reply without the tool or ask for something else. Nothing is executed and no result is accepted from the caller. Use `POST api/2.0/ai/ai/approve-tool-call` to supply a result instead. The project context is applied again on resume: when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. A `queueId` lets `POST api/2.0/ai/ai/queue-messages` hand the round messages the user writes while it runs; `queuedMessages` carries those queued before the request left, stored once every tool call of the answer has its result. A `queueId` that a running round of the caller still holds is refused with 409.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiToolCallData: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSendWithStream200Response> 
     */
    open class func aiDenyToolCallWithRequestBuilder(aiToolCallData: AiToolCallData, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSendWithStream200Response> {
        let localVariablePath = "/api/2.0/ai/ai/deny-tool-call"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiToolCallData, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSendWithStream200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Queue messages for a running reply
     
     See also:
     REST API Reference for aiQueueMessages Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-queue-messages/
     - parameter aiQueueMessagesRequest: (body) The `queueId` the round's request carried, and the messages queued since that request left, oldest first, each with its client `id`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiQueueMessages200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiQueueMessages(aiQueueMessagesRequest: AiQueueMessagesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiQueueMessages200Response {
        return try await aiQueueMessagesWithRequestBuilder(aiQueueMessagesRequest: aiQueueMessagesRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Queue messages for a running reply
     
     See also:
     REST API Reference for aiQueueMessages Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-queue-messages/
     
     - POST /api/2.0/ai/ai/queue-messages
     - Hands messages the user wrote while a reply runs to the round of that reply. The round is the one whose request carried the same `queueId` - `POST api/2.0/ai/ai/send-with-stream`, `approve-tool-call` or `deny-tool-call` - sent by the same user, and it takes messages from the moment the service's checks of its request have passed until its response ends. Each message is a user message like the round's own `userMessage`, with text or an attachment, and carries a client `id`: a message whose `id` the round already holds - from the `queuedMessages` of its request, from an earlier call or from an earlier message of this call - is taken once. The round stores a message where it next reads its queue: right after its user message when a send has not got past that yet, else once every tool call of an answer has its result. Its stream then yields `user-message-stored` with that `id` as `clientMessageId`, and the model answers the message in the same reply. A round that reads no more - its answer ends without a tool call, pauses for approval or is stopped - ends without storing what it took, so a message with no such event is the caller's to send again, in a later round. The answer is 409 when no round of this `queueId` and caller is open - the round's request is still being checked, the round has ended, opened no queue, or took its last message more than an hour ago - and when taking the messages would give the round more than 50 messages or more than 512 KiB of JSON from this route (the `queuedMessages` of its request not counted), in which case none of them is taken.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiQueueMessagesRequest: (body) The `queueId` the round's request carried, and the messages queued since that request left, oldest first, each with its client `id`. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiQueueMessages200Response> 
     */
    open class func aiQueueMessagesWithRequestBuilder(aiQueueMessagesRequest: AiQueueMessagesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiQueueMessages200Response> {
        let localVariablePath = "/api/2.0/ai/ai/queue-messages"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiQueueMessagesRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiQueueMessages200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Regenerate stream
     
     See also:
     REST API Reference for aiRegenerateStream Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-regenerate-stream/
     - parameter aiRegenerateStreamRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSendWithStream200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiRegenerateStream(aiRegenerateStreamRequest: AiRegenerateStreamRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response {
        return try await aiRegenerateStreamWithRequestBuilder(aiRegenerateStreamRequest: aiRegenerateStreamRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Regenerate stream
     
     See also:
     REST API Reference for aiRegenerateStream Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-regenerate-stream/
     
     - POST /api/2.0/ai/ai/regenerate-stream
     - Re-rolls the last assistant reply of an existing thread: the previous reply and any tool-call hops after the last user message are replaced, and a fresh reply is streamed as newline-delimited `ChatEvent` objects against the unchanged prompt. The thread has to exist already, `threadId` is required, and no title is generated. A finished previous reply is kept as an earlier version in the new reply's `metadata.custom.replyVersions`, so the user can switch back to it; only the active version is the message's content and the history the model gets next. Unlike `send-with-stream` the profile is not verified before the stream opens, so an unusable model surfaces as an error frame inside the 200 rather than as a 4xx. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiRegenerateStreamRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSendWithStream200Response> 
     */
    open class func aiRegenerateStreamWithRequestBuilder(aiRegenerateStreamRequest: AiRegenerateStreamRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSendWithStream200Response> {
        let localVariablePath = "/api/2.0/ai/ai/regenerate-stream"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiRegenerateStreamRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSendWithStream200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Run an AI action
     
     See also:
     REST API Reference for aiSend Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send/
     - parameter aiSendRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiThreadMessageLike
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSend(aiSendRequest: AiSendRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiThreadMessageLike {
        return try await aiSendWithRequestBuilder(aiSendRequest: aiSendRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Run an AI action
     
     See also:
     REST API Reference for aiSend Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send/
     
     - POST /api/2.0/ai/ai/send
     - Runs one AI action and returns the whole answer as a single JSON document. The model is the profile bound to `actionType`, falling back to the `Default` assignment slot, so this operation accepts no `profileId` of its own. `actionType` has to be a known action and `userMessage` has to carry text or an attachment, or the call answers 400 before anything runs. Nothing is persisted - no thread is opened, no message is stored and no title is generated - which makes it the one to use for a stand-alone completion rather than for a conversation. `contextEntityId` is the folder or room the caller is in and sets the location of the round; `entityId` is the AI project the chat runs in, and is omitted outside a project. For a conversation that keeps its history, use `POST api/2.0/ai/ai/send-with-stream` instead. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSendRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiThreadMessageLike> 
     */
    open class func aiSendWithRequestBuilder(aiSendRequest: AiSendRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiThreadMessageLike> {
        let localVariablePath = "/api/2.0/ai/ai/send"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSendRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiThreadMessageLike>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Send custom
     
     See also:
     REST API Reference for aiSendCustom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-custom/
     - parameter aiSendCustomRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiThreadMessageLike
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSendCustom(aiSendCustomRequest: AiSendCustomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiThreadMessageLike {
        return try await aiSendCustomWithRequestBuilder(aiSendCustomRequest: aiSendCustomRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send custom
     
     See also:
     REST API Reference for aiSendCustom Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-custom/
     
     - POST /api/2.0/ai/ai/send-custom
     - Runs a free-form one-turn call against a system prompt supplied in the request, with no thread, no history and nothing persisted. The model is the explicit `profileId`, which has to name an existing profile, or the `Default` assignment slot when none is sent. `systemPrompt` is required and `userMessage` has to carry text or an attachment, or the call answers 400 before anything runs. The shape of the answer depends on the body rather than on the route: with `isStream: true` it arrives as a newline-delimited stream of chat events, and without it as a single JSON document, so a client has to handle both; `isStream` has to be a real boolean when sent, a string is refused. With no thread there is no scope either: the entry the round is attributed to is `actionArgs.entityId`, which only this operation reads. Use `POST api/2.0/ai/ai/send` when the prompt should come from the portal's own action configuration instead of from the caller.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSendCustomRequest: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiThreadMessageLike> 
     */
    open class func aiSendCustomWithRequestBuilder(aiSendCustomRequest: AiSendCustomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiThreadMessageLike> {
        let localVariablePath = "/api/2.0/ai/ai/send-custom"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSendCustomRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiThreadMessageLike>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Send with stream
     
     See also:
     REST API Reference for aiSendWithStream Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-with-stream/
     - parameter aiSendStreamBody: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSendWithStream200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSendWithStream(aiSendStreamBody: AiSendStreamBody, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response {
        return try await aiSendWithStreamWithRequestBuilder(aiSendStreamBody: aiSendStreamBody, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Send with stream
     
     See also:
     REST API Reference for aiSendWithStream Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-with-stream/
     
     - POST /api/2.0/ai/ai/send-with-stream
     - Runs one chat round and streams it back as newline-delimited `ChatEvent` objects. Omitting `threadId` opens a new thread, which requires that `entityId`, when sent, names an AI project the caller can chat in, and that a profile resolves; the user message and the reply are persisted either way, and a new thread also gets a generated title. `contextEntityId` is the folder or room the caller is in: it is the location the prompt describes and the folder a generated file is saved into (My documents when there is none); inside a project it is omitted and the project's folder context takes its place. The model is settled in a fixed order - the project's model inside a project overrides everything, then the explicit `profileId`, then the one stored on the thread, then the `Chat` assignment - and the effective profile is checked before the stream opens, so an unknown one fails with 400 rather than as an error buried in a 200. A tool call pauses the round and ends the stream; resume it with `POST api/2.0/ai/ai/approve-tool-call` or `POST api/2.0/ai/ai/deny-tool-call`. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. A `queueId` lets `POST api/2.0/ai/ai/queue-messages` hand the round messages the user writes while it runs; `queuedMessages` carries those queued before the request left, stored right after the round's user message. A `queueId` that a running round of the caller still holds is refused with 409.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSendStreamBody: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSendWithStream200Response> 
     */
    open class func aiSendWithStreamWithRequestBuilder(aiSendStreamBody: AiSendStreamBody, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSendWithStream200Response> {
        let localVariablePath = "/api/2.0/ai/ai/send-with-stream"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSendStreamBody, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSendWithStream200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Stream a chat in OpenAI format
     
     See also:
     REST API Reference for aiSendWithStreamOpenAI Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-with-stream-open-ai/
     - parameter aiSendStreamBody: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiOpenAIStreamChunk
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSendWithStreamOpenAI(aiSendStreamBody: AiSendStreamBody, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiOpenAIStreamChunk {
        return try await aiSendWithStreamOpenAIWithRequestBuilder(aiSendStreamBody: aiSendStreamBody, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Stream a chat in OpenAI format
     
     See also:
     REST API Reference for aiSendWithStreamOpenAI Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-with-stream-open-ai/
     
     - POST /api/2.0/ai/ai/send-with-stream-openai
     - The same chat round as `send-with-stream`, re-encoded as a server-sent-events stream of OpenAI `chat.completion.chunk` objects terminated by a `[DONE]` sentinel. Thread handling, persistence, title generation and the checks made before the stream opens are identical - an empty user message, more attachments than the per-kind cap and a new thread that cannot be created are refused the same way - and a tool call ends the stream with `finish_reason: tool_calls` instead of a pause event - resume it through the same approve and deny operations. Choose this route only for a client that already speaks the OpenAI wire format; `POST api/2.0/ai/ai/send-with-stream` is the native one. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. `queuedMessages` carries the messages the user queued before the request left, stored right after the round's user message. A malformed `queuedMessages` or `queueId` is refused as on `send-with-stream`, but no `queueId` opens a live queue here: the stream reports no stored user message, so a caller could not tell which queued message the round took.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSendStreamBody: (body)  
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiOpenAIStreamChunk> 
     */
    open class func aiSendWithStreamOpenAIWithRequestBuilder(aiSendStreamBody: AiSendStreamBody, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiOpenAIStreamChunk> {
        let localVariablePath = "/api/2.0/ai/ai/send-with-stream-openai"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSendStreamBody, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiOpenAIStreamChunk>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
