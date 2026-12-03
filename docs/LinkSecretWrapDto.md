# LinkSecretWrapDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**publicKeyId** | **UUID** | The id of the reader's public key the secret was wrapped for. When it is not the reader's current key, the wrap  opens only with the earlier private key. | [optional] 
**wrap** | **String** | The wrapped secret, which the reader's private key opens; the secret completes the address of the link after `#`. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


