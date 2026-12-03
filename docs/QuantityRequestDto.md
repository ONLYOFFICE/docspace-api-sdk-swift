# QuantityRequestDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**quantity** | **[String: Int]** | The plan and the number of units it is to cover, as a single pair. The key is the `name` of a plan from  `GET api/2.0/portal/payment/quotas`: a subscription plan such as `admin`, or one of the administrators  plans paid from the wallet, the monthly `adminwallet` and the yearly `adminwalletyear`. The value is the  total number of units the plan is to cover, not a difference; for these plans a unit is an administrator. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


