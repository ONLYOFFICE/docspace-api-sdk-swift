# OpenDepositDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | [**OpenDepositStatus**](OpenDepositStatus.md) | The state of the wallet top-ups that are not finished yet. When one waits for the payer and another is in the  bank, it is `ActionRequired`. | [optional] 
**deposits** | [OpenDepositItemDto] | The top-ups that are not finished yet, oldest first. It is empty when none is open, which is when `status` is  `None`. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


