# AccountEntryDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **UUID** | The group ID. | 
**displayName** | **String** | The HTML-encoded user's display name formatted according to the default format for the current culture. | [optional] 
**avatar** | **String** | The user avatar. | [optional] 
**avatarOriginal** | **String** | The user original size avatar. | [optional] 
**avatarMax** | **String** | The user maximum size avatar. | [optional] 
**avatarMedium** | **String** | The user medium size avatar. | [optional] 
**avatarSmall** | **String** | The user small size avatar. | [optional] 
**profileUrl** | **String** | The user profile URL. | [optional] 
**hasAvatar** | **Bool** | Specifies if the user has an avatar or not. | [optional] 
**isAnonim** | **Bool** | Specifies if the user is anonymous or not. | [optional] 
**firstName** | **String** | The user first name. | [optional] 
**lastName** | **String** | The user last name. | [optional] 
**userName** | **String** | The user username. | [optional] 
**email** | **String** | The user email. | [optional] 
**contacts** | [Contact] | The list of user contacts. Not returned to a User or a Guest for another account, as they have no access to  the contacts of the portal. | [optional] 
**status** | [**EmployeeStatus**](EmployeeStatus.md) | The user status. | [optional] 
**activationStatus** | [**EmployeeActivationStatus**](EmployeeActivationStatus.md) | The user activation status. | [optional] 
**terminated** | [**ApiDateTime**](ApiDateTime.md) | The date when the user account was terminated. | [optional] 
**department** | **String** | The user department. | [optional] 
**groups** | [GroupSummaryDto] | The list of user groups. Not returned to a User or a Guest for another account. | [optional] 
**location** | **String** | The user location. Not returned to a User or a Guest for another account. | [optional] 
**notes** | **String** | The user notes. Not returned to a User or a Guest for another account. | [optional] 
**isAdmin** | **Bool** | Specifies if the user is an administrator or not. | [optional] 
**isRoomAdmin** | **Bool** | Specifies if the user is a room administrator or not. | [optional] 
**isLDAP** | **Bool** | Specifies if the LDAP settings are enabled for the group or not. | 
**listAdminModules** | **[String]** | The list of the administrator modules. | [optional] 
**isOwner** | **Bool** | Specifies if the user is a portal owner or not. | [optional] 
**isVisitor** | **Bool** | Specifies if the user is a portal visitor or not. | [optional] 
**isCollaborator** | **Bool** | Specifies if the user is a portal collaborator or not. | [optional] 
**cultureName** | **String** | The user culture code. | [optional] 
**mobilePhone** | **String** | The user mobile phone number. Not returned to a User or a Guest for another account. | [optional] 
**mobilePhoneActivationStatus** | [**MobilePhoneActivationStatus**](MobilePhoneActivationStatus.md) | The mobile phone activation status. For another account a User or a Guest always gets the default value,  as the phone itself is not returned to them. | [optional] 
**isSSO** | **Bool** | Specifies if the SSO settings are enabled for the user or not. | [optional] 
**theme** | [**DarkThemeSettingsType**](DarkThemeSettingsType.md) | The user theme settings. | [optional] 
**pluginTheme** | **String** | The plugin theme drawn over `theme`, as the web client writes it: the plugin name and the key of one of its  themes joined by a colon. Only `GET api/2.0/people/@self` fills it. Null in other answers and when the account uses `theme` alone. | [optional] 
**quotaLimit** | **Int64** | The user quota limit. | [optional] 
**usedSpace** | **Double** | The portal used space of the user. | [optional] 
**shared** | **Bool** | Specifies whether the group can be shared or not. | [optional] 
**isCustomQuota** | **Bool** | Specifies if the user has a custom quota or not. | [optional] 
**aiServicesLimit** | [**UserServiceLimitDto**](UserServiceLimitDto.md) | The spending limit on the AI services in force for this user - the personal one, or else the limit for every  user - with what the user spent against it. Null when no such limit applies to the user, when the portal has no  billing service, or when the caller is neither a DocSpace administrator nor the user; the limit of the portal as  a whole is not reflected here. The value, and the spending in particular, can lag by a few minutes. | [optional] 
**loginEventId** | **Int** | The current login event ID. | [optional] 
**authCookieLifetime** | **Double** | The auth cookie lifetime in seconds. | [optional] 
**createdBy** | [**EmployeeDto**](EmployeeDto.md) | The user who created the current user. | [optional] 
**registrationDate** | [**ApiDateTime**](ApiDateTime.md) | The user registration date. | [optional] 
**hasPersonalFolder** | **Bool** | Specifies if the user has a personal folder or not. | [optional] 
**tfaAppEnabled** | **Bool** | Indicates whether the user has enabled two-factor authentication (TFA) using an authentication app. | [optional] 
**name** | **String** | The group name. | 
**parent** | **UUID** | The parent group ID. | [optional] 
**category** | **UUID** | The group category ID. | 
**isSystem** | **Bool** | Indicates whether the group is a system group. | [optional] 
**manager** | [**EmployeeFullDto**](EmployeeFullDto.md) | The group manager full information. | [optional] 
**members** | [EmployeeFullDto] | The list of group members. | [optional] 
**membersCount** | **Int** | The number of group members. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


