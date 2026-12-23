# KnowledgeBaseSourceSummaryDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**eligibleCount** | **Int** | The number of files the knowledge base would take, at any depth of the room. Zero with `complete` true means  that the knowledge base cannot be made from this room. | 
**eligibleSize** | **Int64** | The total size of the files the knowledge base would take, in bytes. | 
**skipped** | [**KnowledgeBaseSkippedFilesDto**](KnowledgeBaseSkippedFilesDto.md) | The files the knowledge base would leave out, counted by the reason. A file with several reasons is counted  once. | 
**protected** | **Bool** | Whether the room protects its content with a watermark, a download restriction or the Virtual Data Room type.  The knowledge base keeps none of them, so `POST api/2.0/files/rooms/{id}/knowledgebase` asks for  `confirmProtected` when this is true. | 
**files** | [KnowledgeBaseSourceFileDto] | The counted files, at any depth of the room, each with the decision for it. It holds at most 1000 of them, those  with the lowest IDs. | 
**complete** | **Bool** | Whether the counts cover every file of the room. False when the call stopped before the last file. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


