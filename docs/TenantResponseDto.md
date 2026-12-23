# TenantResponseDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**created** | **Date** | Gets the date and time when the tenant was created, in UTC. | 
**domain** | **String** | Gets the tenant domain name. | 
**mappedDomain** | **String** | Gets or initializes the custom domain name that is mapped to this tenant. | [optional] 
**hostedRegion** | **String** | Gets or initializes the region where the tenant is hosted. | [optional] 
**industry** | [**TenantIndustry**](TenantIndustry.md) | Gets the industry type associated with the tenant.  Represents the business or organizational sector that the tenant operates in. | 
**language** | **String** | Gets the language code of the tenant. | 
**name** | **String** | Gets or sets the name of the tenant. | 
**ownerId** | **UUID** | Gets the unique identifier of the tenant owner. | 
**paymentId** | **String** | Gets or sets the unique identifier for the payment associated with the tenant. | [optional] 
**partnerId** | **String** | Gets or initializes the identifier of the partner associated with the tenant. | [optional] 
**portalName** | **String** | Gets the portal alias name used to identify and access the tenant.  This is the subdomain or unique identifier portion of the portal URL. | 
**status** | **String** | Gets the tenant status. | 
**tenantId** | **Int** | Gets the unique identifier of the tenant. | 
**timeZoneId** | **String** | Gets or initializes the IANA time zone identifier for the tenant. | 
**timeZoneName** | **String** | Gets the display name of the tenant's time zone. | 
**quotaUsage** | [**QuotaUsageDto**](QuotaUsageDto.md) | Gets or sets the quota usage information for the tenant.  Contains details about storage, paid users, guests, rooms, AI rooms, and their respective limits.  Filled only when `portal/get` is called with `statistics` set to true; missing otherwise. | [optional] 
**customQuota** | **Int64** | Gets the custom quota value for the tenant in bytes.  Returns -1 if the quota is unlimited (when MaxTotalSize is long.MaxValue).  Returns the custom quota if it's enabled and less than or equal to the tariff's maximum total size.  Otherwise, returns the tariff's maximum total size. | 
**owner** | [**TenantOwnerDto**](TenantOwnerDto.md) | Gets or initializes the tenant owner information.  Filled only when `portal/get` is called with `statistics` set to true; missing otherwise.  Also missing if the account of the owner is not found. | [optional] 
**wizardSettings** | [**TenantWizardSettingsDto**](TenantWizardSettingsDto.md) | Gets or initializes the wizard settings for the tenant.  Contains the completion status of the setup wizard and its date.  Filled only when `portal/get` is called with `statistics` set to true; missing otherwise. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


