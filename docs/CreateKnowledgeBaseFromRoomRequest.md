# CreateKnowledgeBaseFromRoomRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**title** | **String** | The name of the knowledge base to create. The title of the source room is not reused, so pass it here to keep  it; a blank value is rejected. | 
**confirmProtected** | **Bool** | Confirms that the knowledge base may be made from a room that protects its content, as `protected` of  `GET api/2.0/files/rooms/{id}/knowledgebase/summary` shows. True starts the job for such a room; false or no  value makes the call refuse it. The value is ignored for a room that is not protected. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


