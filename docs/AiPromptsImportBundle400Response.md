# AiPromptsImportBundle400Response

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**success** | **Bool** | True when the whole bundle was imported. | 
**imported** | [**AiImportResultImported**](AiImportResultImported.md) |  | [optional] 
**errors** | [AiImportError] | What was rejected, per entry. Present on failure - and then nothing was imported. | [optional] 
**error** | **String** | The error message, ready to be shown to the caller. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


