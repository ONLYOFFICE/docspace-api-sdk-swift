# AiTemplatesInstall400ResponseAnyOf

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**error** | **String** | The reason phrase of the step that failed, as a plain refusal carries it. | 
**skillSets** | [AiTemplatesInstall400ResponseAnyOfSkillSetsInner] | The Instructions rooms made before the failure, for skill sets. | 
**knowledgeBases** | [AiTemplatesInstall400ResponseAnyOfSkillSetsInner] | The Knowledge rooms made before the failure, for knowledge bases. | 
**agent** | [**AiTemplatesInstall400ResponseAnyOfAgent**](AiTemplatesInstall400ResponseAnyOfAgent.md) |  | [optional] 
**unconfirmed** | [**AiTemplatesInstall400ResponseAnyOfUnconfirmed**](AiTemplatesInstall400ResponseAnyOfUnconfirmed.md) |  | [optional] 
**warning** | **String** | `installIncomplete`: the rooms listed exist and were not undone, and the `unconfirmed` room may exist. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


