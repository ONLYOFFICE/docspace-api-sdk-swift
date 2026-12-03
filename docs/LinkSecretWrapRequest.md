# LinkSecretWrapRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**userId** | **UUID** | The room owner or a room manager the wrap is made for. Obtain the managers with `GET api/2.0/files/rooms/{id}/share`. | [optional] 
**publicKeyId** | **UUID** | The id of that user's public key the secret is wrapped for, as `GET api/2.0/privacyroom/{roomId}/access` lists it. | [optional] 
**wrap** | **String** | The secret of the link wrapped for that public key by the browser. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


