# OperationSourceDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**subAccount** | **Int** | The sub-account the part fell on, by its number in the accounting service. To tell bonuses from the money paid  into the wallet, read `isBonus` rather than comparing this number. | [optional] 
**isBonus** | **Bool** | Whether the part fell on the bonuses credited to the portal; `false` means it fell on the money paid into the  wallet. | [optional] 
**amount** | **Double** | The part of the amount on that sub-account, in the `currency` of the movement or of the usage total it belongs  to. Always zero or more. On a movement, its `credit` and `debit` tell whether the money came in or went out. A  usage total is always money spent. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


