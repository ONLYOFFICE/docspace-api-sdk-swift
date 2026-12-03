# MemberWebPluginDto

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | The plugin's manifest name, which is what the other operations of this group address it by; the operations  on a member's plugin take the member's `createBy.id` with it. A name is unique among the installation-wide  and portal plugins and among the personal plugins of one member: an installation-wide plugin wins the name  over a portal one, and a portal plugin over a member's personal one. | 
**version** | **String** | The plugin's own version from its manifest. It is part of the `hash` of `url`, and  `PUT api/2.0/settings/webplugins/{name}/refresh` compares it to find a plugin replaced in storage. | 
**minDocSpaceVersion** | **String** | The oldest portal version the plugin declares it works with. It is a claim from the manifest and is not  enforced, so a plugin can be loaded on an older portal and simply misbehave; compare it with the `version`  of `GET api/2.0/settings`. | [optional] 
**description** | **String** | The plugin's description from its manifest, in the language the manifest was written in. The translations  of it are in `descriptionLocale`. | 
**license** | **String** | The licence the plugin is published under, as its manifest states it. Nothing checks it. | 
**author** | **String** | Who wrote the plugin, as its manifest states it - not the portal member who uploaded it, who is  `createBy`. | 
**homePage** | **String** | The plugin's own page, for a person to read more about it. It is an http or https address, left out when the  manifest names none or an address of another kind. | 
**pluginName** | **String** | The global the plugin registers itself under in the browser once its script has run, which is how a  client reaches it. It is distinct from `name`, the identifier the portal uses. | 
**scopes** | **String** | Which parts of the interface the plugin hooks into, as one comma-separated string rather than a list. | 
**image** | **String** | The plugin's icon, as a path inside the `assets` folder of the package. Resolve it against `assets/` in the  directory `url` points into. It is left out when the manifest names none or anything but a plain path inside  the package. | 
**createBy** | [**EmployeeDto**](EmployeeDto.md) | The portal member who uploaded the plugin, and for a personal plugin the member who owns it. For a plugin that  ships with the installation it is an empty profile, since no member put it there. | 
**createOn** | **Date** | When the plugin was uploaded. It stays at its zero value for a plugin that ships with the installation. | 
**enabled** | **Bool** | Whether the plugin is switched on. It is the state this portal stored, so an installation-wide plugin can be on  for one portal and off for another; for a personal plugin it is the state stored for its owner, by the owner or  by an administrator. | 
**system** | **Bool** | Whether the plugin is installation-wide and serves every portal of the installation, whether it ships with  the installation or a self-hosted installation uploaded it with `system`. | 
**personal** | **Bool** | Whether the plugin is a member's personal plugin rather than a portal or installation-wide one. Its owner  addresses it with `personal=true`. | 
**url** | **String** | The address of the plugin's script, which a client loads to run it. It ends in a `hash` query built from the  upload time and `version`, so it changes with every upload and every new version, and a browser never runs a  copy cached from an earlier one; a plugin whose manifest carries no upload time takes it from `version` alone,  and one with neither has no `hash`.  The files of a personal plugin are served to its owner only. | 
**cssUrl** | **String** | The absolute address of the plugin's stylesheet, empty for a plugin that ships none. | 
**cspDomains** | **String** | The domains the plugin's manifest declares for the Content Security Policy, comma-separated as the manifest  lists them, and an empty string for a plugin that declares none. | 
**nameLocale** | **[String: String]** | The plugin's name translated, keyed by culture name. A culture that is missing falls back to `name`, and  the whole map is empty for a plugin that ships no translations. | [optional] 
**descriptionLocale** | **[String: String]** | The plugin's description translated, keyed the same way as `nameLocale` and falling back to  `description`. | [optional] 
**runtime** | **String** | How the script at `url` is to be loaded - as an ES module or as a classic script. It is empty for a  plugin whose manifest does not say, which a client treats as a classic script. | [optional] 
**createByType** | [**EmployeeType**](EmployeeType.md) | The type of the member in `createBy`, as of the request, and guest for a member who has been deleted. The  portal owner is a DocSpace admin here; `createByIsOwner` tells the owner apart. | 
**createByIsOwner** | **Bool** | Whether the member in `createBy` is the portal owner: true for the owner's own personal plugins, false for  every other member's, DocSpace admins included. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


