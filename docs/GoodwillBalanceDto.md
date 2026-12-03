# GoodwillBalanceDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**accountNumber** | **Int** | The account number. | [optional] 
**subAccountNumber** | **Int** | The sub-account number. | [optional] 
**accountName** | **String** | The account name. | [optional] 
**accountCurrency** | **String** | The account currency. | [optional] 
**subAccounts** | [SubAccountDto] | A list of sub-accounts. | [optional] 
**lastCredit** | [**TransactionInfoDto**](TransactionInfoDto.md) | The most recent credit transaction applied to the account. | [optional] 
**lots** | [GoodwillLotDto] | The bonus credits not spent in full, in the order they are spent. A credit may stay here after its `expiresAt`  until the accounting service writes it off, and is no longer spent then. An empty list means no bonus is left;  null means the accounting service sent no list of credits, and only the sub-account amounts are known. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


