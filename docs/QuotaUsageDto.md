# QuotaUsageDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**tenantId** | **Int** | The ID of the portal. | [optional] 
**tenantAlias** | **String** | The short name of the portal. | [optional] 
**tenantDomain** | **String** | The domain name of the portal: the custom domain if one is mapped to the portal. | [optional] 
**storageSize** | **Int64** | The storage limit of the portal, in bytes. 9223372036854775807 if the plan sets no limit. | [optional] 
**usedSize** | **Int64** | The storage the portal uses, in bytes. | [optional] 
**maxRoomAdminsCount** | **Int** | The largest allowed number of paid users: the owner, DocSpace admins and room admins.  2147483647 if the plan sets no limit. | [optional] 
**roomAdminCount** | **Int** | The number of paid users: the owner, DocSpace admins and room admins. Disabled accounts are not counted. | [optional] 
**maxUsers** | **Int64** | The largest allowed number of guests. -1 means no limit. | [optional] 
**usersCount** | **Int64** | The number of guests. Disabled accounts are not counted, and neither are accounts of the user type. | [optional] 
**maxRoomsCount** | **Int** | The largest allowed number of rooms. -1 means no limit. | [optional] 
**roomsCount** | **Int** | The number of rooms, form rooms and private rooms included.  Archived rooms, room templates and the rooms counted in `aiAgentsCount` are left out. | [optional] 
**maxAIAgentsCount** | **Int** | The largest allowed value of `aiAgentsCount`. -1 means no limit. | [optional] 
**aiAgentsCount** | **Int** | The number of AI projects, Knowledge rooms and Instructions rooms.  The agents of the AI Agents section are not counted. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


