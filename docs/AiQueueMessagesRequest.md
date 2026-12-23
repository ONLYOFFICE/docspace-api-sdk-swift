# AiQueueMessagesRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**queueId** | **String** | The `queueId` of the running round's request: `send-with-stream`, `approve-tool-call` or `deny-tool-call`. | 
**messages** | [AiQueueMessagesRequestMessagesInner] | The messages queued since the round's request left, oldest first. Each is a user message with text or an attachment, at most 5 file and 5 image parts. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


