# AIApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**aiApproveToolCall**](AIApi.md#aiapprovetoolcall) | **POST** /api/2.0/ai/ai/approve-tool-call | Approve tool call
[**aiDenyToolCall**](AIApi.md#aidenytoolcall) | **POST** /api/2.0/ai/ai/deny-tool-call | Deny tool call
[**aiQueueMessages**](AIApi.md#aiqueuemessages) | **POST** /api/2.0/ai/ai/queue-messages | Queue messages for a running reply
[**aiRegenerateStream**](AIApi.md#airegeneratestream) | **POST** /api/2.0/ai/ai/regenerate-stream | Regenerate stream
[**aiSend**](AIApi.md#aisend) | **POST** /api/2.0/ai/ai/send | Run an AI action
[**aiSendCustom**](AIApi.md#aisendcustom) | **POST** /api/2.0/ai/ai/send-custom | Send custom
[**aiSendWithStream**](AIApi.md#aisendwithstream) | **POST** /api/2.0/ai/ai/send-with-stream | Send with stream
[**aiSendWithStreamOpenAI**](AIApi.md#aisendwithstreamopenai) | **POST** /api/2.0/ai/ai/send-with-stream-openai | Stream a chat in OpenAI format


# **aiApproveToolCall**
```swift
    open class func aiApproveToolCall(aiApproveToolCallRequest: AiApproveToolCallRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response
```

Resumes a chat round that a tool call has paused, and streams the continuation as newline-delimited `ChatEvent` objects. The result supplied in the request is persisted onto the assistant message that issued the call, so the tool is not executed here - the caller runs it and reports the outcome. The round continues against the augmented history and may pause again on a further tool call. Call `POST api/2.0/ai/ai/deny-tool-call` instead to refuse the call and let the model answer without it. The project context is applied again on resume: when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. A `queueId` lets `POST api/2.0/ai/ai/queue-messages` hand the round messages the user writes while it runs; `queuedMessages` carries those queued before the request left, stored once every tool call of the answer has its result. A `queueId` that a running round of the caller still holds is refused with 409.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-approve-tool-call/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiApproveToolCallRequest** | [**AiApproveToolCallRequest**](AiApproveToolCallRequest.md) |  | 

### Return type

[**AiSendWithStream200Response**](AiSendWithStream200Response.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiApproveToolCallRequest = AiApproveToolCallRequest(result: 123, allowAlways: false, threadId: "threadId_example", messageId: "messageId_example", idx: 123, message: AiThreadMessageLike(id: "id_example", role: "role_example", content: AiThreadMessageLike_content(), createdAt: "createdAt_example", status: AiThreadMessageLike_status(type: "type_example", reason: "reason_example", error: AiChatErrorPayload(code: "code_example", message: "message_example", cause: nil)), metadata: 123, attachments: [123]), actionArgs: AiActionArgs(tools: [AiMCPItem(name: "name_example", description: "description_example", inputSchema: 123, enabled: true, serverType: "serverType_example", requireApproval: false, annotations: AiToolAnnotations(title: "title_example", readOnlyHint: false, destructiveHint: false, idempotentHint: false, openWorldHint: false), strict: false, inputExamples: [123], deferLoading: false, allowedCallers: ["allowedCallers_example"])], isReasoning: false, reasoningLevel: AiReasoningLevel(), prompt: AiActionArgs_prompt(mode: "mode_example", text: "text_example"), toolInstructions: "TODO", contextRooms: [AiContextRoomRef(cloud: "cloud_example", id: "id_example", skills: [AiRoomSkill(id: "id_example", name: "name_example", description: "description_example")])], knowledgeRooms: [AiKnowledgeRoomRef(cloud: "cloud_example", id: "id_example")], knowledgeRoom: nil, folderContexts: [AiFolderContextRef(cloud: "cloud_example", id: "id_example")], folderContext: nil, entityId: "entityId_example"), entityId: "entityId_example", contextEntityId: "contextEntityId_example", profileId: "profileId_example", queuedMessages: [nil], queueId: "queueId_example") // AiApproveToolCallRequest | 

// Approve tool call
do {
    let response = try await AIApi.aiApproveToolCall(aiApproveToolCallRequest: aiApproveToolCallRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/x-ndjson, application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiDenyToolCall**
```swift
    open class func aiDenyToolCall(aiToolCallData: AiToolCallData, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response
```

Refuses the tool call a chat round is paused on and resumes it immediately, streaming the continuation as newline-delimited `ChatEvent` objects. The literal `User deny tool call` is persisted in place of the tool result, so the model sees an explicit refusal rather than a missing answer and may reply without the tool or ask for something else. Nothing is executed and no result is accepted from the caller. Use `POST api/2.0/ai/ai/approve-tool-call` to supply a result instead. The project context is applied again on resume: when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. A `queueId` lets `POST api/2.0/ai/ai/queue-messages` hand the round messages the user writes while it runs; `queuedMessages` carries those queued before the request left, stored once every tool call of the answer has its result. A `queueId` that a running round of the caller still holds is refused with 409.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-deny-tool-call/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiToolCallData** | [**AiToolCallData**](AiToolCallData.md) |  | 

### Return type

[**AiSendWithStream200Response**](AiSendWithStream200Response.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiToolCallData = AiToolCallData(threadId: "threadId_example", messageId: "messageId_example", idx: 123, message: AiThreadMessageLike(id: "id_example", role: "role_example", content: AiThreadMessageLike_content(), createdAt: "createdAt_example", status: AiThreadMessageLike_status(type: "type_example", reason: "reason_example", error: AiChatErrorPayload(code: "code_example", message: "message_example", cause: nil)), metadata: 123, attachments: [123]), actionArgs: AiActionArgs(tools: [AiMCPItem(name: "name_example", description: "description_example", inputSchema: 123, enabled: true, serverType: "serverType_example", requireApproval: false, annotations: AiToolAnnotations(title: "title_example", readOnlyHint: false, destructiveHint: false, idempotentHint: false, openWorldHint: false), strict: false, inputExamples: [123], deferLoading: false, allowedCallers: ["allowedCallers_example"])], isReasoning: false, reasoningLevel: AiReasoningLevel(), prompt: AiActionArgs_prompt(mode: "mode_example", text: "text_example"), toolInstructions: "TODO", contextRooms: [AiContextRoomRef(cloud: "cloud_example", id: "id_example", skills: [AiRoomSkill(id: "id_example", name: "name_example", description: "description_example")])], knowledgeRooms: [AiKnowledgeRoomRef(cloud: "cloud_example", id: "id_example")], knowledgeRoom: nil, folderContexts: [AiFolderContextRef(cloud: "cloud_example", id: "id_example")], folderContext: nil, entityId: "entityId_example"), entityId: "entityId_example", contextEntityId: "contextEntityId_example", profileId: "profileId_example", queuedMessages: [nil], queueId: "queueId_example") // AiToolCallData | 

// Deny tool call
do {
    let response = try await AIApi.aiDenyToolCall(aiToolCallData: aiToolCallData)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/x-ndjson, application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiQueueMessages**
```swift
    open class func aiQueueMessages(aiQueueMessagesRequest: AiQueueMessagesRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiQueueMessages200Response
```

Hands messages the user wrote while a reply runs to the round of that reply. The round is the one whose request carried the same `queueId` - `POST api/2.0/ai/ai/send-with-stream`, `approve-tool-call` or `deny-tool-call` - sent by the same user, and it takes messages from the moment the service's checks of its request have passed until its response ends. Each message is a user message like the round's own `userMessage`, with text or an attachment, and carries a client `id`: a message whose `id` the round already holds - from the `queuedMessages` of its request, from an earlier call or from an earlier message of this call - is taken once. The round stores a message where it next reads its queue: right after its user message when a send has not got past that yet, else once every tool call of an answer has its result. Its stream then yields `user-message-stored` with that `id` as `clientMessageId`, and the model answers the message in the same reply. A round that reads no more - its answer ends without a tool call, pauses for approval or is stopped - ends without storing what it took, so a message with no such event is the caller's to send again, in a later round. The answer is 409 when no round of this `queueId` and caller is open - the round's request is still being checked, the round has ended, opened no queue, or took its last message more than an hour ago - and when taking the messages would give the round more than 50 messages or more than 512 KiB of JSON from this route (the `queuedMessages` of its request not counted), in which case none of them is taken.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-queue-messages/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiQueueMessagesRequest** | [**AiQueueMessagesRequest**](AiQueueMessagesRequest.md) | The `queueId` the round's request carried, and the messages queued since that request left, oldest first, each with its client `id`. | 

### Return type

[**AiQueueMessages200Response**](AiQueueMessages200Response.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiQueueMessagesRequest = AiQueueMessagesRequest(queueId: "queueId_example", messages: [AiQueueMessagesRequest_messages_inner(id: "id_example", content: 123)]) // AiQueueMessagesRequest | The `queueId` the round's request carried, and the messages queued since that request left, oldest first, each with its client `id`.

// Queue messages for a running reply
do {
    let response = try await AIApi.aiQueueMessages(aiQueueMessagesRequest: aiQueueMessagesRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiRegenerateStream**
```swift
    open class func aiRegenerateStream(aiRegenerateStreamRequest: AiRegenerateStreamRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response
```

Re-rolls the last assistant reply of an existing thread: the previous reply and any tool-call hops after the last user message are replaced, and a fresh reply is streamed as newline-delimited `ChatEvent` objects against the unchanged prompt. The thread has to exist already, `threadId` is required, and no title is generated. A finished previous reply is kept as an earlier version in the new reply's `metadata.custom.replyVersions`, so the user can switch back to it; only the active version is the message's content and the history the model gets next. Unlike `send-with-stream` the profile is not verified before the stream opens, so an unusable model surfaces as an error frame inside the 200 rather than as a 4xx. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-regenerate-stream/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiRegenerateStreamRequest** | [**AiRegenerateStreamRequest**](AiRegenerateStreamRequest.md) |  | 

### Return type

[**AiSendWithStream200Response**](AiSendWithStream200Response.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiRegenerateStreamRequest = AiRegenerateStreamRequest(threadId: "threadId_example", messageId: "messageId_example", keepCount: 123, expectedLength: 123, actionArgs: AiActionArgs(tools: [AiMCPItem(name: "name_example", description: "description_example", inputSchema: 123, enabled: true, serverType: "serverType_example", requireApproval: false, annotations: AiToolAnnotations(title: "title_example", readOnlyHint: false, destructiveHint: false, idempotentHint: false, openWorldHint: false), strict: false, inputExamples: [123], deferLoading: false, allowedCallers: ["allowedCallers_example"])], isReasoning: false, reasoningLevel: AiReasoningLevel(), prompt: AiActionArgs_prompt(mode: "mode_example", text: "text_example"), toolInstructions: "TODO", contextRooms: [AiContextRoomRef(cloud: "cloud_example", id: "id_example", skills: [AiRoomSkill(id: "id_example", name: "name_example", description: "description_example")])], knowledgeRooms: [AiKnowledgeRoomRef(cloud: "cloud_example", id: "id_example")], knowledgeRoom: nil, folderContexts: [AiFolderContextRef(cloud: "cloud_example", id: "id_example")], folderContext: nil, entityId: "entityId_example"), entityId: "entityId_example", contextEntityId: "contextEntityId_example", profileId: "profileId_example") // AiRegenerateStreamRequest | 

// Regenerate stream
do {
    let response = try await AIApi.aiRegenerateStream(aiRegenerateStreamRequest: aiRegenerateStreamRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/x-ndjson, application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiSend**
```swift
    open class func aiSend(aiSendRequest: AiSendRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiThreadMessageLike
```

Runs one AI action and returns the whole answer as a single JSON document. The model is the profile bound to `actionType`, falling back to the `Default` assignment slot, so this operation accepts no `profileId` of its own. `actionType` has to be a known action and `userMessage` has to carry text or an attachment, or the call answers 400 before anything runs. Nothing is persisted - no thread is opened, no message is stored and no title is generated - which makes it the one to use for a stand-alone completion rather than for a conversation. `contextEntityId` is the folder or room the caller is in and sets the location of the round; `entityId` is the AI project the chat runs in, and is omitted outside a project. For a conversation that keeps its history, use `POST api/2.0/ai/ai/send-with-stream` instead. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiSendRequest** | [**AiSendRequest**](AiSendRequest.md) |  | 

### Return type

[**AiThreadMessageLike**](AiThreadMessageLike.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiSendRequest = AiSendRequest(actionType: AiActionType(), userMessage: AiThreadMessageLike(id: "id_example", role: "role_example", content: AiThreadMessageLike_content(), createdAt: "createdAt_example", status: AiThreadMessageLike_status(type: "type_example", reason: "reason_example", error: AiChatErrorPayload(code: "code_example", message: "message_example", cause: nil)), metadata: 123, attachments: [123]), actionArgs: AiActionArgs(tools: [AiMCPItem(name: "name_example", description: "description_example", inputSchema: 123, enabled: true, serverType: "serverType_example", requireApproval: false, annotations: AiToolAnnotations(title: "title_example", readOnlyHint: false, destructiveHint: false, idempotentHint: false, openWorldHint: false), strict: false, inputExamples: [123], deferLoading: false, allowedCallers: ["allowedCallers_example"])], isReasoning: false, reasoningLevel: AiReasoningLevel(), prompt: AiActionArgs_prompt(mode: "mode_example", text: "text_example"), toolInstructions: "TODO", contextRooms: [AiContextRoomRef(cloud: "cloud_example", id: "id_example", skills: [AiRoomSkill(id: "id_example", name: "name_example", description: "description_example")])], knowledgeRooms: [AiKnowledgeRoomRef(cloud: "cloud_example", id: "id_example")], knowledgeRoom: nil, folderContexts: [AiFolderContextRef(cloud: "cloud_example", id: "id_example")], folderContext: nil, entityId: "entityId_example"), entityId: "entityId_example", contextEntityId: "contextEntityId_example") // AiSendRequest | 

// Run an AI action
do {
    let response = try await AIApi.aiSend(aiSendRequest: aiSendRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiSendCustom**
```swift
    open class func aiSendCustom(aiSendCustomRequest: AiSendCustomRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiThreadMessageLike
```

Runs a free-form one-turn call against a system prompt supplied in the request, with no thread, no history and nothing persisted. The model is the explicit `profileId`, which has to name an existing profile, or the `Default` assignment slot when none is sent. `systemPrompt` is required and `userMessage` has to carry text or an attachment, or the call answers 400 before anything runs. The shape of the answer depends on the body rather than on the route: with `isStream: true` it arrives as a newline-delimited stream of chat events, and without it as a single JSON document, so a client has to handle both; `isStream` has to be a real boolean when sent, a string is refused. With no thread there is no scope either: the entry the round is attributed to is `actionArgs.entityId`, which only this operation reads. Use `POST api/2.0/ai/ai/send` when the prompt should come from the portal's own action configuration instead of from the caller.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-custom/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiSendCustomRequest** | [**AiSendCustomRequest**](AiSendCustomRequest.md) |  | 

### Return type

[**AiThreadMessageLike**](AiThreadMessageLike.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiSendCustomRequest = AiSendCustomRequest(isStream: false, systemPrompt: "systemPrompt_example", userMessage: AiThreadMessageLike(id: "id_example", role: "role_example", content: AiThreadMessageLike_content(), createdAt: "createdAt_example", status: AiThreadMessageLike_status(type: "type_example", reason: "reason_example", error: AiChatErrorPayload(code: "code_example", message: "message_example", cause: nil)), metadata: 123, attachments: [123]), actionArgs: AiActionArgs(tools: [AiMCPItem(name: "name_example", description: "description_example", inputSchema: 123, enabled: true, serverType: "serverType_example", requireApproval: false, annotations: AiToolAnnotations(title: "title_example", readOnlyHint: false, destructiveHint: false, idempotentHint: false, openWorldHint: false), strict: false, inputExamples: [123], deferLoading: false, allowedCallers: ["allowedCallers_example"])], isReasoning: false, reasoningLevel: AiReasoningLevel(), prompt: AiActionArgs_prompt(mode: "mode_example", text: "text_example"), toolInstructions: "TODO", contextRooms: [AiContextRoomRef(cloud: "cloud_example", id: "id_example", skills: [AiRoomSkill(id: "id_example", name: "name_example", description: "description_example")])], knowledgeRooms: [AiKnowledgeRoomRef(cloud: "cloud_example", id: "id_example")], knowledgeRoom: nil, folderContexts: [AiFolderContextRef(cloud: "cloud_example", id: "id_example")], folderContext: nil, entityId: "entityId_example"), profileId: "profileId_example") // AiSendCustomRequest | 

// Send custom
do {
    let response = try await AIApi.aiSendCustom(aiSendCustomRequest: aiSendCustomRequest)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiSendWithStream**
```swift
    open class func aiSendWithStream(aiSendStreamBody: AiSendStreamBody, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSendWithStream200Response
```

Runs one chat round and streams it back as newline-delimited `ChatEvent` objects. Omitting `threadId` opens a new thread, which requires that `entityId`, when sent, names an AI project the caller can chat in, and that a profile resolves; the user message and the reply are persisted either way, and a new thread also gets a generated title. `contextEntityId` is the folder or room the caller is in: it is the location the prompt describes and the folder a generated file is saved into (My documents when there is none); inside a project it is omitted and the project's folder context takes its place. The model is settled in a fixed order - the project's model inside a project overrides everything, then the explicit `profileId`, then the one stored on the thread, then the `Chat` assignment - and the effective profile is checked before the stream opens, so an unknown one fails with 400 rather than as an error buried in a 200. A tool call pauses the round and ends the stream; resume it with `POST api/2.0/ai/ai/approve-tool-call` or `POST api/2.0/ai/ai/deny-tool-call`. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. A `queueId` lets `POST api/2.0/ai/ai/queue-messages` hand the round messages the user writes while it runs; `queuedMessages` carries those queued before the request left, stored right after the round's user message. A `queueId` that a running round of the caller still holds is refused with 409.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-with-stream/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiSendStreamBody** | [**AiSendStreamBody**](AiSendStreamBody.md) |  | 

### Return type

[**AiSendWithStream200Response**](AiSendWithStream200Response.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiSendStreamBody = AiSendStreamBody(threadId: "threadId_example", userMessage: AiThreadMessageLike(id: "id_example", role: "role_example", content: AiThreadMessageLike_content(), createdAt: "createdAt_example", status: AiThreadMessageLike_status(type: "type_example", reason: "reason_example", error: AiChatErrorPayload(code: "code_example", message: "message_example", cause: nil)), metadata: 123, attachments: [123]), actionArgs: AiActionArgs(tools: [AiMCPItem(name: "name_example", description: "description_example", inputSchema: 123, enabled: true, serverType: "serverType_example", requireApproval: false, annotations: AiToolAnnotations(title: "title_example", readOnlyHint: false, destructiveHint: false, idempotentHint: false, openWorldHint: false), strict: false, inputExamples: [123], deferLoading: false, allowedCallers: ["allowedCallers_example"])], isReasoning: false, reasoningLevel: AiReasoningLevel(), prompt: AiActionArgs_prompt(mode: "mode_example", text: "text_example"), toolInstructions: "TODO", contextRooms: [AiContextRoomRef(cloud: "cloud_example", id: "id_example", skills: [AiRoomSkill(id: "id_example", name: "name_example", description: "description_example")])], knowledgeRooms: [AiKnowledgeRoomRef(cloud: "cloud_example", id: "id_example")], knowledgeRoom: nil, folderContexts: [AiFolderContextRef(cloud: "cloud_example", id: "id_example")], folderContext: nil, entityId: "entityId_example"), entityId: "entityId_example", contextEntityId: "contextEntityId_example", profileId: "profileId_example", queuedMessages: [nil], queueId: "queueId_example") // AiSendStreamBody | 

// Send with stream
do {
    let response = try await AIApi.aiSendWithStream(aiSendStreamBody: aiSendStreamBody)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/x-ndjson, application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **aiSendWithStreamOpenAI**
```swift
    open class func aiSendWithStreamOpenAI(aiSendStreamBody: AiSendStreamBody, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiOpenAIStreamChunk
```

The same chat round as `send-with-stream`, re-encoded as a server-sent-events stream of OpenAI `chat.completion.chunk` objects terminated by a `[DONE]` sentinel. Thread handling, persistence, title generation and the checks made before the stream opens are identical - an empty user message, more attachments than the per-kind cap and a new thread that cannot be created are refused the same way - and a tool call ends the stream with `finish_reason: tool_calls` instead of a pause event - resume it through the same approve and deny operations. Choose this route only for a client that already speaks the OpenAI wire format; `POST api/2.0/ai/ai/send-with-stream` is the native one. The skills of the Instructions rooms in `actionArgs.contextRooms` are read again for the round, so the list only has to name the rooms; when `entityId` names an AI project, the project's own linked rooms replace `actionArgs.contextRooms` and `actionArgs.knowledgeRooms`, and its model replaces `profileId`. `queuedMessages` carries the messages the user queued before the request left, stored right after the round's user message. A malformed `queuedMessages` or `queueId` is refused as on `send-with-stream`, but no `queueId` opens a live queue here: the stream reports no stored user message, so a caller could not tell which queued message the round took.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-send-with-stream-open-ai/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiSendStreamBody** | [**AiSendStreamBody**](AiSendStreamBody.md) |  | 

### Return type

[**AiOpenAIStreamChunk**](AiOpenAIStreamChunk.md)

### Authorization

[cookieAuth](../README.md#cookieAuth), [bearerAuth](../README.md#bearerAuth)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let aiSendStreamBody = AiSendStreamBody(threadId: "threadId_example", userMessage: AiThreadMessageLike(id: "id_example", role: "role_example", content: AiThreadMessageLike_content(), createdAt: "createdAt_example", status: AiThreadMessageLike_status(type: "type_example", reason: "reason_example", error: AiChatErrorPayload(code: "code_example", message: "message_example", cause: nil)), metadata: 123, attachments: [123]), actionArgs: AiActionArgs(tools: [AiMCPItem(name: "name_example", description: "description_example", inputSchema: 123, enabled: true, serverType: "serverType_example", requireApproval: false, annotations: AiToolAnnotations(title: "title_example", readOnlyHint: false, destructiveHint: false, idempotentHint: false, openWorldHint: false), strict: false, inputExamples: [123], deferLoading: false, allowedCallers: ["allowedCallers_example"])], isReasoning: false, reasoningLevel: AiReasoningLevel(), prompt: AiActionArgs_prompt(mode: "mode_example", text: "text_example"), toolInstructions: "TODO", contextRooms: [AiContextRoomRef(cloud: "cloud_example", id: "id_example", skills: [AiRoomSkill(id: "id_example", name: "name_example", description: "description_example")])], knowledgeRooms: [AiKnowledgeRoomRef(cloud: "cloud_example", id: "id_example")], knowledgeRoom: nil, folderContexts: [AiFolderContextRef(cloud: "cloud_example", id: "id_example")], folderContext: nil, entityId: "entityId_example"), entityId: "entityId_example", contextEntityId: "contextEntityId_example", profileId: "profileId_example", queuedMessages: [nil], queueId: "queueId_example") // AiSendStreamBody | 

// Stream a chat in OpenAI format
do {
    let response = try await AIApi.aiSendWithStreamOpenAI(aiSendStreamBody: aiSendStreamBody)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: text/event-stream, application/json, text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

