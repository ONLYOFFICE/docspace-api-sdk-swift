# AiSendStreamBody

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**threadId** | **String** | Target thread; a new one is created (with an auto title) when omitted. | [optional] 
**userMessage** | [**AiThreadMessageLike**](AiThreadMessageLike.md) | The user turn to send. | 
**actionArgs** | [**AiActionArgs**](AiActionArgs.md) | Per-request options of the round: extra tools, reasoning, a prompt override and the connected context. | [optional] 
**entityId** | **String** | Optional entity (room) scope for profile resolution. | [optional] 
**contextEntityId** | **String** | The folder or room the user is in. Tools run against it and the model is told it is the user's location; falls back to `entityId` when omitted. | [optional] 
**profileId** | **String** | Session-level profile override for this request only. | [optional] 
**queuedMessages** | [AiThreadMessageLike] | The messages the user queued while a reply ran, as they stood when this request left, oldest first. Each is a user message with a client `id` of 1 to 64 letters, digits, `-` or `_`, and text or an attachment within the limit. The round stores them right after its user message. | [optional] 
**queueId** | **String** | Names the round for `POST api/2.0/ai/ai/queue-messages`, which hands it the messages the user queues while it runs. Opens no queue on `send-with-stream-openai`, whose stream reports no stored user message. One that a running round of the caller still holds is refused with 409. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


