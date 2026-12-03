# MetadataOperationDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | The operation ID. | [optional] 
**progress** | **Double** | The operation progress percentage. | [optional] 
**isCompleted** | **Bool** | Specifies if the operation is completed. | [optional] 
**error** | **String** | Why the operation failed: the text of a refusal, such as a missing folder or a lack of rights, or a generic text  for any other failure, a cancelled pass included. Null while it runs and after it succeeds. | [optional] 
**templateIds** | **[Int]** | The IDs of the metadata templates the operation propagates to the subtree. Empty when there is no operation to  report, so the answer describes nothing in progress. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


