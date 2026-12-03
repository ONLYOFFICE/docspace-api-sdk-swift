# RoomMissingFileKeysDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**userId** | **UUID** | The user the keys are missing for. | 
**fileIds** | **[Int]** | The encrypted files that hold no key for this user, anywhere in the room. Never empty: a user who has every key  is not listed at all. | 
**isLink** | **Bool** | True when `userId` is the id of an external link, not of a user. Its `fileIds` are then the encrypted files the  link opens that hold no wrap for it. The field is absent for a user. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


