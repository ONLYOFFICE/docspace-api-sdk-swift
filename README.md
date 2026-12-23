# DocSpaceApiSDK

The ONLYOFFICE DocSpace SDK for Swift6 is a library that provides tools for integrating and managing DocSpace features within your applications. It simplifies interaction with the DocSpace API by offering ready-to-use methods and models.

For more information, please visit [https://helpdesk.onlyoffice.com/hc/en-us](https://helpdesk.onlyoffice.com/hc/en-us)

## Installation

### Carthage

Run `carthage update`

### CocoaPods

Run `pod install`


## Documentation For Authorization


Authentication schemes defined for the API:
<a id="cookieAuth"></a>
### cookieAuth

- **Type**: API key
- **API key parameter name**: asc_auth_key
- **Location**: Cookie

<a id="bearerAuth"></a>
### bearerAuth

- **Type**: HTTP Bearer Token authentication

<a id="asc_auth_key"></a>
### asc_auth_key

- **Type**: API key
- **API key parameter name**: asc_auth_key
- **Location**: Cookie

<a id="Basic"></a>
### Basic

- **Type**: HTTP basic authentication

<a id="Bearer"></a>
### Bearer

- **Type**: HTTP Bearer Token authentication (JWT)

<a id="ApiKeyBearer"></a>
### ApiKeyBearer

- **Type**: API key
- **API key parameter name**: ApiKeyBearer
- **Location**: HTTP header

<a id="OAuth2"></a>
### OAuth2

- **Type**: OAuth
- **Flow**: accessCode
- **Authorization URL**: {{authBaseUrl}}/oauth2/authorize
- **Token Url**: {{authBaseUrl}}/oauth2/token
- **Scopes**: 
 - **read**: Read access to protected resources
 - **write**: Write access to protected resources

<a id="OpenId"></a>
### OpenId

- **Type**: OpenId Connect
- **OpenId Connect URL**: {{authBaseUrl}}/.well-known/openid-configuration

<a id="x-signature"></a>
### x-signature

- **Type**: API key
- **API key parameter name**: x-signature
- **Location**: Cookie


## Rate Limiting

All API responses may include the following rate limiting headers:

| Header | Description |
|--------|-------------|
| `X-RateLimit-Limit` | Sliding window rate limit: 1500 requests per minute per user/IP. |
| `X-RateLimit-Remaining` | Number of requests remaining in the current sliding window (1500 req/min). Concurrent limits also apply: 50 parallel GET requests, 15 parallel POST/PUT requests. |
| `X-RateLimit-Reset` | Unix timestamp (seconds) when the current sliding window rate limit resets. |
| `Retry-After` | Seconds to wait before retrying. Up to 60s for the sliding window (1500 req/min), up to 86400s for the daily POST/PUT limit (10000/day). |

All URIs are relative to *https://your-docspace.onlyoffice.com*

### API Endoints tables:

<details>
  <summary>AI</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>AIApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#aiapprovetoolcall"><strong>aiApproveToolCall</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/approve-tool-call</td>
        <td>Approve tool call</td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#aidenytoolcall"><strong>aiDenyToolCall</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/deny-tool-call</td>
        <td>Deny tool call</td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#aiqueuemessages"><strong>aiQueueMessages</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/queue-messages</td>
        <td>Queue messages for a running reply</td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#airegeneratestream"><strong>aiRegenerateStream</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/regenerate-stream</td>
        <td>Regenerate stream</td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#aisend"><strong>aiSend</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/send</td>
        <td>Run an AI action</td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#aisendcustom"><strong>aiSendCustom</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/send-custom</td>
        <td>Send custom</td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#aisendwithstream"><strong>aiSendWithStream</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/send-with-stream</td>
        <td>Send with stream</td>
      </tr>
      <tr>
        <td><a href="docs/AIApi.md#aisendwithstreamopenai"><strong>aiSendWithStreamOpenAI</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/ai/send-with-stream-openai</td>
        <td>Stream a chat in OpenAI format</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIAssignmentsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentsassign"><strong>aiAssignmentsAssign</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/assignments/assign</td>
        <td>Bind a profile to an action</td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentsbulkassign"><strong>aiAssignmentsBulkAssign</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/assignments/bulk-assign</td>
        <td>Bulk assign</td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentscascadeprofiledelete"><strong>aiAssignmentsCascadeProfileDelete</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/assignments/cascade-profile-delete</td>
        <td>Cascade profile delete</td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentsgetallassignments"><strong>aiAssignmentsGetAllAssignments</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/assignments/get-all-assignments</td>
        <td>Get all assignments</td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentsgetassignment"><strong>aiAssignmentsGetAssignment</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/assignments/get-assignment</td>
        <td>Get assignment</td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentsresolveforaction"><strong>aiAssignmentsResolveForAction</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/assignments/resolve-for-action</td>
        <td>Resolve for action</td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentstryresolveforaction"><strong>aiAssignmentsTryResolveForAction</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/assignments/try-resolve-for-action</td>
        <td>Try resolve for action</td>
      </tr>
      <tr>
        <td><a href="docs/AIAssignmentsApi.md#aiassignmentsunassign"><strong>aiAssignmentsUnassign</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/assignments/unassign</td>
        <td>Clear an action's profile</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIAttachmentsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentsdelete"><strong>aiAttachmentsDelete</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/attachments/delete</td>
        <td>Delete one attachment</td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentsdeletemany"><strong>aiAttachmentsDeleteMany</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/attachments/delete-many</td>
        <td>Delete many</td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentsget"><strong>aiAttachmentsGet</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/attachments/get</td>
        <td>Get one attachment</td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentsgetmany"><strong>aiAttachmentsGetMany</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/attachments/get-many</td>
        <td>Get many</td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentsgetsuggestedquestions"><strong>aiAttachmentsGetSuggestedQuestions</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/attachments/suggested-questions</td>
        <td>Get suggested questions</td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentslinktomessage"><strong>aiAttachmentsLinkToMessage</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/attachments/link-to-message</td>
        <td>Link to message</td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentssavefile"><strong>aiAttachmentsSaveFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/attachments/save-file</td>
        <td>Save file</td>
      </tr>
      <tr>
        <td><a href="docs/AIAttachmentsApi.md#aiattachmentssavefilesmany"><strong>aiAttachmentsSaveFilesMany</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/attachments/save-files-many</td>
        <td>Save files many</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIBYOKApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIBYOKApi.md#aibyokkeysdelete"><strong>aiByokKeysDelete</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/byok/{id}</td>
        <td>Delete a BYOK key</td>
      </tr>
      <tr>
        <td><a href="docs/AIBYOKApi.md#aibyokkeyslist"><strong>aiByokKeysList</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/byok</td>
        <td>List BYOK keys</td>
      </tr>
      <tr>
        <td><a href="docs/AIBYOKApi.md#aibyokkeysset"><strong>aiByokKeysSet</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/byok/{id}</td>
        <td>Set a BYOK key</td>
      </tr>
      <tr>
        <td><a href="docs/AIBYOKApi.md#aibyokproviders"><strong>aiByokProviders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/byok/providers</td>
        <td>List BYOK providers</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIContextApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIContextApi.md#aicontextgetcontextfolders"><strong>aiContextGetContextFolders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/context/get-context-folders</td>
        <td>Get context folders</td>
      </tr>
      <tr>
        <td><a href="docs/AIContextApi.md#aicontextgetknowledgefolders"><strong>aiContextGetKnowledgeFolders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/context/get-knowledge-folders</td>
        <td>Get knowledge folders</td>
      </tr>
      <tr>
        <td><a href="docs/AIContextApi.md#aicontextgetroomskill"><strong>aiContextGetRoomSkill</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/context/get-room-skill</td>
        <td>Get room skill</td>
      </tr>
      <tr>
        <td><a href="docs/AIContextApi.md#aicontextgetroomskills"><strong>aiContextGetRoomSkills</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/context/get-room-skills</td>
        <td>Get room skills</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIEditorToolsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIEditorToolsApi.md#aieditortoolscall"><strong>aiEditorToolsCall</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/editor-tools/call</td>
        <td>Call an editor tool</td>
      </tr>
      <tr>
        <td><a href="docs/AIEditorToolsApi.md#aieditortoolslist"><strong>aiEditorToolsList</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/editor-tools/list</td>
        <td>List editor tools</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIExportApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIExportApi.md#aiexporttexttodocx"><strong>aiExportTextToDocx</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/text-to-docx</td>
        <td>Start markdown export</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIMetadataApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIMetadataApi.md#aimetafill"><strong>aiMetaFill</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/meta/fill</td>
        <td>Fill metadata values</td>
      </tr>
      <tr>
        <td><a href="docs/AIMetadataApi.md#aimetagenerate"><strong>aiMetaGenerate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/meta/generate</td>
        <td>Generate metadata fields</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIOpenAIPassthroughApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIOpenAIPassthroughApi.md#aiopenaichatcompletions"><strong>aiOpenaiChatCompletions</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/openai/{profileId}/v1/chat/completions</td>
        <td>OpenAI chat completions passthrough</td>
      </tr>
      <tr>
        <td><a href="docs/AIOpenAIPassthroughApi.md#aiopenaiimagesgenerations"><strong>aiOpenaiImagesGenerations</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/openai/{profileId}/v1/images/generations</td>
        <td>OpenAI image generation passthrough</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIPreferencesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencescleardeepmode"><strong>aiPreferencesClearDeepMode</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/preferences/clear-deep-mode</td>
        <td>Clear deep mode</td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencesgetdeepmode"><strong>aiPreferencesGetDeepMode</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/preferences/get-deep-mode</td>
        <td>Get deep mode</td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencesgetreasoninglevel"><strong>aiPreferencesGetReasoningLevel</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/preferences/get-reasoning-level</td>
        <td>Get reasoning level</td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencesgettoolpermissionmode"><strong>aiPreferencesGetToolPermissionMode</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/preferences/get-tool-permission-mode</td>
        <td>Get tool permission mode</td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencesisdeepmodeset"><strong>aiPreferencesIsDeepModeSet</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/preferences/is-deep-mode-set</td>
        <td>Is deep mode set</td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencessetdeepmode"><strong>aiPreferencesSetDeepMode</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/preferences/set-deep-mode</td>
        <td>Set deep mode</td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencessetreasoninglevel"><strong>aiPreferencesSetReasoningLevel</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/preferences/set-reasoning-level</td>
        <td>Set reasoning level</td>
      </tr>
      <tr>
        <td><a href="docs/AIPreferencesApi.md#aipreferencessettoolpermissionmode"><strong>aiPreferencesSetToolPermissionMode</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/preferences/set-tool-permission-mode</td>
        <td>Set tool permission mode</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIProfilesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofilescreate"><strong>aiProfilesCreate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/profiles/create</td>
        <td>Create a provider profile</td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofilesdelete"><strong>aiProfilesDelete</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/profiles/delete</td>
        <td>Delete a provider profile</td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofilesgetbyid"><strong>aiProfilesGetById</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/profiles/get-by-id</td>
        <td>Get a provider profile</td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofileslist"><strong>aiProfilesList</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/profiles/list</td>
        <td>List provider profiles</td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofileslistmodels"><strong>aiProfilesListModels</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/profiles/list-models</td>
        <td>List models</td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofileslistprovidermodels"><strong>aiProfilesListProviderModels</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/profiles/list-provider-models</td>
        <td>List provider models</td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofilestestconnection"><strong>aiProfilesTestConnection</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/profiles/test-connection</td>
        <td>Test a profile's provider</td>
      </tr>
      <tr>
        <td><a href="docs/AIProfilesApi.md#aiprofilesupdate"><strong>aiProfilesUpdate</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/profiles/update</td>
        <td>Update a provider profile</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIPromptsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptscreate"><strong>aiPromptsCreate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/prompts/create</td>
        <td>Save a prompt</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptscreatefolder"><strong>aiPromptsCreateFolder</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/prompts/create-folder</td>
        <td>Create folder</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsdelete"><strong>aiPromptsDelete</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/prompts/delete</td>
        <td>Delete a saved prompt</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsdeletefolder"><strong>aiPromptsDeleteFolder</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/prompts/delete-folder</td>
        <td>Delete folder</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsexport"><strong>aiPromptsExport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/prompts/export</td>
        <td>Export the prompt library</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsgetbyid"><strong>aiPromptsGetById</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/prompts/get-by-id</td>
        <td>Get a saved prompt</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsgetfolderbyid"><strong>aiPromptsGetFolderById</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/prompts/get-folder-by-id</td>
        <td>Get a prompt folder</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsimportbundle"><strong>aiPromptsImportBundle</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/prompts/import-bundle</td>
        <td>Import bundle</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptslist"><strong>aiPromptsList</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/prompts/list</td>
        <td>List saved prompts</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptslistfolders"><strong>aiPromptsListFolders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/prompts/list-folders</td>
        <td>List folders</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsmove"><strong>aiPromptsMove</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/prompts/move</td>
        <td>Move a prompt to a folder</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsrenamefolder"><strong>aiPromptsRenameFolder</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/prompts/rename-folder</td>
        <td>Rename folder</td>
      </tr>
      <tr>
        <td><a href="docs/AIPromptsApi.md#aipromptsupdate"><strong>aiPromptsUpdate</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/prompts/update</td>
        <td>Update a saved prompt</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AISettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingsget"><strong>aiSettingsGet</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/config</td>
        <td>Get AI settings</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingsgetdocumentagent"><strong>aiSettingsGetDocumentAgent</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/document-agent/settings</td>
        <td>Get the document agent settings</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingsgetpluginagent"><strong>aiSettingsGetPluginAgent</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/plugin-agent</td>
        <td>Get the availability of the plugin agent</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingsgettoolmode"><strong>aiSettingsGetToolMode</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/config/tool-mode</td>
        <td>Get the tool permission mode</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingsgetuser"><strong>aiSettingsGetUser</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/config/user</td>
        <td>Get user AI settings</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingsgetvectorization"><strong>aiSettingsGetVectorization</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/config/vectorization</td>
        <td>Get vectorization settings</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingssetdocumentagent"><strong>aiSettingsSetDocumentAgent</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/document-agent/settings</td>
        <td>Set the document agent settings</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingssettoolmode"><strong>aiSettingsSetToolMode</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/config/tool-mode</td>
        <td>Set the tool permission mode</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingssetuser"><strong>aiSettingsSetUser</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/config/user</td>
        <td>Update user AI settings</td>
      </tr>
      <tr>
        <td><a href="docs/AISettingsApi.md#aisettingssetvectorization"><strong>aiSettingsSetVectorization</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/config/vectorization</td>
        <td>Update vectorization settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AISkillsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AISkillsApi.md#aiskillscreate"><strong>aiSkillsCreate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/skills/create</td>
        <td>Create a skill from the template</td>
      </tr>
      <tr>
        <td><a href="docs/AISkillsApi.md#aiskillsgenerate"><strong>aiSkillsGenerate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/skills/generate</td>
        <td>Generate a skill</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AITemplatesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AITemplatesApi.md#aitemplatesinstall"><strong>aiTemplatesInstall</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/templates/install</td>
        <td>Install a template</td>
      </tr>
      <tr>
        <td><a href="docs/AITemplatesApi.md#aitemplateslist"><strong>aiTemplatesList</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/templates</td>
        <td>Get the templates</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIThreadsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsappendusermessage"><strong>aiThreadsAppendUserMessage</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/threads/append-user-message</td>
        <td>Append user message</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsclearmessages"><strong>aiThreadsClearMessages</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/threads/clear-messages</td>
        <td>Clear messages</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadscreate"><strong>aiThreadsCreate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/threads/create</td>
        <td>Create a chat thread</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsdelete"><strong>aiThreadsDelete</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/threads/delete</td>
        <td>Delete a chat thread</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsdeletemessage"><strong>aiThreadsDeleteMessage</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/threads/delete-message</td>
        <td>Delete message</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsgetbyid"><strong>aiThreadsGetById</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/threads/get-by-id</td>
        <td>Get a chat thread</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsgetmessagebyid"><strong>aiThreadsGetMessageById</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/threads/get-message-by-id</td>
        <td>Get one chat message</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadslist"><strong>aiThreadsList</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/threads/list</td>
        <td>List chat threads</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsopenorcreate"><strong>aiThreadsOpenOrCreate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/threads/open-or-create</td>
        <td>Open or create</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsreadmessages"><strong>aiThreadsReadMessages</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/threads/read-messages</td>
        <td>Read messages</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsregeneratetitle"><strong>aiThreadsRegenerateTitle</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/threads/regenerate-title</td>
        <td>Regenerate title</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsrename"><strong>aiThreadsRename</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/threads/rename</td>
        <td>Rename a chat thread</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadstouch"><strong>aiThreadsTouch</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/threads/touch</td>
        <td>Bump a thread's activity</td>
      </tr>
      <tr>
        <td><a href="docs/AIThreadsApi.md#aithreadsupdatemessage"><strong>aiThreadsUpdateMessage</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/threads/update-message</td>
        <td>Update message</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIToolsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsaddcustomserver"><strong>aiToolsAddCustomServer</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/tools/add-custom-server</td>
        <td>Add custom server</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsgetallowalways"><strong>aiToolsGetAllowAlways</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/tools/get-allow-always</td>
        <td>Get allow always</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsgetcustomserver"><strong>aiToolsGetCustomServer</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/tools/get-custom-server</td>
        <td>Get custom server</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsgetdisabled"><strong>aiToolsGetDisabled</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/tools/get-disabled</td>
        <td>Get disabled</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsisallowalways"><strong>aiToolsIsAllowAlways</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/tools/is-allow-always</td>
        <td>Is allow always</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsistooldisabled"><strong>aiToolsIsToolDisabled</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/tools/is-tool-disabled</td>
        <td>Is tool disabled</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolslistcustomservers"><strong>aiToolsListCustomServers</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/tools/list-custom-servers</td>
        <td>List custom servers</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolslistsystemtools"><strong>aiToolsListSystemTools</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/tools/list-system-tools</td>
        <td>List system tools</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsremovecustomserver"><strong>aiToolsRemoveCustomServer</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/tools/remove-custom-server</td>
        <td>Remove custom server</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsreplaceallcustomservers"><strong>aiToolsReplaceAllCustomServers</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/tools/replace-all-custom-servers</td>
        <td>Replace all custom servers</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolssetallowalways"><strong>aiToolsSetAllowAlways</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/tools/set-allow-always</td>
        <td>Set allow always</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolssetdisabled"><strong>aiToolsSetDisabled</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/tools/set-disabled</td>
        <td>Set disabled</td>
      </tr>
      <tr>
        <td><a href="docs/AIToolsApi.md#aitoolsupdatecustomserver"><strong>aiToolsUpdateCustomServer</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/tools/update-custom-server</td>
        <td>Update custom server</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIVectorizationApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIVectorizationApi.md#aivectorizationstarttask"><strong>aiVectorizationStartTask</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/vectorization/tasks</td>
        <td>Start a vectorization task</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>AIWebSearchApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchclear"><strong>aiWebSearchClear</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/ai/web-search/clear</td>
        <td>Clear the web-search configuration</td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchconfigure"><strong>aiWebSearchConfigure</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/web-search/configure</td>
        <td>Configure and verify web search</td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchgetactiveconfig"><strong>aiWebSearchGetActiveConfig</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/web-search/get-active-config</td>
        <td>Get active config</td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchisconfigured"><strong>aiWebSearchIsConfigured</strong></a></td>
        <td><strong>GET</strong> /api/2.0/ai/web-search/is-configured</td>
        <td>Is configured</td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchpassthroughcontents"><strong>aiWebSearchPassthroughContents</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/websearch/v1/contents</td>
        <td>Web page contents passthrough</td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchpassthroughsearch"><strong>aiWebSearchPassthroughSearch</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/websearch/v1/search</td>
        <td>Web search passthrough</td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchsetactiveconfig"><strong>aiWebSearchSetActiveConfig</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/ai/web-search/set-active-config</td>
        <td>Set active config</td>
      </tr>
      <tr>
        <td><a href="docs/AIWebSearchApi.md#aiwebsearchtestconnection"><strong>aiWebSearchTestConnection</strong></a></td>
        <td><strong>POST</strong> /api/2.0/ai/web-search/test-connection</td>
        <td>Test a web-search provider</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>APISystem</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>APISystemPortalApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#changestatus"><strong>changeStatus</strong></a></td>
        <td><strong>PUT</strong> /apisystem/portal/status</td>
        <td>Change a portal status</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#checkexistingnameportal"><strong>checkExistingNamePortal</strong></a></td>
        <td><strong>POST</strong> /apisystem/portal/validateportalname</td>
        <td>Validate the portal name</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#createdocumentserverlicensequotareport"><strong>createDocumentServerLicenseQuotaReport</strong></a></td>
        <td><strong>POST</strong> /apisystem/portal/licensequota/report</td>
        <td>Generate the Document Server license quota report</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#getdocumentserverlicensequota"><strong>getDocumentServerLicenseQuota</strong></a></td>
        <td><strong>GET</strong> /apisystem/portal/licensequota</td>
        <td>Get an Document Server license quota</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#getportals"><strong>getPortals</strong></a></td>
        <td><strong>GET</strong> /apisystem/portal/get</td>
        <td>Get portals</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#provision"><strong>provision</strong></a></td>
        <td><strong>POST</strong> /apisystem/portal/provision</td>
        <td>Provision a portal with an OAuth provider</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#register"><strong>register</strong></a></td>
        <td><strong>POST</strong> /apisystem/portal/register</td>
        <td>Register a portal</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#registerbyemail"><strong>registerByEmail</strong></a></td>
        <td><strong>POST</strong> /apisystem/portal/registerbyemail</td>
        <td>Register a portal by email</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#registerbyoauth"><strong>registerByOAuth</strong></a></td>
        <td><strong>POST</strong> /apisystem/portal/registerbyoauth</td>
        <td>Register a portal by OAuth</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#remove"><strong>remove</strong></a></td>
        <td><strong>DELETE</strong> /apisystem/portal/remove</td>
        <td>Remove a portal</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemPortalApi.md#signintoportal"><strong>signInToPortal</strong></a></td>
        <td><strong>POST</strong> /apisystem/portal/signin</td>
        <td>Sign in to the portal</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>APISystemSettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/APISystemSettingsApi.md#checkapisystemdomain"><strong>checkApiSystemDomain</strong></a></td>
        <td><strong>POST</strong> /apisystem/settings/checkdomain</td>
        <td>Check the domain name</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemSettingsApi.md#getapisystemsettings"><strong>getApiSystemSettings</strong></a></td>
        <td><strong>GET</strong> /apisystem/settings/get</td>
        <td>Get settings</td>
      </tr>
      <tr>
        <td><a href="docs/APISystemSettingsApi.md#saveapisystemsettings"><strong>saveApiSystemSettings</strong></a></td>
        <td><strong>POST</strong> /apisystem/settings/save</td>
        <td>Save settings</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>ApiKeys</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>ApiKeysApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/ApiKeysApi.md#createapikey"><strong>createApiKey</strong></a></td>
        <td><strong>POST</strong> /api/2.0/keys</td>
        <td>Create a user API key</td>
      </tr>
      <tr>
        <td><a href="docs/ApiKeysApi.md#deleteapikey"><strong>deleteApiKey</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/keys/{keyId}</td>
        <td>Delete an API key</td>
      </tr>
      <tr>
        <td><a href="docs/ApiKeysApi.md#getallpermissions"><strong>getAllPermissions</strong></a></td>
        <td><strong>GET</strong> /api/2.0/keys/permissions</td>
        <td>Get API key permissions</td>
      </tr>
      <tr>
        <td><a href="docs/ApiKeysApi.md#getapikey"><strong>getApiKey</strong></a></td>
        <td><strong>GET</strong> /api/2.0/keys/@self</td>
        <td>Get the current API key</td>
      </tr>
      <tr>
        <td><a href="docs/ApiKeysApi.md#getapikeys"><strong>getApiKeys</strong></a></td>
        <td><strong>GET</strong> /api/2.0/keys</td>
        <td>Get the API keys</td>
      </tr>
      <tr>
        <td><a href="docs/ApiKeysApi.md#updateapikey"><strong>updateApiKey</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/keys/{keyId}</td>
        <td>Update an API key</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Apps</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>AppsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AppsApi.md#callget"><strong>callGet</strong></a></td>
        <td><strong>GET</strong> /api/2.0/apps/{id}</td>
        <td>Get an app</td>
      </tr>
      <tr>
        <td><a href="docs/AppsApi.md#getall"><strong>getAll</strong></a></td>
        <td><strong>GET</strong> /api/2.0/apps</td>
        <td>Get all apps</td>
      </tr>
      <tr>
        <td><a href="docs/AppsApi.md#getsettings"><strong>getSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/apps/{id}/settings</td>
        <td>Get app settings</td>
      </tr>
      <tr>
        <td><a href="docs/AppsApi.md#setenabled"><strong>setEnabled</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/apps/{id}/enabled</td>
        <td>Enable or disable an app</td>
      </tr>
      <tr>
        <td><a href="docs/AppsApi.md#setsettings"><strong>setSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/apps/{id}/settings</td>
        <td>Save app settings</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Authentication</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>AuthenticationApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/AuthenticationApi.md#authenticateme"><strong>authenticateMe</strong></a></td>
        <td><strong>POST</strong> /api/2.0/authentication</td>
        <td>Authenticate a user</td>
      </tr>
      <tr>
        <td><a href="docs/AuthenticationApi.md#authenticatemefrombodywithcode"><strong>authenticateMeFromBodyWithCode</strong></a></td>
        <td><strong>POST</strong> /api/2.0/authentication/{code}</td>
        <td>Authenticate a user by code</td>
      </tr>
      <tr>
        <td><a href="docs/AuthenticationApi.md#checkconfirm"><strong>checkConfirm</strong></a></td>
        <td><strong>POST</strong> /api/2.0/authentication/confirm</td>
        <td>Check a confirmation link</td>
      </tr>
      <tr>
        <td><a href="docs/AuthenticationApi.md#getisauthentificated"><strong>getIsAuthentificated</strong></a></td>
        <td><strong>GET</strong> /api/2.0/authentication</td>
        <td>Check authentication</td>
      </tr>
      <tr>
        <td><a href="docs/AuthenticationApi.md#logout"><strong>logout</strong></a></td>
        <td><strong>POST</strong> /api/2.0/authentication/logout</td>
        <td>Log out</td>
      </tr>
      <tr>
        <td><a href="docs/AuthenticationApi.md#savemobilephone"><strong>saveMobilePhone</strong></a></td>
        <td><strong>POST</strong> /api/2.0/authentication/setphone</td>
        <td>Set a mobile phone</td>
      </tr>
      <tr>
        <td><a href="docs/AuthenticationApi.md#sendsmscode"><strong>sendSmsCode</strong></a></td>
        <td><strong>POST</strong> /api/2.0/authentication/sendsms</td>
        <td>Send SMS code</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Backup</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>BackupApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#cancelbackup"><strong>cancelBackup</strong></a></td>
        <td><strong>POST</strong> /api/2.0/backup/cancelbackup</td>
        <td>Cancel the running backup</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#createbackupschedule"><strong>createBackupSchedule</strong></a></td>
        <td><strong>POST</strong> /api/2.0/backup/createbackupschedule</td>
        <td>Create the backup schedule</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#deletebackup"><strong>deleteBackup</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/backup/deletebackup/{id}</td>
        <td>Delete the backup</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#deletebackuphistory"><strong>deleteBackupHistory</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/backup/deletebackuphistory</td>
        <td>Delete the backup history</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#deletebackupschedule"><strong>deleteBackupSchedule</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/backup/deletebackupschedule</td>
        <td>Delete the backup schedule</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#getbackuphistory"><strong>getBackupHistory</strong></a></td>
        <td><strong>GET</strong> /api/2.0/backup/getbackuphistory</td>
        <td>Get the backup history</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#getbackupprogress"><strong>getBackupProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/backup/getbackupprogress</td>
        <td>Get the backup progress</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#getbackupschedule"><strong>getBackupSchedule</strong></a></td>
        <td><strong>GET</strong> /api/2.0/backup/getbackupschedule</td>
        <td>Get the backup schedule</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#getbackupscount"><strong>getBackupsCount</strong></a></td>
        <td><strong>GET</strong> /api/2.0/backup/getbackupscount</td>
        <td>Get the number of backups</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#getbackupscounts"><strong>getBackupsCounts</strong></a></td>
        <td><strong>GET</strong> /api/2.0/backup/getbackupscountbypaid</td>
        <td>Get free and paid backup counts</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#getbackupsservicestate"><strong>getBackupsServiceState</strong></a></td>
        <td><strong>GET</strong> /api/2.0/backup/getservicestate</td>
        <td>Check whether backups are enabled</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#getrestoreprogress"><strong>getRestoreProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/backup/getrestoreprogress</td>
        <td>Get the restoring progress</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#startbackup"><strong>startBackup</strong></a></td>
        <td><strong>POST</strong> /api/2.0/backup/startbackup</td>
        <td>Start the backup</td>
      </tr>
      <tr>
        <td><a href="docs/BackupApi.md#startbackuprestore"><strong>startBackupRestore</strong></a></td>
        <td><strong>POST</strong> /api/2.0/backup/startrestore</td>
        <td>Start the restoring process</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Capabilities</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>CapabilitiesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/CapabilitiesApi.md#getportalcapabilities"><strong>getPortalCapabilities</strong></a></td>
        <td><strong>GET</strong> /api/2.0/capabilities</td>
        <td>Get portal capabilities</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Docs</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>DocsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/DocsApi.md#convertfile"><strong>convertFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/docs/converter</td>
        <td>Convert a file</td>
      </tr>
      <tr>
        <td><a href="docs/DocsApi.md#fillform"><strong>fillForm</strong></a></td>
        <td><strong>POST</strong> /api/2.0/docs/fillform</td>
        <td>Fill a form</td>
      </tr>
      <tr>
        <td><a href="docs/DocsApi.md#getformfields"><strong>getFormFields</strong></a></td>
        <td><strong>GET</strong> /api/2.0/docs/formfields/{fileId}</td>
        <td>Get form fields</td>
      </tr>
      <tr>
        <td><a href="docs/DocsApi.md#runbuilderscript"><strong>runBuilderScript</strong></a></td>
        <td><strong>POST</strong> /api/2.0/docs/builder</td>
        <td>Run a document builder script</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Files</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#addfiletorecent"><strong>addFileToRecent</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/recent</td>
        <td>Add a file to Recent</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#addtemplates"><strong>addTemplates</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/templates</td>
        <td>Add template files</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#changeversionhistory"><strong>changeVersionHistory</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/history</td>
        <td>Change version history</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#checkfillformdraft"><strong>checkFillFormDraft</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/masterform/{fileId}/checkfillformdraft</td>
        <td>Open a form draft for filling</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#copyfileas"><strong>copyFileAs</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/copyas</td>
        <td>Copy a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createeditsession"><strong>createEditSession</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/edit_session</td>
        <td>Create the editing session</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createfile"><strong>createFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/file</td>
        <td>Create a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createfileinmydocuments"><strong>createFileInMyDocuments</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/@my/file</td>
        <td>Create a file in My documents</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createfileprimaryexternallink"><strong>createFilePrimaryExternalLink</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{id}/link</td>
        <td>Create the file primary external link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createhtmlfile"><strong>createHtmlFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/html</td>
        <td>Create an HTML file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createhtmlfileinmydocuments"><strong>createHtmlFileInMyDocuments</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/@my/html</td>
        <td>Create an HTML file in My documents</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createtextfile"><strong>createTextFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/text</td>
        <td>Create a text file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createtextfileinmydocuments"><strong>createTextFileInMyDocuments</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/@my/text</td>
        <td>Create a text file in My documents</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#createthumbnails"><strong>createThumbnails</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/thumbnails</td>
        <td>Queue file thumbnails</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#deletefile"><strong>deleteFile</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/file/{fileId}</td>
        <td>Delete a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#deleterecent"><strong>deleteRecent</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/recent</td>
        <td>Delete recent files</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#deletetemplates"><strong>deleteTemplates</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/templates</td>
        <td>Delete template files</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#generatexlsx"><strong>generateXlsx</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/xlsx</td>
        <td>Generate a form answers report</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getallformroles"><strong>getAllFormRoles</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/formroles</td>
        <td>Get form roles</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#geteditdiffurl"><strong>getEditDiffUrl</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/edit/diff</td>
        <td>Get changes URL</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getedithistory"><strong>getEditHistory</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/edit/history</td>
        <td>Get version history</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getencryptioninfo"><strong>getEncryptionInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/{fileId}/access</td>
        <td>Get file encryption information</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getfilehistory"><strong>getFileHistory</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/log</td>
        <td>Get file history</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getfileinfo"><strong>getFileInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}</td>
        <td>Get file information</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getfilelinks"><strong>getFileLinks</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{id}/links</td>
        <td>Get file external links</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getfileprimaryexternallink"><strong>getFilePrimaryExternalLink</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{id}/link</td>
        <td>Get the file primary external link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getfileversioninfo"><strong>getFileVersionInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/history</td>
        <td>Get file versions</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getfillresult"><strong>getFillResult</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/fillresult</td>
        <td>Get form-filling result</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getformsubmissions"><strong>getFormSubmissions</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/submissions</td>
        <td>Get form submission results</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getpresignedfileuri"><strong>getPresignedFileUri</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/presigned</td>
        <td>Get a signed download address</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getpresigneduri"><strong>getPresignedUri</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/presigneduri</td>
        <td>Get file download link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getprotectedfileusers"><strong>getProtectedFileUsers</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/protectusers</td>
        <td>Get users for document protection</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getreferencedata"><strong>getReferenceData</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/referencedata</td>
        <td>Resolve a spreadsheet reference</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#gettemplategalleryavailable"><strong>getTemplateGalleryAvailable</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/templategallery/available</td>
        <td>Check the template gallery</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#getxlsx"><strong>getXlsx</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/xlsx</td>
        <td>Get form report generation status</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#isformpdf"><strong>isFormPDF</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/isformpdf</td>
        <td>Check the PDF file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#lockfile"><strong>lockFile</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/lock</td>
        <td>Lock a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#manageformfilling"><strong>manageFormFilling</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/manageformfilling</td>
        <td>Perform form filling action</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#openeditfile"><strong>openEditFile</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/openedit</td>
        <td>Get the editor configuration</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#restorefileversion"><strong>restoreFileVersion</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/restoreversion</td>
        <td>Restore a file version</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#saveeditingfilefromform"><strong>saveEditingFileFromForm</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/saveediting</td>
        <td>Save edited file content</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#savefileaspdf"><strong>saveFileAsPdf</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{id}/saveaspdf</td>
        <td>Save a file as PDF</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#saveformrolemapping"><strong>saveFormRoleMapping</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/formrolemapping</td>
        <td>Save form role mapping</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#setcustomfiltertag"><strong>setCustomFilterTag</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/customfilter</td>
        <td>Set the Custom Filter editing mode</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#setencryptioninfo"><strong>setEncryptionInfo</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/{fileId}/access</td>
        <td>Set file encryption information</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#setfileexternallink"><strong>setFileExternalLink</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{id}/links</td>
        <td>Set a file external link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#setfileorder"><strong>setFileOrder</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/{fileId}/order</td>
        <td>Set file order</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#setfilesorder"><strong>setFilesOrder</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/order</td>
        <td>Set order of files</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#setformfieldchanges"><strong>setFormFieldChanges</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/fieldchanges</td>
        <td>Report renamed form fields</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#starteditfile"><strong>startEditFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/startedit</td>
        <td>Open an editing session</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#startfillingfile"><strong>startFillingFile</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/startfilling</td>
        <td>Start filling a form</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#togglefilefavorite"><strong>toggleFileFavorite</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/favorites/{fileId}</td>
        <td>Set the file favorite status</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#trackeditfile"><strong>trackEditFile</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/trackeditfile</td>
        <td>Track an editing session</td>
      </tr>
      <tr>
        <td><a href="docs/FilesApi.md#updatefile"><strong>updateFile</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}</td>
        <td>Update a file</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesFoldersApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#checkupload"><strong>checkUpload</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/upload/check</td>
        <td>Check for upload conflicts</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#createfolder"><strong>createFolder</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/folder/{folderId}</td>
        <td>Create a folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#createfolderprimaryexternallink"><strong>createFolderPrimaryExternalLink</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/folder/{id}/link</td>
        <td>Create the folder primary external link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#createreportfolderhistory"><strong>createReportFolderHistory</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/folder/{folderId}/log/report</td>
        <td>Start the folder history report generation</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#deletefolder"><strong>deleteFolder</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/folder/{folderId}</td>
        <td>Delete a folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#generatexlsxbyfolder"><strong>generateXlsxByFolder</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/folder/{folderId}/xlsx</td>
        <td>Generate XLSX report by folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfavoritesfolder"><strong>getFavoritesFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/@favorites</td>
        <td>Get the Favorites section</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfilesusedspace"><strong>getFilesUsedSpace</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/filesusedspace</td>
        <td>Get used space of files</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolder"><strong>getFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/{folderId}/formfilter</td>
        <td>Get folder form filter</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolderbyfolderid"><strong>getFolderByFolderId</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/{folderId}</td>
        <td>Get a folder by ID</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolderhistory"><strong>getFolderHistory</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{folderId}/log</td>
        <td>Get folder history</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolderinfo"><strong>getFolderInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{folderId}</td>
        <td>Get folder information</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolderlinks"><strong>getFolderLinks</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{id}/links</td>
        <td>Get folder external links</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolderpath"><strong>getFolderPath</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{folderId}/path</td>
        <td>Get the folder path</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolderprimaryexternallink"><strong>getFolderPrimaryExternalLink</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{id}/link</td>
        <td>Get the folder primary external link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getfolders"><strong>getFolders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/{folderId}/subfolders</td>
        <td>Get subfolders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getformsfolder"><strong>getFormsFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/@forms</td>
        <td>Get the Forms section</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getmyfolder"><strong>getMyFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/@my</td>
        <td>Get the My documents section</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getnewfolderitems"><strong>getNewFolderItems</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/{folderId}/news</td>
        <td>Get new folder items</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getprivateroomsfolder"><strong>getPrivateRoomsFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/@encrypted</td>
        <td>Get the private rooms section</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getrecentfolder"><strong>getRecentFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/recent</td>
        <td>Get the Recent section</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getreportfolderhistory"><strong>getReportFolderHistory</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{folderId}/log/report</td>
        <td>Get the folder history report generation status</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#getrootfolders"><strong>getRootFolders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/@root</td>
        <td>Get filtered sections</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#gettrashfolder"><strong>getTrashFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/@trash</td>
        <td>Get the Trash section</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#insertfile"><strong>insertFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/insert</td>
        <td>Insert a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#insertfiletomyfrombody"><strong>insertFileToMyFromBody</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/@my/insert</td>
        <td>Insert a file into My documents</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#renamefolder"><strong>renameFolder</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/folder/{folderId}</td>
        <td>Rename a folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#searchfolder"><strong>searchFolder</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/search</td>
        <td>Search a folder by metadata</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#setfolderorder"><strong>setFolderOrder</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/folder/{folderId}/order</td>
        <td>Set folder order</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#setfolderprimaryexternallink"><strong>setFolderPrimaryExternalLink</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/folder/{id}/links</td>
        <td>Set the folder external link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#terminatereportfolderhistory"><strong>terminateReportFolderHistory</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/folder/{folderId}/log/report</td>
        <td>Terminate the folder history report generation</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#uploadfile"><strong>uploadFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/upload</td>
        <td>Upload a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesFoldersApi.md#uploadfiletomy"><strong>uploadFileToMy</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/@my/upload</td>
        <td>Upload a file to My documents</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesMetadataApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#assignfiletemplates"><strong>assignFileTemplates</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/file/{fileId}/templates</td>
        <td>Assign templates to a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#assignfoldertemplates"><strong>assignFolderTemplates</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/folder/{folderId}/templates</td>
        <td>Assign templates to a folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#createfield"><strong>createField</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/metadata/templates/{templateId}/fields</td>
        <td>Add a metadata field</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#createtemplate"><strong>createTemplate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/metadata/templates</td>
        <td>Create a metadata template</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#deletefield"><strong>deleteField</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}</td>
        <td>Delete a metadata field</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#deletetemplate"><strong>deleteTemplate</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/metadata/templates/{templateId}</td>
        <td>Delete a metadata template</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#getcascadeprogress"><strong>getCascadeProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/metadata/folder/{folderId}/templates/progress</td>
        <td>Get cascade progress</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#getfilemetadata"><strong>getFileMetadata</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/metadata/file/{fileId}</td>
        <td>Get file metadata</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#getfoldermetadata"><strong>getFolderMetadata</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/metadata/folder/{folderId}</td>
        <td>Get folder metadata</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#gettemplate"><strong>getTemplate</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/metadata/templates/{templateId}</td>
        <td>Get a metadata template</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#gettemplates"><strong>getTemplates</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/metadata/templates</td>
        <td>Get metadata templates</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#setfilecustomfields"><strong>setFileCustomFields</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/file/{fileId}/customfields</td>
        <td>Set file custom fields</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#setfilevalues"><strong>setFileValues</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/file/{fileId}/values</td>
        <td>Set file metadata values</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#setfoldercustomfields"><strong>setFolderCustomFields</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/folder/{folderId}/customfields</td>
        <td>Set folder custom fields</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#setfoldervalues"><strong>setFolderValues</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/folder/{folderId}/values</td>
        <td>Set folder metadata values</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#unassignfiletemplate"><strong>unassignFileTemplate</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/metadata/file/{fileId}/templates/{templateId}</td>
        <td>Unassign a template from a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#unassignfoldertemplate"><strong>unassignFolderTemplate</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/metadata/folder/{folderId}/templates/{templateId}</td>
        <td>Unassign a template from a folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#updatefield"><strong>updateField</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/templates/{templateId}/fields/{fieldId}</td>
        <td>Update a metadata field</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#updatefoldertemplate"><strong>updateFolderTemplate</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/folder/{folderId}/templates/{templateId}</td>
        <td>Update a template assignment on a folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesMetadataApi.md#updatetemplate"><strong>updateTemplate</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/metadata/templates/{templateId}</td>
        <td>Update a metadata template</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesOperationsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#abortuploadsession"><strong>abortUploadSession</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/{folderId}/session/{sessionId}</td>
        <td>Abort an upload session</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#addfavorites"><strong>addFavorites</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/favorites</td>
        <td>Add favorite files and folders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#bulkdownload"><strong>bulkDownload</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/bulkdownload</td>
        <td>Bulk download</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#checkconversionstatus"><strong>checkConversionStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/checkconversion</td>
        <td>Get conversion status</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#checkmoveorcopybatchitems"><strong>checkMoveOrCopyBatchItems</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/fileops/move</td>
        <td>Check move or copy conflicts</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#checkmoveorcopydestfolder"><strong>checkMoveOrCopyDestFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/fileops/checkdestfolder</td>
        <td>Check the destination folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#copybatchitems"><strong>copyBatchItems</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/copy</td>
        <td>Copy files and folders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#createuploadsession"><strong>createUploadSession</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/upload/create_session</td>
        <td>Chunked upload</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#createuploadsessioninfolder"><strong>createUploadSessionInFolder</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/session</td>
        <td>Create an upload session</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#deletebatchitems"><strong>deleteBatchItems</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/delete</td>
        <td>Delete files and folders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#deletefavoritesfrombody"><strong>deleteFavoritesFromBody</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/favorites</td>
        <td>Delete favorite files and folders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#deletefileversions"><strong>deleteFileVersions</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/deleteversion</td>
        <td>Delete file versions</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#duplicatebatchitems"><strong>duplicateBatchItems</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/duplicate</td>
        <td>Duplicate files and folders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#emptytrash"><strong>emptyTrash</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/emptytrash</td>
        <td>Empty the Trash folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#finalizesession"><strong>finalizeSession</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/{folderId}/session/{sessionId}/finalize</td>
        <td>Finalize an upload session</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#getoperationstatuses"><strong>getOperationStatuses</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/fileops</td>
        <td>Get active file operations</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#getoperationstatusesbytype"><strong>getOperationStatusesByType</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/fileops/{operationType}</td>
        <td>Get file operations by type</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#markasread"><strong>markAsRead</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/markasread</td>
        <td>Mark files and folders as read</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#movebatchitems"><strong>moveBatchItems</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/move</td>
        <td>Move files and folders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#startfileconversion"><strong>startFileConversion</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/checkconversion</td>
        <td>Start file conversion</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#terminatetasks"><strong>terminateTasks</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/fileops/terminate/{id}</td>
        <td>Cancel file operations</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#updatefilecomment"><strong>updateFileComment</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{fileId}/comment</td>
        <td>Update a comment</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#uploadasyncsession"><strong>uploadAsyncSession</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/session/{sessionId}/upload</td>
        <td>Upload a numbered chunk</td>
      </tr>
      <tr>
        <td><a href="docs/FilesOperationsApi.md#uploadsession"><strong>uploadSession</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/{folderId}/session/{sessionId}</td>
        <td>Upload the next chunk</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesQuotaApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesQuotaApi.md#resetroomquota"><strong>resetRoomQuota</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/resetquota</td>
        <td>Reset the room quota limit</td>
      </tr>
      <tr>
        <td><a href="docs/FilesQuotaApi.md#updateroomsquota"><strong>updateRoomsQuota</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/roomquota</td>
        <td>Change the room quota limit</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesSettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#changeaccesstothirdparty"><strong>changeAccessToThirdparty</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/thirdparty</td>
        <td>Change the third-party settings access</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#changeautomaticallycleanup"><strong>changeAutomaticallyCleanUp</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/autocleanup</td>
        <td>Update the trash bin auto-clearing setting</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#changedefaultaccessrights"><strong>changeDefaultAccessRights</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/dafaultaccessrights</td>
        <td>Change the default access rights</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#changedeleteconfirm"><strong>changeDeleteConfirm</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/changedeleteconfrim</td>
        <td>Ask for delete confirmation</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#changedownloadzip"><strong>changeDownloadZip</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/downloadtargz</td>
        <td>Change the download archive format</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#changeexternalsharingsettings"><strong>changeExternalSharingSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/externalsharingsettings</td>
        <td>Configure external sharing</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#checkdocserviceurl"><strong>checkDocServiceUrl</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/docservice</td>
        <td>Set the document service address</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#displayfileextension"><strong>displayFileExtension</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/displayfileextension</td>
        <td>Display a file extension</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#displayrecent"><strong>displayRecent</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/displayrecent</td>
        <td>Show the Recent section</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#externalshare"><strong>externalShare</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/external</td>
        <td>Change the external sharing ability</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#externalsharesocialmedia"><strong>externalShareSocialMedia</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/externalsocialmedia</td>
        <td>Change the external sharing ability on social networks</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#forcesave"><strong>forcesave</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/forcesave</td>
        <td>Change the forcesaving ability</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#getautomaticallycleanup"><strong>getAutomaticallyCleanUp</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/settings/autocleanup</td>
        <td>Get the trash bin auto-clearing setting</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#getdefaulttemplates"><strong>getDefaultTemplates</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/settings/defaulttemplate</td>
        <td>Get the default template setting</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#getdocserviceurl"><strong>getDocServiceUrl</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/docservice</td>
        <td>Get the document service address</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#getfilesmodule"><strong>getFilesModule</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/info</td>
        <td>Get the Documents module information</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#getfilessettings"><strong>getFilesSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/settings</td>
        <td>Get file settings</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#hideconfirmcanceloperation"><strong>hideConfirmCancelOperation</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/hideconfirmcanceloperation</td>
        <td>Hide confirmation dialog when canceling operations</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#hideconfirmconvert"><strong>hideConfirmConvert</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/hideconfirmconvert</td>
        <td>Hide the confirmation dialog when converting</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#hideconfirmroomlifetime"><strong>hideConfirmRoomLifetime</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/hideconfirmroomlifetime</td>
        <td>Hide confirmation dialog when changing room lifetime settings</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#keepnewfilename"><strong>keepNewFileName</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/keepnewfilename</td>
        <td>Keep the default file name</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#privateroomlinks"><strong>privateRoomLinks</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/external/encrypted</td>
        <td>Change the private room links setting</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#resetdefaulttemplate"><strong>resetDefaultTemplate</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/settings/defaulttemplate</td>
        <td>Reset the default template setting</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#setdeeplinkhandlingmode"><strong>setDeepLinkHandlingMode</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/deeplinkhandlingmode</td>
        <td>Set the deep link handling mode</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#setdefaulttemplate"><strong>setDefaultTemplate</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/defaulttemplate</td>
        <td>Change the default template setting</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#setopeneditorinsametab"><strong>setOpenEditorInSameTab</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/openeditorinsametab</td>
        <td>Open document in the same browser tab</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#setorganizeroomsgrouping"><strong>setOrganizeRoomsGrouping</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/settings/organizegrouping</td>
        <td>Organize rooms grouping</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#showquickactions"><strong>showQuickActions</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/showquickactions</td>
        <td>Display quick actions</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#storeforcesave"><strong>storeForcesave</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/storeforcesave</td>
        <td>Change the ability to store the forcesaved files</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#storeoriginal"><strong>storeOriginal</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/storeoriginal</td>
        <td>Change the ability to upload original formats</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#updatefileifexist"><strong>updateFileIfExist</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/updateifexist</td>
        <td>Update a file version if it exists</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSettingsApi.md#uploaddefaulttemplate"><strong>uploadDefaultTemplate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/settings/defaulttemplate</td>
        <td>Upload a file as the default template setting</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesSharingApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#applyexternalsharepassword"><strong>applyExternalSharePassword</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/share/{key}/password</td>
        <td>Unlock a password-protected link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#changefileowner"><strong>changeFileOwner</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/owner</td>
        <td>Change the room or file owner</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getencryptionaccess"><strong>getEncryptionAccess</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/publickeys</td>
        <td>Get file encryption keys</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getexternalsharedata"><strong>getExternalShareData</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/share/{key}</td>
        <td>Resolve an external share link</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getfilesecurityinfo"><strong>getFileSecurityInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{id}/share</td>
        <td>Get file sharing rights</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getfoldersecurityinfo"><strong>getFolderSecurityInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{id}/share</td>
        <td>Get folder sharing rights</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getgroupsmemberswithfilesecurity"><strong>getGroupsMembersWithFileSecurity</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/group/{groupId}/share</td>
        <td>Get file access of group members</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getgroupsmemberswithfoldersecurity"><strong>getGroupsMembersWithFolderSecurity</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/folder/{folderId}/group/{groupId}/share</td>
        <td>Get folder access of group members</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getsecurityinfo"><strong>getSecurityInfo</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/share</td>
        <td>Get sharing rights in batch</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#getsharedusers"><strong>getSharedUsers</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/file/{fileId}/sharedusers</td>
        <td>Get users to mention in a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#removesecurityinfo"><strong>removeSecurityInfo</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/share</td>
        <td>Remove sharing rights in batch</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#sendeditornotify"><strong>sendEditorNotify</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/file/{fileId}/sendeditornotify</td>
        <td>Notify mentioned users</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#setfilesecurityinfo"><strong>setFileSecurityInfo</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/file/{id}/share</td>
        <td>Share a file</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#setfoldersecurityinfo"><strong>setFolderSecurityInfo</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/folder/{id}/share</td>
        <td>Share a folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesSharingApi.md#setsecurityinfo"><strong>setSecurityInfo</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/share</td>
        <td>Set sharing rights in batch</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>FilesThirdPartyIntegrationApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#deletethirdparty"><strong>deleteThirdParty</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/thirdparty/{providerId}</td>
        <td>Remove a third-party account</td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#getallproviders"><strong>getAllProviders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/thirdparty/providers</td>
        <td>Get all third-party providers</td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#getbackupthirdpartyaccount"><strong>getBackupThirdPartyAccount</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/thirdparty/backup</td>
        <td>Get the third-party backup folder</td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#getcapabilities"><strong>getCapabilities</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/thirdparty/capabilities</td>
        <td>Get third-party provider capabilities</td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#getcommonthirdpartyfolders"><strong>getCommonThirdPartyFolders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/thirdparty/common</td>
        <td>Get common third-party folders</td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#getthirdpartyaccounts"><strong>getThirdPartyAccounts</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/thirdparty</td>
        <td>Get the third-party accounts</td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#savethirdparty"><strong>saveThirdParty</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/thirdparty</td>
        <td>Connect a third-party account</td>
      </tr>
      <tr>
        <td><a href="docs/FilesThirdPartyIntegrationApi.md#savethirdpartybackup"><strong>saveThirdPartyBackup</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/thirdparty/backup</td>
        <td>Connect the third-party backup storage</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Group</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>GroupApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#addgroup"><strong>addGroup</strong></a></td>
        <td><strong>POST</strong> /api/2.0/group</td>
        <td>Add a new group</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#addmembersto"><strong>addMembersTo</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/group/{id}/members</td>
        <td>Add group members</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#deletegroup"><strong>deleteGroup</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/group/{id}</td>
        <td>Delete a group</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#getgroup"><strong>getGroup</strong></a></td>
        <td><strong>GET</strong> /api/2.0/group/{id}</td>
        <td>Get a group</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#getgroupbyuserid"><strong>getGroupByUserId</strong></a></td>
        <td><strong>GET</strong> /api/2.0/group/user/{userId}</td>
        <td>Get user groups</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#getgroups"><strong>getGroups</strong></a></td>
        <td><strong>GET</strong> /api/2.0/group</td>
        <td>Get groups</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#movemembersto"><strong>moveMembersTo</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/group/{fromId}/members/{toId}</td>
        <td>Move group members</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#removemembersfrom"><strong>removeMembersFrom</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/group/{id}/members</td>
        <td>Remove group members</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#setgroupmanager"><strong>setGroupManager</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/group/{id}/manager</td>
        <td>Set a group manager</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#setmembersto"><strong>setMembersTo</strong></a></td>
        <td><strong>POST</strong> /api/2.0/group/{id}/members</td>
        <td>Replace group members</td>
      </tr>
      <tr>
        <td><a href="docs/GroupApi.md#updategroup"><strong>updateGroup</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/group/{id}</td>
        <td>Update a group</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>GroupSearchApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/GroupSearchApi.md#getgroupswithfilesshared"><strong>getGroupsWithFilesShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/group/file/{id}</td>
        <td>Search groups for a file</td>
      </tr>
      <tr>
        <td><a href="docs/GroupSearchApi.md#getgroupswithfoldersshared"><strong>getGroupsWithFoldersShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/group/folder/{id}</td>
        <td>Search groups for a folder</td>
      </tr>
      <tr>
        <td><a href="docs/GroupSearchApi.md#getgroupswithroomsshared"><strong>getGroupsWithRoomsShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/group/room/{id}</td>
        <td>Search groups for a room</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Migration</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>MigrationApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#cancelmigration"><strong>cancelMigration</strong></a></td>
        <td><strong>POST</strong> /api/2.0/migration/cancel</td>
        <td>Cancel migration</td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#clearmigration"><strong>clearMigration</strong></a></td>
        <td><strong>POST</strong> /api/2.0/migration/clear</td>
        <td>Clear migration</td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#finishmigration"><strong>finishMigration</strong></a></td>
        <td><strong>POST</strong> /api/2.0/migration/finish</td>
        <td>Finish migration</td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#getmigrationlogs"><strong>getMigrationLogs</strong></a></td>
        <td><strong>GET</strong> /api/2.0/migration/logs</td>
        <td>Get migration logs</td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#getmigrationstatus"><strong>getMigrationStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/migration/status</td>
        <td>Get migration status</td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#listmigrations"><strong>listMigrations</strong></a></td>
        <td><strong>GET</strong> /api/2.0/migration/list</td>
        <td>Get available migrators</td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#startmigration"><strong>startMigration</strong></a></td>
        <td><strong>POST</strong> /api/2.0/migration/migrate</td>
        <td>Start migration</td>
      </tr>
      <tr>
        <td><a href="docs/MigrationApi.md#uploadandinitializemigration"><strong>uploadAndInitializeMigration</strong></a></td>
        <td><strong>POST</strong> /api/2.0/migration/init/{migratorName}</td>
        <td>Parse migration archive</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>OAuth20</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>OAuth20AuthorizationApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20AuthorizationApi.md#authorizeoauth"><strong>authorizeOAuth</strong></a></td>
        <td><strong>GET</strong> /oauth2/authorize</td>
        <td>Start the authorization flow</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20AuthorizationApi.md#exchangetoken"><strong>exchangeToken</strong></a></td>
        <td><strong>POST</strong> /oauth2/token</td>
        <td>Exchange the authorization code</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20AuthorizationApi.md#submitconsent"><strong>submitConsent</strong></a></td>
        <td><strong>POST</strong> /oauth2/authorize</td>
        <td>Submit the consent decision</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>OAuth20ClientManagementApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#changeactivation"><strong>changeActivation</strong></a></td>
        <td><strong>PATCH</strong> /api/2.0/oauth2/clients/{clientId}/activation</td>
        <td>Change client activation status</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#createclient"><strong>createClient</strong></a></td>
        <td><strong>POST</strong> /api/2.0/oauth2/clients</td>
        <td>Create a new OAuth2 client</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#deleteclient"><strong>deleteClient</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/oauth2/clients/{clientId}</td>
        <td>Delete an OAuth2 client</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#deletetenantclients"><strong>deleteTenantClients</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/oauth2/clients/tenant</td>
        <td>Delete all tenant OAuth2 clients</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#deleteuserclients"><strong>deleteUserClients</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/oauth2/clients</td>
        <td>Delete all user OAuth2 clients</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#regeneratesecret"><strong>regenerateSecret</strong></a></td>
        <td><strong>PATCH</strong> /api/2.0/oauth2/clients/{clientId}/regenerate</td>
        <td>Regenerate client secret</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#revokeuserclient"><strong>revokeUserClient</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/oauth2/clients/{clientId}/revoke</td>
        <td>Revoke client consent</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientManagementApi.md#updateclient"><strong>updateClient</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/oauth2/clients/{clientId}</td>
        <td>Update an existing OAuth2 client</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>OAuth20ClientQueryingApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientQueryingApi.md#getclient"><strong>getClient</strong></a></td>
        <td><strong>GET</strong> /api/2.0/oauth2/clients/{clientId}</td>
        <td>Get client details</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientQueryingApi.md#getclientinfo"><strong>getClientInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/oauth2/clients/{clientId}/info</td>
        <td>Get client info</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientQueryingApi.md#getclients"><strong>getClients</strong></a></td>
        <td><strong>GET</strong> /api/2.0/oauth2/clients</td>
        <td>List clients</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientQueryingApi.md#getclientsinfo"><strong>getClientsInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/oauth2/clients/info</td>
        <td>List client info</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientQueryingApi.md#getconsents"><strong>getConsents</strong></a></td>
        <td><strong>GET</strong> /api/2.0/oauth2/clients/consents</td>
        <td>List user consents</td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ClientQueryingApi.md#getpublicclientinfo"><strong>getPublicClientInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/oauth2/clients/{clientId}/public/info</td>
        <td>Get public client info</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>OAuth20DiscoveryApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20DiscoveryApi.md#handleoptions"><strong>handleOptions</strong></a></td>
        <td><strong>OPTIONS</strong> /.well-known/oauth-authorization-server</td>
        <td>Probe the discovery endpoint</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>OAuth20ScopeManagementApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/OAuth20ScopeManagementApi.md#getscopes"><strong>getScopes</strong></a></td>
        <td><strong>GET</strong> /api/2.0/oauth2/scopes</td>
        <td>List available OAuth2 scopes</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>People</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleEmailApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleEmailApi.md#changeuseremail"><strong>changeUserEmail</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/{userId}/email</td>
        <td>Change a user email</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleEmailApi.md#sendemailchangeinstructions"><strong>sendEmailChangeInstructions</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/email</td>
        <td>Send instructions to change email</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleGuestsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleGuestsApi.md#approveguestsharelink"><strong>approveGuestShareLink</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/guests/share/approve</td>
        <td>Approve a guest sharing link</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleGuestsApi.md#deleteguests"><strong>deleteGuests</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/people/guests</td>
        <td>Remove guest relations</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeoplePasswordApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeoplePasswordApi.md#changeuserpassword"><strong>changeUserPassword</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/{userId}/password</td>
        <td>Change a user password</td>
      </tr>
      <tr>
        <td><a href="docs/PeoplePasswordApi.md#senduserpassword"><strong>sendUserPassword</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/password</td>
        <td>Remind a user password</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeoplePhotosApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeoplePhotosApi.md#creatememberphotothumbnails"><strong>createMemberPhotoThumbnails</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/{userId}/photo/thumbnails</td>
        <td>Create photo thumbnails</td>
      </tr>
      <tr>
        <td><a href="docs/PeoplePhotosApi.md#deletememberphoto"><strong>deleteMemberPhoto</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/people/{userId}/photo</td>
        <td>Delete a user photo</td>
      </tr>
      <tr>
        <td><a href="docs/PeoplePhotosApi.md#getmemberphoto"><strong>getMemberPhoto</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/{userId}/photo</td>
        <td>Get a user photo</td>
      </tr>
      <tr>
        <td><a href="docs/PeoplePhotosApi.md#updatememberphoto"><strong>updateMemberPhoto</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/{userId}/photo</td>
        <td>Update a user photo</td>
      </tr>
      <tr>
        <td><a href="docs/PeoplePhotosApi.md#uploadmemberphoto"><strong>uploadMemberPhoto</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/{userId}/photo</td>
        <td>Upload a user photo</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleProfilesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#addmember"><strong>addMember</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people</td>
        <td>Add a user</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#checkuserexistsbyemail"><strong>checkUserExistsByEmail</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/exists</td>
        <td>Check whether an email is taken</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#deletemember"><strong>deleteMember</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/people/{userId}</td>
        <td>Delete a user</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#deleteprofile"><strong>deleteProfile</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/people/@self</td>
        <td>Close my own profile</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#getallprofiles"><strong>getAllProfiles</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people</td>
        <td>Get the active profiles</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#getclaims"><strong>getClaims</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/tokendiagnostics</td>
        <td>Get user claims</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#getprofilebyemail"><strong>getProfileByEmail</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/email</td>
        <td>Get a profile by user email</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#getprofilebyuserid"><strong>getProfileByUserId</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/{userId}</td>
        <td>Get a profile by user ID</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#getselfprofile"><strong>getSelfProfile</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/@self</td>
        <td>Get my profile</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#inviteusers"><strong>inviteUsers</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/invite</td>
        <td>Invite users</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#removeusers"><strong>removeUsers</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/delete</td>
        <td>Delete users</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#resenduserinvites"><strong>resendUserInvites</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/invite</td>
        <td>Resend activation emails</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#updatemember"><strong>updateMember</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/{userId}</td>
        <td>Update a user</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleProfilesApi.md#updatememberculture"><strong>updateMemberCulture</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/{userId}/culture</td>
        <td>Update a user culture</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleQuotaApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleQuotaApi.md#resetusersquota"><strong>resetUsersQuota</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/resetquota</td>
        <td>Reset a user quota limit</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleQuotaApi.md#updateuserquota"><strong>updateUserQuota</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/userquota</td>
        <td>Change a user quota limit</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleSearchApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getaccountsentrieswithfilesshared"><strong>getAccountsEntriesWithFilesShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/accounts/file/{id}/search</td>
        <td>Search accounts for a file</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getaccountsentrieswithfoldersshared"><strong>getAccountsEntriesWithFoldersShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/accounts/folder/{id}/search</td>
        <td>Search accounts for a folder</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getaccountsentrieswithroomsshared"><strong>getAccountsEntriesWithRoomsShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/accounts/room/{id}/search</td>
        <td>Search accounts for a room</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getsearch"><strong>getSearch</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/@search/{query}</td>
        <td>Search users</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getsimplebyfilter"><strong>getSimpleByFilter</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/simple/filter</td>
        <td>Filter users in brief</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getuserswithfilesshared"><strong>getUsersWithFilesShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/file/{id}</td>
        <td>Search users for a file</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getuserswithfoldersshared"><strong>getUsersWithFoldersShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/folder/{id}</td>
        <td>Search users for a folder</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#getuserswithroomshared"><strong>getUsersWithRoomShared</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/room/{id}</td>
        <td>Search users for a room</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#searchusersbyextendedfilter"><strong>searchUsersByExtendedFilter</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/filter</td>
        <td>Filter users in detail</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#searchusersbyquery"><strong>searchUsersByQuery</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/search</td>
        <td>Search users by query</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleSearchApi.md#searchusersbystatus"><strong>searchUsersByStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/status/{status}/search</td>
        <td>Search users by status filter</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleThemeApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleThemeApi.md#changeportaltheme"><strong>changePortalTheme</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/theme</td>
        <td>Change the portal theme</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleThemeApi.md#getportaltheme"><strong>getPortalTheme</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/theme</td>
        <td>Get the portal theme</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleThirdPartyAccountsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleThirdPartyAccountsApi.md#getthirdpartyauthproviders"><strong>getThirdPartyAuthProviders</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/thirdparty/providers</td>
        <td>Get third-party providers</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleThirdPartyAccountsApi.md#linkthirdpartyaccount"><strong>linkThirdPartyAccount</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/thirdparty/linkaccount</td>
        <td>Link a third-party account</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleThirdPartyAccountsApi.md#signupthirdpartyaccount"><strong>signupThirdPartyAccount</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/thirdparty/signup</td>
        <td>Sign up with a provider</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleThirdPartyAccountsApi.md#unlinkthirdpartyaccount"><strong>unlinkThirdPartyAccount</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/people/thirdparty/unlinkaccount</td>
        <td>Unlink a third-party account</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleUserDataApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#getdeletepersonalfolderprogress"><strong>getDeletePersonalFolderProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/delete/personal/progress</td>
        <td>Get the personal folder deletion progress</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#getreassignprogress"><strong>getReassignProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/reassign/progress/{userId}</td>
        <td>Get the reassignment progress</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#getremoveprogress"><strong>getRemoveProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/remove/progress/{userId}</td>
        <td>Get the deletion progress</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#necessaryreassign"><strong>necessaryReassign</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/reassign/necessary</td>
        <td>Check data for reassignment need</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#sendinstructionstodelete"><strong>sendInstructionsToDelete</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/self/delete</td>
        <td>Send the deletion instructions</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#startdeletepersonalfolder"><strong>startDeletePersonalFolder</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/delete/personal/start</td>
        <td>Delete the personal folder</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#startreassign"><strong>startReassign</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/reassign/start</td>
        <td>Start the data reassignment</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#startremove"><strong>startRemove</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/remove/start</td>
        <td>Start the data deletion</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#terminatereassign"><strong>terminateReassign</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/reassign/terminate</td>
        <td>Terminate the data reassignment</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserDataApi.md#terminateremove"><strong>terminateRemove</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/remove/terminate</td>
        <td>Terminate the data deletion</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleUserStatusApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserStatusApi.md#getbystatus"><strong>getByStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/status/{status}</td>
        <td>Get profiles by status</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserStatusApi.md#updateuseractivationstatus"><strong>updateUserActivationStatus</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/activationstatus/{activationStatus}</td>
        <td>Set my activation status</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserStatusApi.md#updateuserstatus"><strong>updateUserStatus</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/status/{status}</td>
        <td>Change a user status</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PeopleUserTypeApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserTypeApi.md#getusertypeupdateprogress"><strong>getUserTypeUpdateProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/type/progress/{userId}</td>
        <td>Get the user type change progress</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserTypeApi.md#startusertypeupdate"><strong>startUserTypeUpdate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/people/type</td>
        <td>Start updating user type</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserTypeApi.md#terminateusertypeupdate"><strong>terminateUserTypeUpdate</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/type/terminate</td>
        <td>Terminate updating user type</td>
      </tr>
      <tr>
        <td><a href="docs/PeopleUserTypeApi.md#updateusertype"><strong>updateUserType</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/people/type/{type}</td>
        <td>Change a user type</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Portal</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>PortalGuestsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PortalGuestsApi.md#getguestsharinglink"><strong>getGuestSharingLink</strong></a></td>
        <td><strong>GET</strong> /api/2.0/people/guests/{userId}/share</td>
        <td>Get a guest sharing link</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PortalModuleEventsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PortalModuleEventsApi.md#sendmoduleevent"><strong>sendModuleEvent</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/moduleevents</td>
        <td>Send a module event</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PortalPaymentApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#applypromocode"><strong>applyPromoCode</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/promocode</td>
        <td>Redeem a promo code</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#calculatewalletpayment"><strong>calculateWalletPayment</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/calculatewallet</td>
        <td>Calculate the wallet payment amount</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#changetenantwalletservicestate"><strong>changeTenantWalletServiceState</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/servicestate</td>
        <td>Switch a wallet service</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#createcustomermonthlyusagereport"><strong>createCustomerMonthlyUsageReport</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/customer/usage/monthly/report</td>
        <td>Start the monthly usage report</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#createcustomeroperationsreport"><strong>createCustomerOperationsReport</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/customer/operationsreport</td>
        <td>Start the operations report</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#createcustomerserviceusagereport"><strong>createCustomerServiceUsageReport</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/customer/usage/report</td>
        <td>Start the service usage report</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#createservicelimit"><strong>createServiceLimit</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/servicelimit</td>
        <td>Create a service limit</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#deleteservicelimit"><strong>deleteServiceLimit</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/portal/payment/servicelimit/{id}</td>
        <td>Delete a service limit</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#disableparticipantservicelimits"><strong>disableParticipantServiceLimits</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/servicelimit/participants/disable</td>
        <td>Disable the user service limits</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getaccountingserviceprices"><strong>getAccountingServicePrices</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/accounting/prices/{serviceName}</td>
        <td>Get the service prices from the accounting service</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getactiveservices"><strong>getActiveServices</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/activeservices</td>
        <td>Get the active wallet services</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getaiprices"><strong>getAiPrices</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/ai-prices</td>
        <td>Get AI model prices</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcheckoutsetupurl"><strong>getCheckoutSetupUrl</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/checkoutsetupurl</td>
        <td>Get the checkout setup page URL</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomerbalance"><strong>getCustomerBalance</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/balance</td>
        <td>Get the customer balance</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomerdeposits"><strong>getCustomerDeposits</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/deposits</td>
        <td>Get the wallet top-ups</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomergoodwill"><strong>getCustomerGoodwill</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/goodwill</td>
        <td>Get the bonus balance</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomerinfo"><strong>getCustomerInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customerinfo</td>
        <td>Get the customer information</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomermonthlyusage"><strong>getCustomerMonthlyUsage</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/usage/monthly</td>
        <td>Get the customer monthly usage</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomermonthlyusagereport"><strong>getCustomerMonthlyUsageReport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/usage/monthly/report</td>
        <td>Get the monthly usage report status</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomeroperations"><strong>getCustomerOperations</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/operations</td>
        <td>Get the wallet operations</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomeroperationsreport"><strong>getCustomerOperationsReport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/operationsreport</td>
        <td>Get the operations report status</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomerserviceusage"><strong>getCustomerServiceUsage</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/usage</td>
        <td>Get the customer service usage</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getcustomerserviceusagereport"><strong>getCustomerServiceUsageReport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/usage/report</td>
        <td>Get the service usage report status</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getdepositinvoice"><strong>getDepositInvoice</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/customer/deposits/{id}/invoice</td>
        <td>Get the top-up invoice</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getglobalservicelimit"><strong>getGlobalServiceLimit</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/servicelimit/global</td>
        <td>Get the global service limit</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getopendeposit"><strong>getOpenDeposit</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/deposit/open</td>
        <td>Get the open top-up status</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getparticipantservicelimits"><strong>getParticipantServiceLimits</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/servicelimit/participants</td>
        <td>Get the user service limits</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getpaymentaccount"><strong>getPaymentAccount</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/account</td>
        <td>Get the billing account page</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getpaymentcurrencies"><strong>getPaymentCurrencies</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/currencies</td>
        <td>Get the billing currencies</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getpaymentquotas"><strong>getPaymentQuotas</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/quotas</td>
        <td>Get the purchasable quotas</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getpaymenturl"><strong>getPaymentUrl</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/url</td>
        <td>Get the payment page URL</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getportalprices"><strong>getPortalPrices</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/prices</td>
        <td>Get the product prices</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getquotapaymentinformation"><strong>getQuotaPaymentInformation</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/quota</td>
        <td>Get the current plan and limits</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getrestrictedaimodels"><strong>getRestrictedAiModels</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/ai-model/restrictions</td>
        <td>Get restricted AI models</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getservicelimit"><strong>getServiceLimit</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/servicelimit/{id}</td>
        <td>Get a service limit</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getsubscriptionbalanceinfo"><strong>getSubscriptionBalanceInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/subscription/balance</td>
        <td>Get the subscription balance information</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#gettenantwalletservicesettings"><strong>getTenantWalletServiceSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/servicessettings</td>
        <td>Get the wallet service settings</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#gettenantwalletsettings"><strong>getTenantWalletSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/topupsettings</td>
        <td>Get the auto top-up settings</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#gettotalservicelimit"><strong>getTotalServiceLimit</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/servicelimit/total</td>
        <td>Get the portal service limit</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getwalletservice"><strong>getWalletService</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/walletservice</td>
        <td>Get a wallet service</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#getwalletservices"><strong>getWalletServices</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/payment/walletservices</td>
        <td>Get wallet services</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#movesubscriptiontowallet"><strong>moveSubscriptionToWallet</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/subscription/movetowallet</td>
        <td>Move the subscription to the wallet</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#sendpaymentrequest"><strong>sendPaymentRequest</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/request</td>
        <td>Contact the sales team</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#setparticipantservicelimits"><strong>setParticipantServiceLimits</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/servicelimit/participants</td>
        <td>Set the user service limits</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#setrestrictedaimodels"><strong>setRestrictedAiModels</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/ai-model/restrictions</td>
        <td>Set restricted AI models</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#settenantwalletsettings"><strong>setTenantWalletSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/topupsettings</td>
        <td>Set the auto top-up settings</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#terminatecustomermonthlyusagereport"><strong>terminateCustomerMonthlyUsageReport</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/portal/payment/customer/usage/monthly/report</td>
        <td>Terminate the monthly usage report</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#terminatecustomeroperationsreport"><strong>terminateCustomerOperationsReport</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/portal/payment/customer/operationsreport</td>
        <td>Terminate the operations report</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#terminatecustomerserviceusagereport"><strong>terminateCustomerServiceUsageReport</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/portal/payment/customer/usage/report</td>
        <td>Terminate the service usage report</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#topupdeposit"><strong>topUpDeposit</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/payment/deposit</td>
        <td>Top up the wallet</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#updatepayment"><strong>updatePayment</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/update</td>
        <td>Change the subscription quantity</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#updateservicelimit"><strong>updateServiceLimit</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/servicelimit</td>
        <td>Update a service limit</td>
      </tr>
      <tr>
        <td><a href="docs/PortalPaymentApi.md#updatewalletpayment"><strong>updateWalletPayment</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/payment/updatewallet</td>
        <td>Change a wallet service quantity</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PortalQuotaApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PortalQuotaApi.md#getportalquota"><strong>getPortalQuota</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/quota</td>
        <td>Get the portal quota</td>
      </tr>
      <tr>
        <td><a href="docs/PortalQuotaApi.md#getportaltariff"><strong>getPortalTariff</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/tariff</td>
        <td>Get the portal tariff</td>
      </tr>
      <tr>
        <td><a href="docs/PortalQuotaApi.md#getportalusedspace"><strong>getPortalUsedSpace</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/usedspace</td>
        <td>Get the portal used space</td>
      </tr>
      <tr>
        <td><a href="docs/PortalQuotaApi.md#getrightquota"><strong>getRightQuota</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/quota/right</td>
        <td>Get the recommended quota</td>
      </tr>
      <tr>
        <td><a href="docs/PortalQuotaApi.md#getupcomingpayments"><strong>getUpcomingPayments</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/tariff/upcoming</td>
        <td>Get upcoming payments</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PortalSettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#continueportal"><strong>continuePortal</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/continue</td>
        <td>Restore a portal</td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#deleteportal"><strong>deletePortal</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/portal/delete</td>
        <td>Delete a portal</td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#getportalinformation"><strong>getPortalInformation</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal</td>
        <td>Get portal information</td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#getportalpath"><strong>getPortalPath</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/path</td>
        <td>Get a path to the portal</td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#senddeleteinstructions"><strong>sendDeleteInstructions</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/delete</td>
        <td>Send removal instructions</td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#sendsuspendinstructions"><strong>sendSuspendInstructions</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/suspend</td>
        <td>Send suspension instructions</td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#suspendportal"><strong>suspendPortal</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/suspend</td>
        <td>Deactivate a portal</td>
      </tr>
      <tr>
        <td><a href="docs/PortalSettingsApi.md#unblockportal"><strong>unblockPortal</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/unblock</td>
        <td>Unblock a portal</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>PortalUsersApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#createinvitationlink"><strong>createInvitationLink</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/users/invitationlink</td>
        <td>Create an invitation link</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#deleteinvitationlink"><strong>deleteInvitationLink</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/portal/users/invitationlink</td>
        <td>Delete an invitation link</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#getinvitationlink"><strong>getInvitationLink</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/users/invite/{employeeType}</td>
        <td>Get a legacy invitation link</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#getinvitationlinkbyemployeetype"><strong>getInvitationLinkByEmployeeType</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/users/invitationlink/{employeeType}</td>
        <td>Get an invitation link by role</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#getportaluserscount"><strong>getPortalUsersCount</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/userscount</td>
        <td>Get a number of portal users</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#getuserbyid"><strong>getUserById</strong></a></td>
        <td><strong>GET</strong> /api/2.0/portal/users/{userId}</td>
        <td>Get a portal user</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#markgiftmessageasread"><strong>markGiftMessageAsRead</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/present/mark</td>
        <td>Mark a gift message as read</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#sendcongratulations"><strong>sendCongratulations</strong></a></td>
        <td><strong>POST</strong> /api/2.0/portal/sendcongratulations</td>
        <td>Send congratulations</td>
      </tr>
      <tr>
        <td><a href="docs/PortalUsersApi.md#updateinvitationlink"><strong>updateInvitationLink</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/portal/users/invitationlink</td>
        <td>Update an invitation link</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Rooms</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>RoomsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#addroomtags"><strong>addRoomTags</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/tags</td>
        <td>Attach tags to a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#archiveroom"><strong>archiveRoom</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/archive</td>
        <td>Archive a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#changeroomcover"><strong>changeRoomCover</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/{id}/cover</td>
        <td>Change the room cover</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#createroom"><strong>createRoom</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms</td>
        <td>Create a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#createroomfromtemplate"><strong>createRoomFromTemplate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/fromtemplate</td>
        <td>Create a room from the template</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#createroomlogo"><strong>createRoomLogo</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/{id}/logo</td>
        <td>Set the room logo</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#createroomtag"><strong>createRoomTag</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/tags</td>
        <td>Create a room tag</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#createroomtemplate"><strong>createRoomTemplate</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/roomtemplate</td>
        <td>Create a room template</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#createroomthirdparty"><strong>createRoomThirdParty</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/thirdparty/{id}</td>
        <td>Create a third-party room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#deletecustomtags"><strong>deleteCustomTags</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/tags</td>
        <td>Delete the custom room tags</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#deleteroom"><strong>deleteRoom</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/rooms/{id}</td>
        <td>Remove a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#deleteroomlogo"><strong>deleteRoomLogo</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/rooms/{id}/logo</td>
        <td>Remove a room logo</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#deleteroomtags"><strong>deleteRoomTags</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/rooms/{id}/tags</td>
        <td>Detach tags from a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getexternaldbsyncstatus"><strong>getExternalDbSyncStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/externaldbsync</td>
        <td>Get external DB sync status</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getnewroomitems"><strong>getNewRoomItems</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/news</td>
        <td>Get new items in a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getpublicsettings"><strong>getPublicSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/roomtemplate/{id}/public</td>
        <td>Get room template public access</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomaifolder"><strong>getRoomAiFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/ai</td>
        <td>Get the skills folder of an Instructions room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomcovers"><strong>getRoomCovers</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/covers</td>
        <td>Get room cover gallery</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomcreatingstatus"><strong>getRoomCreatingStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/fromtemplate/status</td>
        <td>Get the room creation progress</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomindexexport"><strong>getRoomIndexExport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/indexexport</td>
        <td>Get the room index export</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroominfo"><strong>getRoomInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}</td>
        <td>Get room information</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomlinks"><strong>getRoomLinks</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/links</td>
        <td>Get the room links</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomsecurityinfo"><strong>getRoomSecurityInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/share</td>
        <td>Get the room access rights</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomtagsinfo"><strong>getRoomTagsInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/tags</td>
        <td>Get available room tags</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomtemplatecreatingstatus"><strong>getRoomTemplateCreatingStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/roomtemplate/status</td>
        <td>Get room template creation status</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomsfolder"><strong>getRoomsFolder</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms</td>
        <td>Get rooms</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomsnewitems"><strong>getRoomsNewItems</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/news</td>
        <td>Get new items in all rooms</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#getroomsprimaryexternallink"><strong>getRoomsPrimaryExternalLink</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/link</td>
        <td>Get the room primary external link</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#hastaglinks"><strong>hasTagLinks</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/tags/{tagName}/haslinks</td>
        <td>Check room tag usage</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#pinroom"><strong>pinRoom</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/pin</td>
        <td>Pin a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#reorderroom"><strong>reorderRoom</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/reorder</td>
        <td>Reorder room contents</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#resendemailinvitations"><strong>resendEmailInvitations</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/{id}/resend</td>
        <td>Resend the room invitations</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#searchrooms"><strong>searchRooms</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/search</td>
        <td>Search the rooms by metadata</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#setpublicsettings"><strong>setPublicSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/roomtemplate/public</td>
        <td>Set room template public access</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#setroomlink"><strong>setRoomLink</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/links</td>
        <td>Set the room external or invitation link</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#setroomsecurity"><strong>setRoomSecurity</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/share</td>
        <td>Set the room access rights</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#startexternaldbsync"><strong>startExternalDbSync</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/{id}/externaldbsync</td>
        <td>Start external DB sync</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#startroomindexexport"><strong>startRoomIndexExport</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/{id}/indexexport</td>
        <td>Start the room index export</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#terminateroomindexexport"><strong>terminateRoomIndexExport</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/rooms/indexexport</td>
        <td>Terminate the room index export</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#unarchiveroom"><strong>unarchiveRoom</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/unarchive</td>
        <td>Unarchive a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#unpinroom"><strong>unpinRoom</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/unpin</td>
        <td>Unpin a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#updateroom"><strong>updateRoom</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}</td>
        <td>Update a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#updateroomtag"><strong>updateRoomTag</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/tags</td>
        <td>Rename a room tag</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsApi.md#uploadroomlogo"><strong>uploadRoomLogo</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/logos</td>
        <td>Upload a room logo image</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>RoomsAIApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#createknowledgebasefromroom"><strong>createKnowledgeBaseFromRoom</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/{id}/knowledgebase</td>
        <td>Create knowledge base from a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getknowledgebasecreatingstatus"><strong>getKnowledgeBaseCreatingStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/knowledgebase/status</td>
        <td>Get the knowledge base creation progress</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getknowledgebasesourcesummary"><strong>getKnowledgeBaseSourceSummary</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/knowledgebase/summary</td>
        <td>Get the knowledge base source summary</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getprojectmodel"><strong>getProjectModel</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/model</td>
        <td>Get the AI agent model</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getprojectsources"><strong>getProjectSources</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/sources</td>
        <td>Get the AI agent sources</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getroomprojects"><strong>getRoomProjects</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/projects</td>
        <td>Get the AI agents of a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getroomskills"><strong>getRoomSkills</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/skills</td>
        <td>Get the skills of an AI room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getroomsskills"><strong>getRoomsSkills</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/skills</td>
        <td>Get the skills of skill sets</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getthreadartifacts"><strong>getThreadArtifacts</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/threads/{threadId}/artifacts</td>
        <td>Get the AI thread artifacts</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#getthreadattachments"><strong>getThreadAttachments</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/rooms/{id}/threads/{threadId}/attachments</td>
        <td>Get the AI thread attachments</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#linkprojectsources"><strong>linkProjectSources</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/rooms/{id}/sources</td>
        <td>Link sources to an AI agent</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#setprojectmodel"><strong>setProjectModel</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/rooms/{id}/model</td>
        <td>Set the AI agent model</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsAIApi.md#unlinkprojectsources"><strong>unlinkProjectSources</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/rooms/{id}/sources</td>
        <td>Unlink sources from an AI agent</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>RoomsGroupsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/RoomsGroupsApi.md#addroomgroup"><strong>addRoomGroup</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/group</td>
        <td>Add a new room group</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsGroupsApi.md#changeroomgroupicon"><strong>changeRoomGroupIcon</strong></a></td>
        <td><strong>POST</strong> /api/2.0/files/group/{id}/icon</td>
        <td>Change room group icon</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsGroupsApi.md#deleteroomgroup"><strong>deleteRoomGroup</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/files/group/{id}</td>
        <td>Delete a room group</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsGroupsApi.md#getroomgroupinfo"><strong>getRoomGroupInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/group/{id}</td>
        <td>Get room group info</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsGroupsApi.md#getroomgroups"><strong>getRoomGroups</strong></a></td>
        <td><strong>GET</strong> /api/2.0/files/group</td>
        <td>List room groups</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsGroupsApi.md#updateroomgroup"><strong>updateRoomGroup</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/files/group/{id}</td>
        <td>Update room group</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>RoomsPrivacyRoomApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/RoomsPrivacyRoomApi.md#deletekeys"><strong>deleteKeys</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/privacyroom/keys/{id}</td>
        <td>Delete an encryption key</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsPrivacyRoomApi.md#getroomcandidatekeys"><strong>getRoomCandidateKeys</strong></a></td>
        <td><strong>GET</strong> /api/2.0/privacyroom/{roomId}/access/candidates</td>
        <td>Get public keys of room invitees</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsPrivacyRoomApi.md#getroommissingfilekeys"><strong>getRoomMissingFileKeys</strong></a></td>
        <td><strong>GET</strong> /api/2.0/privacyroom/{roomId}/access/missing</td>
        <td>Get missing file keys of a room</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsPrivacyRoomApi.md#getuserkeys"><strong>getUserKeys</strong></a></td>
        <td><strong>GET</strong> /api/2.0/privacyroom/keys</td>
        <td>Get own encryption keys</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsPrivacyRoomApi.md#getuserkeysforroom"><strong>getUserKeysForRoom</strong></a></td>
        <td><strong>GET</strong> /api/2.0/privacyroom/{roomId}/access</td>
        <td>Get private room access keys</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsPrivacyRoomApi.md#replacekey"><strong>replaceKey</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/privacyroom/keys</td>
        <td>Rotate an encryption key</td>
      </tr>
      <tr>
        <td><a href="docs/RoomsPrivacyRoomApi.md#setkeys"><strong>setKeys</strong></a></td>
        <td><strong>POST</strong> /api/2.0/privacyroom/keys</td>
        <td>Create an encryption key</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Security</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityAccessToDevToolsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAccessToDevToolsApi.md#settenantdevtoolsaccesssettings"><strong>setTenantDevToolsAccessSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/devtoolsaccess</td>
        <td>Set the Developer Tools access settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityActiveConnectionsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityActiveConnectionsApi.md#getallactiveconnections"><strong>getAllActiveConnections</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/activeconnections</td>
        <td>Get active connections</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityActiveConnectionsApi.md#logoutactiveconnection"><strong>logOutActiveConnection</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/security/activeconnections/logout/{loginEventId}</td>
        <td>Log out one connection</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityActiveConnectionsApi.md#logoutallactiveconnectionschangepassword"><strong>logOutAllActiveConnectionsChangePassword</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/security/activeconnections/logoutallchangepassword</td>
        <td>Log out and reset password</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityActiveConnectionsApi.md#logoutallactiveconnectionsforuser"><strong>logOutAllActiveConnectionsForUser</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/security/activeconnections/logoutall/{userId}</td>
        <td>Log out a user everywhere</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityActiveConnectionsApi.md#logoutallexceptthisconnection"><strong>logOutAllExceptThisConnection</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/security/activeconnections/logoutallexceptthis</td>
        <td>Log out other connections</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityAuditTrailDataApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#createaudittrailreport"><strong>createAuditTrailReport</strong></a></td>
        <td><strong>POST</strong> /api/2.0/security/audit/events/report</td>
        <td>Start audit trail report</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#getauditeventsbyfilter"><strong>getAuditEventsByFilter</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/events/filter</td>
        <td>Get filtered audit events</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#getauditsettings"><strong>getAuditSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/settings/lifetime</td>
        <td>Get audit lifetime settings</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#getaudittrailmappers"><strong>getAuditTrailMappers</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/mappers</td>
        <td>Get audit trail mappers</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#getaudittrailreport"><strong>getAuditTrailReport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/events/report</td>
        <td>Get audit trail report status</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#getaudittrailtypes"><strong>getAuditTrailTypes</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/types</td>
        <td>Get audit trail types</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#getlastauditevents"><strong>getLastAuditEvents</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/events/last</td>
        <td>Get recent audit events</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#setauditsettings"><strong>setAuditSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/security/audit/settings/lifetime</td>
        <td>Set audit lifetime settings</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityAuditTrailDataApi.md#terminateaudittrailreport"><strong>terminateAuditTrailReport</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/security/audit/events/report</td>
        <td>Terminate audit trail report</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityBannersVisibilityApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityBannersVisibilityApi.md#settenantbannersettings"><strong>setTenantBannerSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/banner</td>
        <td>Set the banners visibility</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityCSPApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityCSPApi.md#configurecsp"><strong>configureCsp</strong></a></td>
        <td><strong>POST</strong> /api/2.0/security/csp</td>
        <td>Configure CSP settings</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityCSPApi.md#getcspsettings"><strong>getCspSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/csp</td>
        <td>Get CSP settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityFirebaseApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityFirebaseApi.md#docregisterpusnnotificationdevice"><strong>docRegisterPusnNotificationDevice</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/push/docregisterdevice</td>
        <td>Register a push device</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityFirebaseApi.md#subscribedocumentspushnotification"><strong>subscribeDocumentsPushNotification</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/push/docsubscribe</td>
        <td>Set push subscription</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityLoginHistoryApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityLoginHistoryApi.md#createloginhistoryreport"><strong>createLoginHistoryReport</strong></a></td>
        <td><strong>POST</strong> /api/2.0/security/audit/login/report</td>
        <td>Start login history report</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityLoginHistoryApi.md#getlastloginevents"><strong>getLastLoginEvents</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/login/last</td>
        <td>Get recent login events</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityLoginHistoryApi.md#getlogineventsbyfilter"><strong>getLoginEventsByFilter</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/login/filter</td>
        <td>Get filtered login events</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityLoginHistoryApi.md#getloginhistoryreport"><strong>getLoginHistoryReport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/audit/login/report</td>
        <td>Get login history report status</td>
      </tr>
      <tr>
        <td><a href="docs/SecurityLoginHistoryApi.md#terminateloginhistoryreport"><strong>terminateLoginHistoryReport</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/security/audit/login/report</td>
        <td>Terminate login history report</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecurityOAuth2Api</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecurityOAuth2Api.md#generatejwttoken"><strong>generateJwtToken</strong></a></td>
        <td><strong>GET</strong> /api/2.0/security/oauth2/token</td>
        <td>Generate JWT token</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SecuritySMTPSettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SecuritySMTPSettingsApi.md#getsmtpoperationstatus"><strong>getSmtpOperationStatus</strong></a></td>
        <td><strong>GET</strong> /api/2.0/smtpsettings/smtp/test/status</td>
        <td>Get SMTP test status</td>
      </tr>
      <tr>
        <td><a href="docs/SecuritySMTPSettingsApi.md#getsmtpsettings"><strong>getSmtpSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/smtpsettings/smtp</td>
        <td>Get SMTP settings</td>
      </tr>
      <tr>
        <td><a href="docs/SecuritySMTPSettingsApi.md#resetsmtpsettings"><strong>resetSmtpSettings</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/smtpsettings/smtp</td>
        <td>Reset SMTP settings</td>
      </tr>
      <tr>
        <td><a href="docs/SecuritySMTPSettingsApi.md#savesmtpsettings"><strong>saveSmtpSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/smtpsettings/smtp</td>
        <td>Save SMTP settings</td>
      </tr>
      <tr>
        <td><a href="docs/SecuritySMTPSettingsApi.md#testsmtpsettings"><strong>testSmtpSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/smtpsettings/smtp/test</td>
        <td>Test SMTP settings</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>Settings</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsAccessToDevToolsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsAccessToDevToolsApi.md#gettenantaccessdevtoolssettings"><strong>getTenantAccessDevToolsSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/devtoolsaccess</td>
        <td>Get the Developer Tools access settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsAuthorizationApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsAuthorizationApi.md#getauthservices"><strong>getAuthServices</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/authservice</td>
        <td>Get the authorization services</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsAuthorizationApi.md#saveauthkeys"><strong>saveAuthKeys</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/authservice</td>
        <td>Save the authorization keys</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsAuthorizationApi.md#testexternaldatabaseconnection"><strong>testExternalDatabaseConnection</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/authservice/externaldb/test</td>
        <td>Test external database connection</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsBannersVisibilityApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsBannersVisibilityApi.md#gettenantbannersettings"><strong>getTenantBannerSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/banner</td>
        <td>Get the banners visibility</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsCommonSettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#closeadminhelper"><strong>closeAdminHelper</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/closeadminhelper</td>
        <td>Close the admin helper</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#completewizard"><strong>completeWizard</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/wizard/complete</td>
        <td>Complete the Wizard settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#configuredeeplink"><strong>configureDeepLink</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/deeplink</td>
        <td>Configure the deep link settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#deleteportalcolortheme"><strong>deletePortalColorTheme</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/colortheme</td>
        <td>Delete a color theme</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getdeeplinksettings"><strong>getDeepLinkSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/deeplink</td>
        <td>Get the deep link settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getpaymentsettings"><strong>getPaymentSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/payment</td>
        <td>Get the payment settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getportalcolortheme"><strong>getPortalColorTheme</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/colortheme</td>
        <td>Get a color theme</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getportalhostname"><strong>getPortalHostname</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/machine</td>
        <td>Get the portal hostname</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getportallogo"><strong>getPortalLogo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/logo</td>
        <td>Get a portal logo</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getportalsettings"><strong>getPortalSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings</td>
        <td>Get the portal settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getsocketsettings"><strong>getSocketSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/socket</td>
        <td>Get the socket settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#getsupportedcultures"><strong>getSupportedCultures</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/cultures</td>
        <td>Get supported languages</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#gettenantaiaccesssettings"><strong>getTenantAiAccessSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/ai-access</td>
        <td>Get the AI access settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#gettenantuserinvitationsettings"><strong>getTenantUserInvitationSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/invitationsettings</td>
        <td>Get the user invitation settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#gettimezones"><strong>getTimeZones</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/timezones</td>
        <td>Get time zones</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#savedefaultfolder"><strong>saveDefaultFolder</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/defaultfolder</td>
        <td>Set the default folder</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#savednssettings"><strong>saveDnsSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/dns</td>
        <td>Save the DNS settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#savemaildomainsettings"><strong>saveMailDomainSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/maildomainsettings</td>
        <td>Save the mail domain settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#saveportalcolortheme"><strong>savePortalColorTheme</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/colortheme</td>
        <td>Save a color theme</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#settenantaiaccesssettings"><strong>setTenantAiAccessSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/ai-access</td>
        <td>Set the AI access settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#updateemailactivationsettings"><strong>updateEmailActivationSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/emailactivation</td>
        <td>Update the email activation settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCommonSettingsApi.md#updateinvitationsettings"><strong>updateInvitationSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/invitationsettings</td>
        <td>Update the user invitation settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsCookiesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCookiesApi.md#getcookiesettings"><strong>getCookieSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/cookiesettings</td>
        <td>Get the cookie lifetime settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsCookiesApi.md#updatecookiesettings"><strong>updateCookieSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/cookiesettings</td>
        <td>Update the cookie lifetime settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsDocsCloudApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#calculatedevpack"><strong>calculateDevPack</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/docscloud/calculatedevpack</td>
        <td>Calculate the Docs Connect Dev Pack switch cost</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#createtenantquotareport"><strong>createTenantQuotaReport</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/docscloud/tenant/quota/report</td>
        <td>Start the Docs Connect quota report</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#gettenant"><strong>getTenant</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/docscloud/tenant</td>
        <td>Get the Docs Connect tenant</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#gettenantconfig"><strong>getTenantConfig</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/docscloud/tenant/config</td>
        <td>Get the Docs Connect tenant configuration</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#gettenantinfo"><strong>getTenantInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/docscloud/tenant/info</td>
        <td>Get the Docs Connect tenant information</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#gettenantquota"><strong>getTenantQuota</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/docscloud/tenant/quota</td>
        <td>Get the Docs Connect tenant quota</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#gettenantquotareport"><strong>getTenantQuotaReport</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/docscloud/tenant/quota/report</td>
        <td>Get the Docs Connect quota report status</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#gettenantusage"><strong>getTenantUsage</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/docscloud/tenant/usage</td>
        <td>Get the Docs Connect tenant usage</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#startdocscloudtrial"><strong>startDocsCloudTrial</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/docscloud/trial</td>
        <td>Start the Docs Connect trial</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#switchtodevpack"><strong>switchToDevPack</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/docscloud/switchtodevpack</td>
        <td>Switch Docs Connect to Docs Connect Dev Pack</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#terminatetenantquotareport"><strong>terminateTenantQuotaReport</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/docscloud/tenant/quota/report</td>
        <td>Terminate the Docs Connect quota report</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsDocsCloudApi.md#updatetenantconfig"><strong>updateTenantConfig</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/docscloud/tenant/config</td>
        <td>Update the Docs Connect tenant configuration</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsEncryptionApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsEncryptionApi.md#getstorageencryptionprogress"><strong>getStorageEncryptionProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/encryption/progress</td>
        <td>Get the storage encryption progress</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsEncryptionApi.md#getstorageencryptionsettings"><strong>getStorageEncryptionSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/encryption/settings</td>
        <td>Get the storage encryption settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsEncryptionApi.md#startstorageencryption"><strong>startStorageEncryption</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/encryption/start</td>
        <td>Start the storage encryption</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsGreetingSettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsGreetingSettingsApi.md#getgreetingsettings"><strong>getGreetingSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/greetingsettings</td>
        <td>Get greeting settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsGreetingSettingsApi.md#getisdefaultgreetingsettings"><strong>getIsDefaultGreetingSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/greetingsettings/isdefault</td>
        <td>Check the default greeting settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsGreetingSettingsApi.md#restoregreetingsettings"><strong>restoreGreetingSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/greetingsettings/restore</td>
        <td>Restore the greeting settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsGreetingSettingsApi.md#savegreetingsettings"><strong>saveGreetingSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/greetingsettings</td>
        <td>Save the greeting settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsIPRestrictionsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsIPRestrictionsApi.md#getiprestrictions"><strong>getIpRestrictions</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/iprestrictions</td>
        <td>Get IP restrictions</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsIPRestrictionsApi.md#readiprestrictionssettings"><strong>readIpRestrictionsSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/iprestrictions/settings</td>
        <td>Get IP restriction settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsIPRestrictionsApi.md#saveiprestrictions"><strong>saveIpRestrictions</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/iprestrictions</td>
        <td>Save IP restrictions</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsIPRestrictionsApi.md#updateiprestrictionssettings"><strong>updateIpRestrictionsSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/iprestrictions/settings</td>
        <td>Update IP restriction settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsLicenseApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsLicenseApi.md#acceptlicense"><strong>acceptLicense</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/license/accept</td>
        <td>Activate a license</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsLicenseApi.md#getislicenserequired"><strong>getIsLicenseRequired</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/license/required</td>
        <td>Check if a license is required</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsLicenseApi.md#refreshlicense"><strong>refreshLicense</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/license/refresh</td>
        <td>Refresh the license</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsLicenseApi.md#uploadlicense"><strong>uploadLicense</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/license</td>
        <td>Upload a license</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsLoginSettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsLoginSettingsApi.md#getloginsettings"><strong>getLoginSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/security/loginsettings</td>
        <td>Get login settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsLoginSettingsApi.md#setdefaultloginsettings"><strong>setDefaultLoginSettings</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/security/loginsettings</td>
        <td>Reset login settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsLoginSettingsApi.md#updateloginsettings"><strong>updateLoginSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/security/loginsettings</td>
        <td>Update login settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsMessagesApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsMessagesApi.md#enableadminmessagesettings"><strong>enableAdminMessageSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/messagesettings</td>
        <td>Enable or disable administrator messages</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsMessagesApi.md#sendadminmail"><strong>sendAdminMail</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/sendadmmail</td>
        <td>Send a message to the administrator</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsMessagesApi.md#sendjoininvitemail"><strong>sendJoinInviteMail</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/sendjoininvite</td>
        <td>Send an invitation email</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsNotificationsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsNotificationsApi.md#getnotificationchannels"><strong>getNotificationChannels</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/notification/channels</td>
        <td>Get notification channels</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsNotificationsApi.md#getnotificationsettings"><strong>getNotificationSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/notification/{type}</td>
        <td>Check notification availability</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsNotificationsApi.md#getroomsnotificationsettings"><strong>getRoomsNotificationSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/notification/rooms</td>
        <td>Get muted rooms</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsNotificationsApi.md#setnotificationsettings"><strong>setNotificationSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/notification</td>
        <td>Set notification status</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsNotificationsApi.md#setroomsnotificationstatus"><strong>setRoomsNotificationStatus</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/notification/rooms</td>
        <td>Mute or unmute a room</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsOwnerApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsOwnerApi.md#sendownerchangeinstructions"><strong>sendOwnerChangeInstructions</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/owner</td>
        <td>Start the portal owner change</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsOwnerApi.md#updateportalowner"><strong>updatePortalOwner</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/owner</td>
        <td>Confirm the portal owner change</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsQuotaApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsQuotaApi.md#getuserquotasettings"><strong>getUserQuotaSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/userquotasettings</td>
        <td>Get the user quota settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsQuotaApi.md#saveaiagentquotasettings"><strong>saveAiAgentQuotaSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/aiagentquotasettings</td>
        <td>Save the AI Agent quota settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsQuotaApi.md#saveroomquotasettings"><strong>saveRoomQuotaSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/roomquotasettings</td>
        <td>Save the room quota settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsQuotaApi.md#settenantquotasettings"><strong>setTenantQuotaSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/tenantquotasettings</td>
        <td>Save the tenant quota settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsRebrandingApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#deleteadditionalwhitelabelsettings"><strong>deleteAdditionalWhiteLabelSettings</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/rebranding/additional</td>
        <td>Delete the additional white label settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#deletecompanywhitelabelsettings"><strong>deleteCompanyWhiteLabelSettings</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/rebranding/company</td>
        <td>Delete the company white label settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getadditionalwhitelabelsettings"><strong>getAdditionalWhiteLabelSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/rebranding/additional</td>
        <td>Get the additional white label settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getcompanywhitelabelsettings"><strong>getCompanyWhiteLabelSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/rebranding/company</td>
        <td>Get the company white label settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getenablewhitelabel"><strong>getEnableWhitelabel</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/enablewhitelabel</td>
        <td>Check the white label availability</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getisdefaultwhitelabellogotext"><strong>getIsDefaultWhiteLabelLogoText</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/whitelabel/logotext/isdefault</td>
        <td>Check the default logo text</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getisdefaultwhitelabellogos"><strong>getIsDefaultWhiteLabelLogos</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/whitelabel/logos/isdefault</td>
        <td>Check the default white label logos</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getlicensordata"><strong>getLicensorData</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/companywhitelabel</td>
        <td>Get the licensor data</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getwhitelabellogotext"><strong>getWhiteLabelLogoText</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/whitelabel/logotext</td>
        <td>Get the white label logo text</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#getwhitelabellogos"><strong>getWhiteLabelLogos</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/whitelabel/logos</td>
        <td>Get the white label logos</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#restorewhitelabellogotext"><strong>restoreWhiteLabelLogoText</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/whitelabel/logotext/restore</td>
        <td>Restore the white label logo text</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#restorewhitelabellogos"><strong>restoreWhiteLabelLogos</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/whitelabel/logos/restore</td>
        <td>Restore the white label logos</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#saveadditionalwhitelabelsettings"><strong>saveAdditionalWhiteLabelSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/rebranding/additional</td>
        <td>Save the additional white label settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#savecompanywhitelabelsettings"><strong>saveCompanyWhiteLabelSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/rebranding/company</td>
        <td>Save the company white label settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#savewhitelabellogotext"><strong>saveWhiteLabelLogoText</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/whitelabel/logotext/save</td>
        <td>Save the white label logo text</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#savewhitelabelsettings"><strong>saveWhiteLabelSettings</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/whitelabel/logos/save</td>
        <td>Save the white label logos</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsRebrandingApi.md#savewhitelabelsettingsfromfiles"><strong>saveWhiteLabelSettingsFromFiles</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/whitelabel/logos/savefromfiles</td>
        <td>Save the logos from files</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsSSOApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSSOApi.md#getdefaultssosettingsv2"><strong>getDefaultSsoSettingsV2</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/ssov2/default</td>
        <td>Get the default SSO settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSSOApi.md#getssosettingsv2"><strong>getSsoSettingsV2</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/ssov2</td>
        <td>Get the SSO settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSSOApi.md#getssosettingsv2constants"><strong>getSsoSettingsV2Constants</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/ssov2/constants</td>
        <td>Get the SSO settings constants</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSSOApi.md#resetssosettingsv2"><strong>resetSsoSettingsV2</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/ssov2</td>
        <td>Reset the SSO settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSSOApi.md#savessosettingsv2"><strong>saveSsoSettingsV2</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/ssov2</td>
        <td>Save the SSO settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsSecurityApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#getenabledmodules"><strong>getEnabledModules</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/security/modules</td>
        <td>Get enabled modules</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#getisproductadministrator"><strong>getIsProductAdministrator</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/security/administrator</td>
        <td>Check product administrator</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#getpasswordsettings"><strong>getPasswordSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/security/password</td>
        <td>Get password settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#getproductadministrators"><strong>getProductAdministrators</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/security/administrator/{productId}</td>
        <td>Get product administrators</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#getwebitemsecurityinfo"><strong>getWebItemSecurityInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/security/{id}</td>
        <td>Check module availability</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#getwebitemsettingssecurityinfo"><strong>getWebItemSettingsSecurityInfo</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/security</td>
        <td>Get module access settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#setaccesstowebitems"><strong>setAccessToWebItems</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/security/access</td>
        <td>Set access to modules in bulk</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#setproductadministrator"><strong>setProductAdministrator</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/security/administrator</td>
        <td>Set product administrator</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#setwebitemsecurity"><strong>setWebItemSecurity</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/security</td>
        <td>Set module access</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsSecurityApi.md#updatepasswordsettings"><strong>updatePasswordSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/security/password</td>
        <td>Update password settings</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsStatisticsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStatisticsApi.md#getspaceusagestatistics"><strong>getSpaceUsageStatistics</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/statistics/spaceusage/{id}</td>
        <td>Get the space usage statistics</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsStorageApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#getallbackupstorages"><strong>getAllBackupStorages</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/storage/backup</td>
        <td>Get the backup storages</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#getallcdnstorages"><strong>getAllCdnStorages</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/storage/cdn</td>
        <td>Get the CDN storages</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#getallstorages"><strong>getAllStorages</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/storage</td>
        <td>Get the portal storages</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#getamazons3regions"><strong>getAmazonS3Regions</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/storage/s3/regions</td>
        <td>Get the Amazon S3 regions</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#getstorageprogress"><strong>getStorageProgress</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/storage/progress</td>
        <td>Get the storage migration progress</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#resetcdntodefault"><strong>resetCdnToDefault</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/storage/cdn</td>
        <td>Reset the CDN storage settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#resetstoragetodefault"><strong>resetStorageToDefault</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/storage</td>
        <td>Reset the storage settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#updatecdnstorage"><strong>updateCdnStorage</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/storage/cdn</td>
        <td>Update the CDN storage</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsStorageApi.md#updatestorage"><strong>updateStorage</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/storage</td>
        <td>Switch the portal storage</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsTFASettingsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#gettfaappcodes"><strong>getTfaAppCodes</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/tfaappcodes</td>
        <td>Get the TFA backup codes</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#gettfaconfirmdata"><strong>getTfaConfirmData</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/tfaapp/confirm</td>
        <td>Get TFA confirmation data</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#gettfasettings"><strong>getTfaSettings</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/tfaapp</td>
        <td>Get the TFA settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#tfaappgeneratesetupcode"><strong>tfaAppGenerateSetupCode</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/tfaapp/setup</td>
        <td>Generate the TFA setup code</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#tfavalidateauthcode"><strong>tfaValidateAuthCode</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/tfaapp/validate</td>
        <td>Validate the TFA code</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#unlinktfaapp"><strong>unlinkTfaApp</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/tfaappnewapp</td>
        <td>Unlink the TFA application</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#updatetfaappcodes"><strong>updateTfaAppCodes</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/tfaappnewcodes</td>
        <td>Regenerate the TFA backup codes</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#updatetfasettings"><strong>updateTfaSettings</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/tfaapp</td>
        <td>Update the TFA settings</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTFASettingsApi.md#updatetfasettingslink"><strong>updateTfaSettingsLink</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/tfaappwithlink</td>
        <td>Update TFA settings with a link</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsTelegramApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTelegramApi.md#checktelegram"><strong>checkTelegram</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/telegram/check</td>
        <td>Check the Telegram connection</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTelegramApi.md#linktelegram"><strong>linkTelegram</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/telegram/link</td>
        <td>Get the Telegram link</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsTelegramApi.md#unlinktelegram"><strong>unlinkTelegram</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/telegram/link</td>
        <td>Unlink Telegram</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsWebhooksApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#createwebhook"><strong>createWebhook</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/webhook</td>
        <td>Create a webhook</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#enablewebhook"><strong>enableWebhook</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/webhook/enable</td>
        <td>Switch a webhook on or off</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#gettenantwebhooks"><strong>getTenantWebhooks</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/webhook</td>
        <td>Get the portal webhooks</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#getwebhooktriggers"><strong>getWebhookTriggers</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/webhook/triggers</td>
        <td>Get the webhook triggers</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#getwebhookslogs"><strong>getWebhooksLogs</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/webhooks/log</td>
        <td>Get the webhook delivery log</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#removewebhook"><strong>removeWebhook</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/webhook/{id}</td>
        <td>Remove a webhook</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#retrywebhook"><strong>retryWebhook</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/webhook/{id}/retry</td>
        <td>Retry a webhook delivery</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#retrywebhooks"><strong>retryWebhooks</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/webhook/retry</td>
        <td>Retry webhook deliveries</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebhooksApi.md#updatewebhook"><strong>updateWebhook</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/webhook</td>
        <td>Update a webhook</td>
      </tr>
    <tr>
        <td colspan="3" style="text-align: center;"><strong>SettingsWebpluginsApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#addwebpluginfromfile"><strong>addWebPluginFromFile</strong></a></td>
        <td><strong>POST</strong> /api/2.0/settings/webplugins</td>
        <td>Add a web plugin</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#deletememberwebplugin"><strong>deleteMemberWebPlugin</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/personalwebplugins/plugins/{userId}/{name}</td>
        <td>Delete a member's web plugin</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#deletewebplugin"><strong>deleteWebPlugin</strong></a></td>
        <td><strong>DELETE</strong> /api/2.0/settings/webplugins/{name}</td>
        <td>Delete a web plugin</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#getmemberswebplugins"><strong>getMembersWebPlugins</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/personalwebplugins/plugins</td>
        <td>List members' web plugins</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#getwebplugin"><strong>getWebPlugin</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/webplugins/{name}</td>
        <td>Get a web plugin by name</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#getwebplugins"><strong>getWebPlugins</strong></a></td>
        <td><strong>GET</strong> /api/2.0/settings/webplugins</td>
        <td>Get web plugins</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#refreshwebplugin"><strong>refreshWebPlugin</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/webplugins/{name}/refresh</td>
        <td>Refresh a web plugin</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#setmemberwebplugin"><strong>setMemberWebPlugin</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/personalwebplugins/plugins/{userId}/{name}</td>
        <td>Switch a member's web plugin</td>
      </tr>
      <tr>
        <td><a href="docs/SettingsWebpluginsApi.md#updatewebplugin"><strong>updateWebPlugin</strong></a></td>
        <td><strong>PUT</strong> /api/2.0/settings/webplugins/{name}</td>
        <td>Update a web plugin</td>
      </tr>
    </tbody>
  </table>

</details>
<details>
  <summary>ThirdParty</summary>

  <table>
    <tbody>
      <tr>
        <th>Method</th>
        <th>HTTP request</th>
        <th>Description</th>
      </tr>
      <tr>
        <td colspan="3" style="text-align: center;"><strong>ThirdPartyApi</strong></td>
      </tr>
      <tr>
        <td><a href="docs/ThirdPartyApi.md#getthirdpartycode"><strong>getThirdPartyCode</strong></a></td>
        <td><strong>GET</strong> /api/2.0/thirdparty/{provider}</td>
        <td>Get provider consent URL</td>
      </tr>
    </tbody>
  </table>

</details>

## Documentation for Models

<details><summary>Models list</summary>

 - [\Models.AccessRequestKeyDto](docs/AccessRequestKeyDto.md)
 - [\Models.AccountEntryArrayWrapper](docs/AccountEntryArrayWrapper.md)
 - [\Models.AccountEntryDto](docs/AccountEntryDto.md)
 - [\Models.AccountInfoArrayWrapper](docs/AccountInfoArrayWrapper.md)
 - [\Models.AccountInfoDto](docs/AccountInfoDto.md)
 - [\Models.AccountLoginType](docs/AccountLoginType.md)
 - [\Models.AccountSearchArea](docs/AccountSearchArea.md)
 - [\Models.AceShortArrayWrapper](docs/AceShortArrayWrapper.md)
 - [\Models.AceShortDto](docs/AceShortDto.md)
 - [\Models.ActionLinkActionRequest](docs/ActionLinkActionRequest.md)
 - [\Models.ActionLinkRequest](docs/ActionLinkRequest.md)
 - [\Models.ActionType](docs/ActionType.md)
 - [\Models.ActiveConnectionsDto](docs/ActiveConnectionsDto.md)
 - [\Models.ActiveConnectionsItemDto](docs/ActiveConnectionsItemDto.md)
 - [\Models.ActiveConnectionsWrapper](docs/ActiveConnectionsWrapper.md)
 - [\Models.ActiveServiceArrayWrapper](docs/ActiveServiceArrayWrapper.md)
 - [\Models.ActiveServiceDto](docs/ActiveServiceDto.md)
 - [\Models.AdditionalResourcesDto](docs/AdditionalResourcesDto.md)
 - [\Models.AdditionalResourcesWrapper](docs/AdditionalResourcesWrapper.md)
 - [\Models.AdditionalWhiteLabelSettingsDto](docs/AdditionalWhiteLabelSettingsDto.md)
 - [\Models.AdditionalWhiteLabelSettingsRequestDto](docs/AdditionalWhiteLabelSettingsRequestDto.md)
 - [\Models.AdditionalWhiteLabelSettingsWrapper](docs/AdditionalWhiteLabelSettingsWrapper.md)
 - [\Models.AdminMessageBaseSettingsRequestDto](docs/AdminMessageBaseSettingsRequestDto.md)
 - [\Models.AdminMessageSettingsRequestDto](docs/AdminMessageSettingsRequestDto.md)
 - [\Models.AiActionArgs](docs/AiActionArgs.md)
 - [\Models.AiActionArgsPrompt](docs/AiActionArgsPrompt.md)
 - [\Models.AiActionType](docs/AiActionType.md)
 - [\Models.AiApproveToolCallRequest](docs/AiApproveToolCallRequest.md)
 - [\Models.AiAssignmentMutationResult](docs/AiAssignmentMutationResult.md)
 - [\Models.AiAssignmentsAssignRequest](docs/AiAssignmentsAssignRequest.md)
 - [\Models.AiAssignmentsCascadeProfileDeleteRequest](docs/AiAssignmentsCascadeProfileDeleteRequest.md)
 - [\Models.AiAssignmentsExpanded](docs/AiAssignmentsExpanded.md)
 - [\Models.AiAssignmentsGetAllAssignments200Response](docs/AiAssignmentsGetAllAssignments200Response.md)
 - [\Models.AiAttachment](docs/AiAttachment.md)
 - [\Models.AiAttachmentFormKeysInner](docs/AiAttachmentFormKeysInner.md)
 - [\Models.AiAttachmentsLinkToMessageRequest](docs/AiAttachmentsLinkToMessageRequest.md)
 - [\Models.AiAttachmentsSaveFileRequest](docs/AiAttachmentsSaveFileRequest.md)
 - [\Models.AiAttachmentsSaveFileRequestInput](docs/AiAttachmentsSaveFileRequestInput.md)
 - [\Models.AiAttachmentsSaveFilesManyRequest](docs/AiAttachmentsSaveFilesManyRequest.md)
 - [\Models.AiBuiltinProviderType](docs/AiBuiltinProviderType.md)
 - [\Models.AiBulkAssignmentResult](docs/AiBulkAssignmentResult.md)
 - [\Models.AiBulkAssignmentResultErrorsInner](docs/AiBulkAssignmentResultErrorsInner.md)
 - [\Models.AiByokKey](docs/AiByokKey.md)
 - [\Models.AiByokKeyInput](docs/AiByokKeyInput.md)
 - [\Models.AiByokModel](docs/AiByokModel.md)
 - [\Models.AiByokProvider](docs/AiByokProvider.md)
 - [\Models.AiChatErrorPayload](docs/AiChatErrorPayload.md)
 - [\Models.AiChatEvent](docs/AiChatEvent.md)
 - [\Models.AiChatPriceDto](docs/AiChatPriceDto.md)
 - [\Models.AiChatToolPermissionMode](docs/AiChatToolPermissionMode.md)
 - [\Models.AiChatToolPrefsScope](docs/AiChatToolPrefsScope.md)
 - [\Models.AiConfigDto](docs/AiConfigDto.md)
 - [\Models.AiContextFolder](docs/AiContextFolder.md)
 - [\Models.AiContextRoom](docs/AiContextRoom.md)
 - [\Models.AiContextRoomKind](docs/AiContextRoomKind.md)
 - [\Models.AiContextRoomRef](docs/AiContextRoomRef.md)
 - [\Models.AiCreateProfileInput](docs/AiCreateProfileInput.md)
 - [\Models.AiCreatePromptInput](docs/AiCreatePromptInput.md)
 - [\Models.AiDocspaceProfile](docs/AiDocspaceProfile.md)
 - [\Models.AiEditorToolsCall200Response](docs/AiEditorToolsCall200Response.md)
 - [\Models.AiEditorToolsCallRequest](docs/AiEditorToolsCallRequest.md)
 - [\Models.AiEditorToolsCallRequestKnowledgeRoomIdsInner](docs/AiEditorToolsCallRequestKnowledgeRoomIdsInner.md)
 - [\Models.AiEditorToolsList200Response](docs/AiEditorToolsList200Response.md)
 - [\Models.AiEditorToolsList200ResponseToolsInner](docs/AiEditorToolsList200ResponseToolsInner.md)
 - [\Models.AiEmbeddingPriceDto](docs/AiEmbeddingPriceDto.md)
 - [\Models.AiEmbeddingProviderType](docs/AiEmbeddingProviderType.md)
 - [\Models.AiEntryMetadata](docs/AiEntryMetadata.md)
 - [\Models.AiEntryMetadataCustomFieldsInner](docs/AiEntryMetadataCustomFieldsInner.md)
 - [\Models.AiEntryMetadataField](docs/AiEntryMetadataField.md)
 - [\Models.AiEntryMetadataFieldOptionsInner](docs/AiEntryMetadataFieldOptionsInner.md)
 - [\Models.AiEntryMetadataTemplatesInner](docs/AiEntryMetadataTemplatesInner.md)
 - [\Models.AiEntryPricingDtoAiChatPriceDto](docs/AiEntryPricingDtoAiChatPriceDto.md)
 - [\Models.AiEntryPricingDtoAiEmbeddingPriceDto](docs/AiEntryPricingDtoAiEmbeddingPriceDto.md)
 - [\Models.AiEntryPricingDtoAiImagePriceDto](docs/AiEntryPricingDtoAiImagePriceDto.md)
 - [\Models.AiEntryPricingDtoDecimal](docs/AiEntryPricingDtoDecimal.md)
 - [\Models.AiErrorCode](docs/AiErrorCode.md)
 - [\Models.AiErrorData](docs/AiErrorData.md)
 - [\Models.AiErrorResponse](docs/AiErrorResponse.md)
 - [\Models.AiExportTextToDocx202Response](docs/AiExportTextToDocx202Response.md)
 - [\Models.AiExportTextToDocxRequest](docs/AiExportTextToDocxRequest.md)
 - [\Models.AiExportTextToDocxRequestFolderId](docs/AiExportTextToDocxRequestFolderId.md)
 - [\Models.AiFolderContextRef](docs/AiFolderContextRef.md)
 - [\Models.AiFolderMutationResult](docs/AiFolderMutationResult.md)
 - [\Models.AiImagePriceDto](docs/AiImagePriceDto.md)
 - [\Models.AiImportError](docs/AiImportError.md)
 - [\Models.AiImportMode](docs/AiImportMode.md)
 - [\Models.AiImportResult](docs/AiImportResult.md)
 - [\Models.AiImportResultImported](docs/AiImportResultImported.md)
 - [\Models.AiKnowledgeRoomRef](docs/AiKnowledgeRoomRef.md)
 - [\Models.AiMCPItem](docs/AiMCPItem.md)
 - [\Models.AiMetaFill200Response](docs/AiMetaFill200Response.md)
 - [\Models.AiMetaFill200ResponseFilledInner](docs/AiMetaFill200ResponseFilledInner.md)
 - [\Models.AiMetaFill200ResponseFilledInnerValue](docs/AiMetaFill200ResponseFilledInnerValue.md)
 - [\Models.AiMetaFill200ResponseSourcesInner](docs/AiMetaFill200ResponseSourcesInner.md)
 - [\Models.AiMetaFill200ResponseUnresolvedInner](docs/AiMetaFill200ResponseUnresolvedInner.md)
 - [\Models.AiMetaFillRequest](docs/AiMetaFillRequest.md)
 - [\Models.AiMetaGenerate200Response](docs/AiMetaGenerate200Response.md)
 - [\Models.AiMetaGenerate200ResponseFieldsInner](docs/AiMetaGenerate200ResponseFieldsInner.md)
 - [\Models.AiMetaGenerate200ResponseSkippedInner](docs/AiMetaGenerate200ResponseSkippedInner.md)
 - [\Models.AiMetaGenerate200ResponseSourcesInner](docs/AiMetaGenerate200ResponseSourcesInner.md)
 - [\Models.AiMetaGenerate402Response](docs/AiMetaGenerate402Response.md)
 - [\Models.AiMetaGenerate422Response](docs/AiMetaGenerate422Response.md)
 - [\Models.AiMetaGenerate422ResponseAnyOf](docs/AiMetaGenerate422ResponseAnyOf.md)
 - [\Models.AiMetaGenerate422ResponseAnyOfSkippedInner](docs/AiMetaGenerate422ResponseAnyOfSkippedInner.md)
 - [\Models.AiMetaGenerate502Response](docs/AiMetaGenerate502Response.md)
 - [\Models.AiMetaGenerateRequest](docs/AiMetaGenerateRequest.md)
 - [\Models.AiMetaGenerateRequestId](docs/AiMetaGenerateRequestId.md)
 - [\Models.AiMetadataValue](docs/AiMetadataValue.md)
 - [\Models.AiModel](docs/AiModel.md)
 - [\Models.AiOpenAIChatCompletionChunk](docs/AiOpenAIChatCompletionChunk.md)
 - [\Models.AiOpenAIChoiceDelta](docs/AiOpenAIChoiceDelta.md)
 - [\Models.AiOpenAIChunkChoice](docs/AiOpenAIChunkChoice.md)
 - [\Models.AiOpenAIFinishReason](docs/AiOpenAIFinishReason.md)
 - [\Models.AiOpenAIStreamChunk](docs/AiOpenAIStreamChunk.md)
 - [\Models.AiOpenAIStreamError](docs/AiOpenAIStreamError.md)
 - [\Models.AiOpenAIStreamErrorError](docs/AiOpenAIStreamErrorError.md)
 - [\Models.AiOpenAIToolCallDelta](docs/AiOpenAIToolCallDelta.md)
 - [\Models.AiOpenAIToolCallDeltaFunction](docs/AiOpenAIToolCallDeltaFunction.md)
 - [\Models.AiOpenOrCreateResult](docs/AiOpenOrCreateResult.md)
 - [\Models.AiOpenaiChatCompletions400Response](docs/AiOpenaiChatCompletions400Response.md)
 - [\Models.AiOpenaiChatCompletions400ResponseError](docs/AiOpenaiChatCompletions400ResponseError.md)
 - [\Models.AiOpenaiImagesGenerations403Response](docs/AiOpenaiImagesGenerations403Response.md)
 - [\Models.AiOpenaiImagesGenerations403ResponseError](docs/AiOpenaiImagesGenerations403ResponseError.md)
 - [\Models.AiPreferencesSetDeepModeRequest](docs/AiPreferencesSetDeepModeRequest.md)
 - [\Models.AiPreferencesSetReasoningLevelRequest](docs/AiPreferencesSetReasoningLevelRequest.md)
 - [\Models.AiPreferencesSetToolPermissionModeRequest](docs/AiPreferencesSetToolPermissionModeRequest.md)
 - [\Models.AiPriceCurrencyDto](docs/AiPriceCurrencyDto.md)
 - [\Models.AiPricesDto](docs/AiPricesDto.md)
 - [\Models.AiPricesWrapper](docs/AiPricesWrapper.md)
 - [\Models.AiProfile](docs/AiProfile.md)
 - [\Models.AiProfileMutationResult](docs/AiProfileMutationResult.md)
 - [\Models.AiProfilesCreate400Response](docs/AiProfilesCreate400Response.md)
 - [\Models.AiProfilesGetById200Response](docs/AiProfilesGetById200Response.md)
 - [\Models.AiProfilesListProviderModels400Response](docs/AiProfilesListProviderModels400Response.md)
 - [\Models.AiProfilesListProviderModels400ResponseAnyOf](docs/AiProfilesListProviderModels400ResponseAnyOf.md)
 - [\Models.AiProfilesListProviderModelsRequest](docs/AiProfilesListProviderModelsRequest.md)
 - [\Models.AiProfilesTestConnection200Response](docs/AiProfilesTestConnection200Response.md)
 - [\Models.AiProfilesTestConnection200ResponseAnyOf](docs/AiProfilesTestConnection200ResponseAnyOf.md)
 - [\Models.AiProjectModelDto](docs/AiProjectModelDto.md)
 - [\Models.AiProjectModelWrapper](docs/AiProjectModelWrapper.md)
 - [\Models.AiProjectSourceDto](docs/AiProjectSourceDto.md)
 - [\Models.AiProjectSourcesDto](docs/AiProjectSourcesDto.md)
 - [\Models.AiProjectSourcesWrapper](docs/AiProjectSourcesWrapper.md)
 - [\Models.AiPrompt](docs/AiPrompt.md)
 - [\Models.AiPromptBundle](docs/AiPromptBundle.md)
 - [\Models.AiPromptFolder](docs/AiPromptFolder.md)
 - [\Models.AiPromptMutationResult](docs/AiPromptMutationResult.md)
 - [\Models.AiPromptsCreate400Response](docs/AiPromptsCreate400Response.md)
 - [\Models.AiPromptsCreateFolder400Response](docs/AiPromptsCreateFolder400Response.md)
 - [\Models.AiPromptsImportBundle400Response](docs/AiPromptsImportBundle400Response.md)
 - [\Models.AiPromptsImportBundleRequest](docs/AiPromptsImportBundleRequest.md)
 - [\Models.AiPromptsImportBundleRequestOptions](docs/AiPromptsImportBundleRequestOptions.md)
 - [\Models.AiPromptsMoveRequest](docs/AiPromptsMoveRequest.md)
 - [\Models.AiPromptsRenameFolderRequest](docs/AiPromptsRenameFolderRequest.md)
 - [\Models.AiPromptsUpdateRequest](docs/AiPromptsUpdateRequest.md)
 - [\Models.AiPromptsUpdateRequestUpdates](docs/AiPromptsUpdateRequestUpdates.md)
 - [\Models.AiProvider](docs/AiProvider.md)
 - [\Models.AiProviderType](docs/AiProviderType.md)
 - [\Models.AiQueueMessages200Response](docs/AiQueueMessages200Response.md)
 - [\Models.AiQueueMessagesRequest](docs/AiQueueMessagesRequest.md)
 - [\Models.AiQueueMessagesRequestMessagesInner](docs/AiQueueMessagesRequestMessagesInner.md)
 - [\Models.AiReasoningDepth](docs/AiReasoningDepth.md)
 - [\Models.AiReasoningLevel](docs/AiReasoningLevel.md)
 - [\Models.AiReasoningSupport](docs/AiReasoningSupport.md)
 - [\Models.AiRegenerateStreamRequest](docs/AiRegenerateStreamRequest.md)
 - [\Models.AiResolvedAssignment](docs/AiResolvedAssignment.md)
 - [\Models.AiRoomProjectArrayWrapper](docs/AiRoomProjectArrayWrapper.md)
 - [\Models.AiRoomProjectDto](docs/AiRoomProjectDto.md)
 - [\Models.AiRoomSkill](docs/AiRoomSkill.md)
 - [\Models.AiSend409Response](docs/AiSend409Response.md)
 - [\Models.AiSendCustomRequest](docs/AiSendCustomRequest.md)
 - [\Models.AiSendRequest](docs/AiSendRequest.md)
 - [\Models.AiSendStreamBody](docs/AiSendStreamBody.md)
 - [\Models.AiSendWithStream200Response](docs/AiSendWithStream200Response.md)
 - [\Models.AiSettingsDto](docs/AiSettingsDto.md)
 - [\Models.AiSettingsGetDocumentAgent200Response](docs/AiSettingsGetDocumentAgent200Response.md)
 - [\Models.AiSettingsGetPluginAgent200Response](docs/AiSettingsGetPluginAgent200Response.md)
 - [\Models.AiSettingsSetDocumentAgent200Response](docs/AiSettingsSetDocumentAgent200Response.md)
 - [\Models.AiSettingsWrapper](docs/AiSettingsWrapper.md)
 - [\Models.AiSkillDto](docs/AiSkillDto.md)
 - [\Models.AiSkillsCreate200Response](docs/AiSkillsCreate200Response.md)
 - [\Models.AiSkillsCreateRequest](docs/AiSkillsCreateRequest.md)
 - [\Models.AiSkillsCreateRequestDestId](docs/AiSkillsCreateRequestDestId.md)
 - [\Models.AiSkillsDto](docs/AiSkillsDto.md)
 - [\Models.AiSkillsGenerate200Response](docs/AiSkillsGenerate200Response.md)
 - [\Models.AiSkillsGenerateRequest](docs/AiSkillsGenerateRequest.md)
 - [\Models.AiSkillsGenerateRequestDestId](docs/AiSkillsGenerateRequestDestId.md)
 - [\Models.AiSkillsRoomDto](docs/AiSkillsRoomDto.md)
 - [\Models.AiSkillsWrapper](docs/AiSkillsWrapper.md)
 - [\Models.AiStreamErrorEvent](docs/AiStreamErrorEvent.md)
 - [\Models.AiSuccessResponse](docs/AiSuccessResponse.md)
 - [\Models.AiSuggestedQuestion](docs/AiSuggestedQuestion.md)
 - [\Models.AiSuggestedQuestionsResult](docs/AiSuggestedQuestionsResult.md)
 - [\Models.AiSummaryDto](docs/AiSummaryDto.md)
 - [\Models.AiSummaryModelDto](docs/AiSummaryModelDto.md)
 - [\Models.AiSummaryRoomDto](docs/AiSummaryRoomDto.md)
 - [\Models.AiTemplatesInstall200Response](docs/AiTemplatesInstall200Response.md)
 - [\Models.AiTemplatesInstall200ResponseSkillSetsInner](docs/AiTemplatesInstall200ResponseSkillSetsInner.md)
 - [\Models.AiTemplatesInstall400Response](docs/AiTemplatesInstall400Response.md)
 - [\Models.AiTemplatesInstall400ResponseAnyOf](docs/AiTemplatesInstall400ResponseAnyOf.md)
 - [\Models.AiTemplatesInstall400ResponseAnyOfAgent](docs/AiTemplatesInstall400ResponseAnyOfAgent.md)
 - [\Models.AiTemplatesInstall400ResponseAnyOfSkillSetsInner](docs/AiTemplatesInstall400ResponseAnyOfSkillSetsInner.md)
 - [\Models.AiTemplatesInstall400ResponseAnyOfUnconfirmed](docs/AiTemplatesInstall400ResponseAnyOfUnconfirmed.md)
 - [\Models.AiTemplatesInstallRequest](docs/AiTemplatesInstallRequest.md)
 - [\Models.AiTemplatesList200Response](docs/AiTemplatesList200Response.md)
 - [\Models.AiTemplatesList200ResponseAgentsInner](docs/AiTemplatesList200ResponseAgentsInner.md)
 - [\Models.AiTemplatesList200ResponseSkillSetsInner](docs/AiTemplatesList200ResponseSkillSetsInner.md)
 - [\Models.AiThread](docs/AiThread.md)
 - [\Models.AiThreadMessageLike](docs/AiThreadMessageLike.md)
 - [\Models.AiThreadMessageLikeContent](docs/AiThreadMessageLikeContent.md)
 - [\Models.AiThreadMessageLikeContentAnyOfInner](docs/AiThreadMessageLikeContentAnyOfInner.md)
 - [\Models.AiThreadMessageLikeContentAnyOfInnerAudio](docs/AiThreadMessageLikeContentAnyOfInnerAudio.md)
 - [\Models.AiThreadMessageLikeContentAnyOfInnerInterrupt](docs/AiThreadMessageLikeContentAnyOfInnerInterrupt.md)
 - [\Models.AiThreadMessageLikeStatus](docs/AiThreadMessageLikeStatus.md)
 - [\Models.AiThreadsAppendUserMessage200Response](docs/AiThreadsAppendUserMessage200Response.md)
 - [\Models.AiThreadsAppendUserMessageRequest](docs/AiThreadsAppendUserMessageRequest.md)
 - [\Models.AiThreadsCreateRequest](docs/AiThreadsCreateRequest.md)
 - [\Models.AiThreadsOpenOrCreateRequest](docs/AiThreadsOpenOrCreateRequest.md)
 - [\Models.AiThreadsOpenOrCreateRequestEntityMeta](docs/AiThreadsOpenOrCreateRequestEntityMeta.md)
 - [\Models.AiThreadsRegenerateTitle200Response](docs/AiThreadsRegenerateTitle200Response.md)
 - [\Models.AiThreadsRegenerateTitleRequest](docs/AiThreadsRegenerateTitleRequest.md)
 - [\Models.AiThreadsRenameRequest](docs/AiThreadsRenameRequest.md)
 - [\Models.AiThreadsTouchRequest](docs/AiThreadsTouchRequest.md)
 - [\Models.AiThreadsUpdateMessageRequest](docs/AiThreadsUpdateMessageRequest.md)
 - [\Models.AiToolAnnotations](docs/AiToolAnnotations.md)
 - [\Models.AiToolCallData](docs/AiToolCallData.md)
 - [\Models.AiToolPermissionMode](docs/AiToolPermissionMode.md)
 - [\Models.AiToolPermissionModeDto](docs/AiToolPermissionModeDto.md)
 - [\Models.AiToolPermissionModeWrapper](docs/AiToolPermissionModeWrapper.md)
 - [\Models.AiToolsAddCustomServerRequest](docs/AiToolsAddCustomServerRequest.md)
 - [\Models.AiToolsBulkResult](docs/AiToolsBulkResult.md)
 - [\Models.AiToolsBulkResultErrorsInner](docs/AiToolsBulkResultErrorsInner.md)
 - [\Models.AiToolsListSystemTools200Response](docs/AiToolsListSystemTools200Response.md)
 - [\Models.AiToolsMutationResult](docs/AiToolsMutationResult.md)
 - [\Models.AiToolsRemoveCustomServerRequest](docs/AiToolsRemoveCustomServerRequest.md)
 - [\Models.AiToolsReplaceAllCustomServersRequest](docs/AiToolsReplaceAllCustomServersRequest.md)
 - [\Models.AiToolsSetAllowAlwaysRequest](docs/AiToolsSetAllowAlwaysRequest.md)
 - [\Models.AiToolsSetDisabledRequest](docs/AiToolsSetDisabledRequest.md)
 - [\Models.AiToolsUpdateCustomServerRequest](docs/AiToolsUpdateCustomServerRequest.md)
 - [\Models.AiUserSettingsDto](docs/AiUserSettingsDto.md)
 - [\Models.AiUserSettingsWrapper](docs/AiUserSettingsWrapper.md)
 - [\Models.AiVectorizationSettingsDto](docs/AiVectorizationSettingsDto.md)
 - [\Models.AiVectorizationSettingsWrapper](docs/AiVectorizationSettingsWrapper.md)
 - [\Models.AiVectorizationStartTask200Response](docs/AiVectorizationStartTask200Response.md)
 - [\Models.AiVectorizationStartTaskRequest](docs/AiVectorizationStartTaskRequest.md)
 - [\Models.AiWebSearchConfig](docs/AiWebSearchConfig.md)
 - [\Models.AiWebSearchConfigure400Response](docs/AiWebSearchConfigure400Response.md)
 - [\Models.AiWebSearchConfigureRequest](docs/AiWebSearchConfigureRequest.md)
 - [\Models.AiWebSearchMutationResult](docs/AiWebSearchMutationResult.md)
 - [\Models.AiWebSearchSetActiveConfigRequest](docs/AiWebSearchSetActiveConfigRequest.md)
 - [\Models.AiWebSearchTestConnection200Response](docs/AiWebSearchTestConnection200Response.md)
 - [\Models.AiWebSearchTestConnection200ResponseAnyOf](docs/AiWebSearchTestConnection200ResponseAnyOf.md)
 - [\Models.AmazonS3RegionArrayWrapper](docs/AmazonS3RegionArrayWrapper.md)
 - [\Models.AmazonS3RegionDto](docs/AmazonS3RegionDto.md)
 - [\Models.AnonymousConfigDto](docs/AnonymousConfigDto.md)
 - [\Models.ApiDateTime](docs/ApiDateTime.md)
 - [\Models.ApiKeyResponseArrayWrapper](docs/ApiKeyResponseArrayWrapper.md)
 - [\Models.ApiKeyResponseDto](docs/ApiKeyResponseDto.md)
 - [\Models.ApiKeyResponseWrapper](docs/ApiKeyResponseWrapper.md)
 - [\Models.AppArrayWrapper](docs/AppArrayWrapper.md)
 - [\Models.AppDto](docs/AppDto.md)
 - [\Models.AppWrapper](docs/AppWrapper.md)
 - [\Models.ApplyFilterOption](docs/ApplyFilterOption.md)
 - [\Models.ApplyPromoCodeRequestDto](docs/ApplyPromoCodeRequestDto.md)
 - [\Models.ArchiveRoomRequest](docs/ArchiveRoomRequest.md)
 - [\Models.ArrayArrayWrapper](docs/ArrayArrayWrapper.md)
 - [\Models.AssignMetadataTemplates](docs/AssignMetadataTemplates.md)
 - [\Models.AuditEventArrayWrapper](docs/AuditEventArrayWrapper.md)
 - [\Models.AuditEventDto](docs/AuditEventDto.md)
 - [\Models.AuditReportFormat](docs/AuditReportFormat.md)
 - [\Models.AuditTrailActionDto](docs/AuditTrailActionDto.md)
 - [\Models.AuditTrailModuleDto](docs/AuditTrailModuleDto.md)
 - [\Models.AuditTrailProductArrayWrapper](docs/AuditTrailProductArrayWrapper.md)
 - [\Models.AuditTrailProductDto](docs/AuditTrailProductDto.md)
 - [\Models.AuditTrailTypesDto](docs/AuditTrailTypesDto.md)
 - [\Models.AuditTrailTypesWrapper](docs/AuditTrailTypesWrapper.md)
 - [\Models.AuthKeyDto](docs/AuthKeyDto.md)
 - [\Models.AuthKeyRequest](docs/AuthKeyRequest.md)
 - [\Models.AuthRequestDto](docs/AuthRequestDto.md)
 - [\Models.AuthServiceArrayWrapper](docs/AuthServiceArrayWrapper.md)
 - [\Models.AuthServiceDto](docs/AuthServiceDto.md)
 - [\Models.AuthWithCodeRequestDto](docs/AuthWithCodeRequestDto.md)
 - [\Models.AuthenticationTokenDto](docs/AuthenticationTokenDto.md)
 - [\Models.AuthenticationTokenWrapper](docs/AuthenticationTokenWrapper.md)
 - [\Models.AutoCleanUpDataDto](docs/AutoCleanUpDataDto.md)
 - [\Models.AutoCleanUpDataWrapper](docs/AutoCleanUpDataWrapper.md)
 - [\Models.AutoCleanupRequestDto](docs/AutoCleanupRequestDto.md)
 - [\Models.BackupCronRequest](docs/BackupCronRequest.md)
 - [\Models.BackupHistoryRecordArrayWrapper](docs/BackupHistoryRecordArrayWrapper.md)
 - [\Models.BackupHistoryRecordDto](docs/BackupHistoryRecordDto.md)
 - [\Models.BackupPeriod](docs/BackupPeriod.md)
 - [\Models.BackupProgressDto](docs/BackupProgressDto.md)
 - [\Models.BackupProgressEnum](docs/BackupProgressEnum.md)
 - [\Models.BackupProgressWrapper](docs/BackupProgressWrapper.md)
 - [\Models.BackupServiceStateDto](docs/BackupServiceStateDto.md)
 - [\Models.BackupServiceStateWrapper](docs/BackupServiceStateWrapper.md)
 - [\Models.BackupStorageType](docs/BackupStorageType.md)
 - [\Models.BackupsCountResultDto](docs/BackupsCountResultDto.md)
 - [\Models.BackupsCountResultWrapper](docs/BackupsCountResultWrapper.md)
 - [\Models.BalanceDto](docs/BalanceDto.md)
 - [\Models.BalanceWrapper](docs/BalanceWrapper.md)
 - [\Models.BaseBatchRequestDto](docs/BaseBatchRequestDto.md)
 - [\Models.BaseBatchRequestDtoAllOfFileIds](docs/BaseBatchRequestDtoAllOfFileIds.md)
 - [\Models.BaseBatchRequestDtoAllOfFolderIds](docs/BaseBatchRequestDtoAllOfFolderIds.md)
 - [\Models.BatchRequestDto](docs/BatchRequestDto.md)
 - [\Models.BatchRequestDtoAllOfDestFolderId](docs/BatchRequestDtoAllOfDestFolderId.md)
 - [\Models.BatchRequestDtoAllOfFileIds](docs/BatchRequestDtoAllOfFileIds.md)
 - [\Models.BatchRequestDtoAllOfFolderIds](docs/BatchRequestDtoAllOfFolderIds.md)
 - [\Models.BatchTagsRequestDto](docs/BatchTagsRequestDto.md)
 - [\Models.BooleanWrapper](docs/BooleanWrapper.md)
 - [\Models.CapabilitiesDto](docs/CapabilitiesDto.md)
 - [\Models.CapabilitiesWrapper](docs/CapabilitiesWrapper.md)
 - [\Models.ChangeClientActivationRequest](docs/ChangeClientActivationRequest.md)
 - [\Models.ChangeEmailRequest](docs/ChangeEmailRequest.md)
 - [\Models.ChangeHistoryRequest](docs/ChangeHistoryRequest.md)
 - [\Models.ChangeOwnerRequestDto](docs/ChangeOwnerRequestDto.md)
 - [\Models.ChangePasswordRequest](docs/ChangePasswordRequest.md)
 - [\Models.ChangeWalletServiceStateRequestDto](docs/ChangeWalletServiceStateRequestDto.md)
 - [\Models.ChatSettings](docs/ChatSettings.md)
 - [\Models.ChatSettingsDto](docs/ChatSettingsDto.md)
 - [\Models.CheckConfirmRequestDto](docs/CheckConfirmRequestDto.md)
 - [\Models.CheckConversionRequestDto](docs/CheckConversionRequestDto.md)
 - [\Models.CheckDestFolderDto](docs/CheckDestFolderDto.md)
 - [\Models.CheckDestFolderResult](docs/CheckDestFolderResult.md)
 - [\Models.CheckDestFolderWrapper](docs/CheckDestFolderWrapper.md)
 - [\Models.CheckDocServiceUrlRequestDto](docs/CheckDocServiceUrlRequestDto.md)
 - [\Models.CheckFillFormDraftRequest](docs/CheckFillFormDraftRequest.md)
 - [\Models.CheckUploadRequest](docs/CheckUploadRequest.md)
 - [\Models.ChunkedUploadSessionDto](docs/ChunkedUploadSessionDto.md)
 - [\Models.ChunkedUploadSessionResultDto](docs/ChunkedUploadSessionResultDto.md)
 - [\Models.ChunkedUploadSessionResultWrapper](docs/ChunkedUploadSessionResultWrapper.md)
 - [\Models.ChunkedUploadSessionWrapper](docs/ChunkedUploadSessionWrapper.md)
 - [\Models.ClientInfoResponse](docs/ClientInfoResponse.md)
 - [\Models.ClientResponse](docs/ClientResponse.md)
 - [\Models.ClientSecretResponse](docs/ClientSecretResponse.md)
 - [\Models.CoEditingConfigDto](docs/CoEditingConfigDto.md)
 - [\Models.CoEditingConfigMode](docs/CoEditingConfigMode.md)
 - [\Models.ColorThemeColorsDto](docs/ColorThemeColorsDto.md)
 - [\Models.ColorThemeColorsRequestDto](docs/ColorThemeColorsRequestDto.md)
 - [\Models.CompanyWhiteLabelSettingsDto](docs/CompanyWhiteLabelSettingsDto.md)
 - [\Models.CompanyWhiteLabelSettingsRequestDto](docs/CompanyWhiteLabelSettingsRequestDto.md)
 - [\Models.CompanyWhiteLabelSettingsWrapper](docs/CompanyWhiteLabelSettingsWrapper.md)
 - [\Models.ConfigurationDto](docs/ConfigurationDto.md)
 - [\Models.ConfigurationWrapper](docs/ConfigurationWrapper.md)
 - [\Models.ConfirmData](docs/ConfirmData.md)
 - [\Models.ConfirmDto](docs/ConfirmDto.md)
 - [\Models.ConfirmType](docs/ConfirmType.md)
 - [\Models.ConfirmWrapper](docs/ConfirmWrapper.md)
 - [\Models.ConnectionTestResultDto](docs/ConnectionTestResultDto.md)
 - [\Models.ConnectionTestResultWrapper](docs/ConnectionTestResultWrapper.md)
 - [\Models.Contact](docs/Contact.md)
 - [\Models.ConversationResultArrayWrapper](docs/ConversationResultArrayWrapper.md)
 - [\Models.ConversationResultDto](docs/ConversationResultDto.md)
 - [\Models.ConvertDocumentLayoutRequest](docs/ConvertDocumentLayoutRequest.md)
 - [\Models.ConvertDocumentRendererRequest](docs/ConvertDocumentRendererRequest.md)
 - [\Models.ConvertFileRequestDto](docs/ConvertFileRequestDto.md)
 - [\Models.ConvertPdfRequest](docs/ConvertPdfRequest.md)
 - [\Models.ConvertSpreadsheetLayoutRequest](docs/ConvertSpreadsheetLayoutRequest.md)
 - [\Models.ConvertSpreadsheetMarginsRequest](docs/ConvertSpreadsheetMarginsRequest.md)
 - [\Models.ConvertSpreadsheetPageSizeRequest](docs/ConvertSpreadsheetPageSizeRequest.md)
 - [\Models.ConvertThumbnailRequest](docs/ConvertThumbnailRequest.md)
 - [\Models.CookieSettingsDto](docs/CookieSettingsDto.md)
 - [\Models.CookieSettingsRequestDto](docs/CookieSettingsRequestDto.md)
 - [\Models.CookieSettingsWrapper](docs/CookieSettingsWrapper.md)
 - [\Models.CopyAsRequest](docs/CopyAsRequest.md)
 - [\Models.CopyAsRequestDestFolderId](docs/CopyAsRequestDestFolderId.md)
 - [\Models.CoverRequestDto](docs/CoverRequestDto.md)
 - [\Models.CoversResultArrayWrapper](docs/CoversResultArrayWrapper.md)
 - [\Models.CoversResultDto](docs/CoversResultDto.md)
 - [\Models.CreateApiKeyRequestDto](docs/CreateApiKeyRequestDto.md)
 - [\Models.CreateBackupScheduleRequestDto](docs/CreateBackupScheduleRequestDto.md)
 - [\Models.CreateClientRequest](docs/CreateClientRequest.md)
 - [\Models.CreateFileRequest](docs/CreateFileRequest.md)
 - [\Models.CreateFileRequestTemplateId](docs/CreateFileRequestTemplateId.md)
 - [\Models.CreateFolderRequest](docs/CreateFolderRequest.md)
 - [\Models.CreateKnowledgeBaseFromRoomRequest](docs/CreateKnowledgeBaseFromRoomRequest.md)
 - [\Models.CreateMetadataTemplateRequestDto](docs/CreateMetadataTemplateRequestDto.md)
 - [\Models.CreateRoomFromTemplateDto](docs/CreateRoomFromTemplateDto.md)
 - [\Models.CreateRoomRequestDto](docs/CreateRoomRequestDto.md)
 - [\Models.CreateServiceLimitRequestDto](docs/CreateServiceLimitRequestDto.md)
 - [\Models.CreateTagRequestDto](docs/CreateTagRequestDto.md)
 - [\Models.CreateTextOrHtmlFileRequest](docs/CreateTextOrHtmlFileRequest.md)
 - [\Models.CreateThirdPartyRoomRequest](docs/CreateThirdPartyRoomRequest.md)
 - [\Models.CreateWebhooksConfigRequestDto](docs/CreateWebhooksConfigRequestDto.md)
 - [\Models.CronParamsDto](docs/CronParamsDto.md)
 - [\Models.CspDto](docs/CspDto.md)
 - [\Models.CspRequestDto](docs/CspRequestDto.md)
 - [\Models.CspWrapper](docs/CspWrapper.md)
 - [\Models.CurrenciesArrayWrapper](docs/CurrenciesArrayWrapper.md)
 - [\Models.CurrenciesDto](docs/CurrenciesDto.md)
 - [\Models.CurrentLicenseInfo](docs/CurrentLicenseInfo.md)
 - [\Models.CustomColorThemeDto](docs/CustomColorThemeDto.md)
 - [\Models.CustomColorThemeRequestDto](docs/CustomColorThemeRequestDto.md)
 - [\Models.CustomColorThemesSettingsDto](docs/CustomColorThemesSettingsDto.md)
 - [\Models.CustomColorThemesSettingsRequestDto](docs/CustomColorThemesSettingsRequestDto.md)
 - [\Models.CustomColorThemesSettingsWrapper](docs/CustomColorThemesSettingsWrapper.md)
 - [\Models.CustomFieldRequest](docs/CustomFieldRequest.md)
 - [\Models.CustomFieldValueArrayWrapper](docs/CustomFieldValueArrayWrapper.md)
 - [\Models.CustomFieldValueDto](docs/CustomFieldValueDto.md)
 - [\Models.CustomFilterRequest](docs/CustomFilterRequest.md)
 - [\Models.CustomerConfigDto](docs/CustomerConfigDto.md)
 - [\Models.CustomerInfoDto](docs/CustomerInfoDto.md)
 - [\Models.CustomerInfoWrapper](docs/CustomerInfoWrapper.md)
 - [\Models.CustomerMonthlyUsageArrayWrapper](docs/CustomerMonthlyUsageArrayWrapper.md)
 - [\Models.CustomerMonthlyUsageDto](docs/CustomerMonthlyUsageDto.md)
 - [\Models.CustomerMonthlyUsageReportRequestDto](docs/CustomerMonthlyUsageReportRequestDto.md)
 - [\Models.CustomerOperationsReportRequestDto](docs/CustomerOperationsReportRequestDto.md)
 - [\Models.CustomerServiceUsageDto](docs/CustomerServiceUsageDto.md)
 - [\Models.CustomerServiceUsageReportDto](docs/CustomerServiceUsageReportDto.md)
 - [\Models.CustomerServiceUsageReportRequestDto](docs/CustomerServiceUsageReportRequestDto.md)
 - [\Models.CustomerServiceUsageReportWrapper](docs/CustomerServiceUsageReportWrapper.md)
 - [\Models.CustomizationConfigDto](docs/CustomizationConfigDto.md)
 - [\Models.DarkThemeSettingsDto](docs/DarkThemeSettingsDto.md)
 - [\Models.DarkThemeSettingsRequestDto](docs/DarkThemeSettingsRequestDto.md)
 - [\Models.DarkThemeSettingsType](docs/DarkThemeSettingsType.md)
 - [\Models.DarkThemeSettingsWrapper](docs/DarkThemeSettingsWrapper.md)
 - [\Models.DateToAutoCleanUp](docs/DateToAutoCleanUp.md)
 - [\Models.DeepLinkConfigurationRequestDto](docs/DeepLinkConfigurationRequestDto.md)
 - [\Models.DeepLinkDto](docs/DeepLinkDto.md)
 - [\Models.DeepLinkHandlingMode](docs/DeepLinkHandlingMode.md)
 - [\Models.DeepLinkHandlingModeWrapper](docs/DeepLinkHandlingModeWrapper.md)
 - [\Models.DeepLinkSettingsRequestDto](docs/DeepLinkSettingsRequestDto.md)
 - [\Models.DefaultProductRequestDto](docs/DefaultProductRequestDto.md)
 - [\Models.DefaultTemplateItemDto](docs/DefaultTemplateItemDto.md)
 - [\Models.DefaultTemplateSettingsDto](docs/DefaultTemplateSettingsDto.md)
 - [\Models.DefaultTemplateSettingsRequestDto](docs/DefaultTemplateSettingsRequestDto.md)
 - [\Models.DefaultTemplateSettingsRequestDtoSelectedFile](docs/DefaultTemplateSettingsRequestDtoSelectedFile.md)
 - [\Models.DefaultTemplateSettingsResetRequestDto](docs/DefaultTemplateSettingsResetRequestDto.md)
 - [\Models.DefaultTemplateSettingsWrapper](docs/DefaultTemplateSettingsWrapper.md)
 - [\Models.DeleteBatchRequestDto](docs/DeleteBatchRequestDto.md)
 - [\Models.DeleteBatchRequestDtoAllOfFileIds](docs/DeleteBatchRequestDtoAllOfFileIds.md)
 - [\Models.DeleteBatchRequestDtoAllOfFolderIds](docs/DeleteBatchRequestDtoAllOfFolderIds.md)
 - [\Models.DeleteFileRequest](docs/DeleteFileRequest.md)
 - [\Models.DeleteFolderRequest](docs/DeleteFolderRequest.md)
 - [\Models.DeleteRoomRequest](docs/DeleteRoomRequest.md)
 - [\Models.DeleteVersionBatchRequestDto](docs/DeleteVersionBatchRequestDto.md)
 - [\Models.DepositDto](docs/DepositDto.md)
 - [\Models.DepositInitiator](docs/DepositInitiator.md)
 - [\Models.DepositReportDto](docs/DepositReportDto.md)
 - [\Models.DepositReportWrapper](docs/DepositReportWrapper.md)
 - [\Models.DisplayRequestDto](docs/DisplayRequestDto.md)
 - [\Models.DistributedTaskStatus](docs/DistributedTaskStatus.md)
 - [\Models.DnsSettingsRequestDto](docs/DnsSettingsRequestDto.md)
 - [\Models.DocServiceUrlDto](docs/DocServiceUrlDto.md)
 - [\Models.DocServiceUrlWrapper](docs/DocServiceUrlWrapper.md)
 - [\Models.DocsCloudConfigDto](docs/DocsCloudConfigDto.md)
 - [\Models.DocsCloudConfigRequestDto](docs/DocsCloudConfigRequestDto.md)
 - [\Models.DocsCloudConfigWrapper](docs/DocsCloudConfigWrapper.md)
 - [\Models.DocsCloudDevPackRequestDto](docs/DocsCloudDevPackRequestDto.md)
 - [\Models.DocsCloudIpFilterConfigDto](docs/DocsCloudIpFilterConfigDto.md)
 - [\Models.DocsCloudIpFilterConfigRequest](docs/DocsCloudIpFilterConfigRequest.md)
 - [\Models.DocsCloudIpFilterRuleDto](docs/DocsCloudIpFilterRuleDto.md)
 - [\Models.DocsCloudIpFilterRuleRequest](docs/DocsCloudIpFilterRuleRequest.md)
 - [\Models.DocsCloudLicenseInfoDto](docs/DocsCloudLicenseInfoDto.md)
 - [\Models.DocsCloudPaymentDto](docs/DocsCloudPaymentDto.md)
 - [\Models.DocsCloudQuotaDto](docs/DocsCloudQuotaDto.md)
 - [\Models.DocsCloudQuotaUserDto](docs/DocsCloudQuotaUserDto.md)
 - [\Models.DocsCloudQuotaWrapper](docs/DocsCloudQuotaWrapper.md)
 - [\Models.DocsCloudSecurityConfigDto](docs/DocsCloudSecurityConfigDto.md)
 - [\Models.DocsCloudSecurityConfigRequest](docs/DocsCloudSecurityConfigRequest.md)
 - [\Models.DocsCloudServerConfigDto](docs/DocsCloudServerConfigDto.md)
 - [\Models.DocsCloudServerConfigRequest](docs/DocsCloudServerConfigRequest.md)
 - [\Models.DocsCloudServerInfoDto](docs/DocsCloudServerInfoDto.md)
 - [\Models.DocsCloudStatsDto](docs/DocsCloudStatsDto.md)
 - [\Models.DocsCloudTenantDto](docs/DocsCloudTenantDto.md)
 - [\Models.DocsCloudTenantInfoDto](docs/DocsCloudTenantInfoDto.md)
 - [\Models.DocsCloudTenantInfoWrapper](docs/DocsCloudTenantInfoWrapper.md)
 - [\Models.DocsCloudTenantWrapper](docs/DocsCloudTenantWrapper.md)
 - [\Models.DocsCloudUsageDto](docs/DocsCloudUsageDto.md)
 - [\Models.DocsCloudUsageWrapper](docs/DocsCloudUsageWrapper.md)
 - [\Models.DocsCloudUserStatsDto](docs/DocsCloudUserStatsDto.md)
 - [\Models.DocsCloudUsersLimitDto](docs/DocsCloudUsersLimitDto.md)
 - [\Models.DocsCloudWopiConfigDto](docs/DocsCloudWopiConfigDto.md)
 - [\Models.DocsCloudWopiConfigRequest](docs/DocsCloudWopiConfigRequest.md)
 - [\Models.DocumentBuilderTaskDto](docs/DocumentBuilderTaskDto.md)
 - [\Models.DocumentBuilderTaskWrapper](docs/DocumentBuilderTaskWrapper.md)
 - [\Models.DocumentConfigDto](docs/DocumentConfigDto.md)
 - [\Models.DocumentOptionsDto](docs/DocumentOptionsDto.md)
 - [\Models.DocumentServerLicenseDto](docs/DocumentServerLicenseDto.md)
 - [\Models.DomainCheckResponseDto](docs/DomainCheckResponseDto.md)
 - [\Models.DomainModel](docs/DomainModel.md)
 - [\Models.DomainNameRulesDto](docs/DomainNameRulesDto.md)
 - [\Models.DoubleNullableWrapper](docs/DoubleNullableWrapper.md)
 - [\Models.DoubleWrapper](docs/DoubleWrapper.md)
 - [\Models.DownloadRequestDto](docs/DownloadRequestDto.md)
 - [\Models.DownloadRequestDtoAllOfFileIds](docs/DownloadRequestDtoAllOfFileIds.md)
 - [\Models.DownloadRequestDtoAllOfFolderIds](docs/DownloadRequestDtoAllOfFolderIds.md)
 - [\Models.DownloadRequestItemDto](docs/DownloadRequestItemDto.md)
 - [\Models.DownloadRequestItemDtoKey](docs/DownloadRequestItemDtoKey.md)
 - [\Models.DraftLocation](docs/DraftLocation.md)
 - [\Models.DuplicateRequestDto](docs/DuplicateRequestDto.md)
 - [\Models.DuplicateRequestDtoAllOfFileIds](docs/DuplicateRequestDtoAllOfFileIds.md)
 - [\Models.DuplicateRequestDtoAllOfFolderIds](docs/DuplicateRequestDtoAllOfFolderIds.md)
 - [\Models.EditHistoryArrayWrapper](docs/EditHistoryArrayWrapper.md)
 - [\Models.EditHistoryAuthorDto](docs/EditHistoryAuthorDto.md)
 - [\Models.EditHistoryChangesDto](docs/EditHistoryChangesDto.md)
 - [\Models.EditHistoryDataDto](docs/EditHistoryDataDto.md)
 - [\Models.EditHistoryDataWrapper](docs/EditHistoryDataWrapper.md)
 - [\Models.EditHistoryDto](docs/EditHistoryDto.md)
 - [\Models.EditHistoryUrlDto](docs/EditHistoryUrlDto.md)
 - [\Models.EditorConfigurationDto](docs/EditorConfigurationDto.md)
 - [\Models.EditorToolCallParametersDto](docs/EditorToolCallParametersDto.md)
 - [\Models.EditorToolCallStateDto](docs/EditorToolCallStateDto.md)
 - [\Models.EditorType](docs/EditorType.md)
 - [\Models.EmailActivationSettingsDto](docs/EmailActivationSettingsDto.md)
 - [\Models.EmailActivationSettingsRequestDto](docs/EmailActivationSettingsRequestDto.md)
 - [\Models.EmailActivationSettingsWrapper](docs/EmailActivationSettingsWrapper.md)
 - [\Models.EmailInvitationDto](docs/EmailInvitationDto.md)
 - [\Models.EmailMemberRequestDto](docs/EmailMemberRequestDto.md)
 - [\Models.EmbeddedConfigDto](docs/EmbeddedConfigDto.md)
 - [\Models.EmployeeActivationStatus](docs/EmployeeActivationStatus.md)
 - [\Models.EmployeeArrayWrapper](docs/EmployeeArrayWrapper.md)
 - [\Models.EmployeeDto](docs/EmployeeDto.md)
 - [\Models.EmployeeFullArrayWrapper](docs/EmployeeFullArrayWrapper.md)
 - [\Models.EmployeeFullDto](docs/EmployeeFullDto.md)
 - [\Models.EmployeeFullWrapper](docs/EmployeeFullWrapper.md)
 - [\Models.EmployeeStatus](docs/EmployeeStatus.md)
 - [\Models.EmployeeType](docs/EmployeeType.md)
 - [\Models.EmployeeWrapper](docs/EmployeeWrapper.md)
 - [\Models.EnabledModuleArrayWrapper](docs/EnabledModuleArrayWrapper.md)
 - [\Models.EnabledModuleDto](docs/EnabledModuleDto.md)
 - [\Models.EncryptionKeyArrayWrapper](docs/EncryptionKeyArrayWrapper.md)
 - [\Models.EncryptionKeyDto](docs/EncryptionKeyDto.md)
 - [\Models.EncryptionKeyRequestDto](docs/EncryptionKeyRequestDto.md)
 - [\Models.EncryptionSettingsDto](docs/EncryptionSettingsDto.md)
 - [\Models.EncryptionSettingsWrapper](docs/EncryptionSettingsWrapper.md)
 - [\Models.EncryptionStatus](docs/EncryptionStatus.md)
 - [\Models.EntityQuotaDto](docs/EntityQuotaDto.md)
 - [\Models.EntityQuotaSettingsDto](docs/EntityQuotaSettingsDto.md)
 - [\Models.EntityQuotaSettingsWrapper](docs/EntityQuotaSettingsWrapper.md)
 - [\Models.EntryFieldDto](docs/EntryFieldDto.md)
 - [\Models.EntryMetadataDto](docs/EntryMetadataDto.md)
 - [\Models.EntryMetadataWrapper](docs/EntryMetadataWrapper.md)
 - [\Models.EntryTemplateDto](docs/EntryTemplateDto.md)
 - [\Models.EntryType](docs/EntryType.md)
 - [\Models.ErrorApiResponse](docs/ErrorApiResponse.md)
 - [\Models.ErrorApiResponseError](docs/ErrorApiResponseError.md)
 - [\Models.ExchangeToken200Response](docs/ExchangeToken200Response.md)
 - [\Models.ExternalDatabaseConnectionRequestDto](docs/ExternalDatabaseConnectionRequestDto.md)
 - [\Models.ExternalDatabaseType](docs/ExternalDatabaseType.md)
 - [\Models.ExternalDbSyncFormResultDto](docs/ExternalDbSyncFormResultDto.md)
 - [\Models.ExternalDbSyncTaskDto](docs/ExternalDbSyncTaskDto.md)
 - [\Models.ExternalDbSyncTaskWrapper](docs/ExternalDbSyncTaskWrapper.md)
 - [\Models.ExternalResourceDto](docs/ExternalResourceDto.md)
 - [\Models.ExternalResourcesDto](docs/ExternalResourcesDto.md)
 - [\Models.ExternalShareDto](docs/ExternalShareDto.md)
 - [\Models.ExternalShareRequestParam](docs/ExternalShareRequestParam.md)
 - [\Models.ExternalShareStatus](docs/ExternalShareStatus.md)
 - [\Models.ExternalShareWrapper](docs/ExternalShareWrapper.md)
 - [\Models.ExternalSharingSettingsDto](docs/ExternalSharingSettingsDto.md)
 - [\Models.ExternalSharingSettingsRequestDto](docs/ExternalSharingSettingsRequestDto.md)
 - [\Models.ExternalSharingSettingsWrapper](docs/ExternalSharingSettingsWrapper.md)
 - [\Models.FeatureUsedDto](docs/FeatureUsedDto.md)
 - [\Models.FeedbackConfigDto](docs/FeedbackConfigDto.md)
 - [\Models.FieldError](docs/FieldError.md)
 - [\Models.FileArrayWrapper](docs/FileArrayWrapper.md)
 - [\Models.FileConflictResolveType](docs/FileConflictResolveType.md)
 - [\Models.FileDto](docs/FileDto.md)
 - [\Models.FileDtoAllOfViewAccessibility](docs/FileDtoAllOfViewAccessibility.md)
 - [\Models.FileEncryptionInfoDto](docs/FileEncryptionInfoDto.md)
 - [\Models.FileEncryptionInfoWrapper](docs/FileEncryptionInfoWrapper.md)
 - [\Models.FileEntryArrayWrapper](docs/FileEntryArrayWrapper.md)
 - [\Models.FileEntryBaseArrayWrapper](docs/FileEntryBaseArrayWrapper.md)
 - [\Models.FileEntryBaseDto](docs/FileEntryBaseDto.md)
 - [\Models.FileEntryBaseWrapper](docs/FileEntryBaseWrapper.md)
 - [\Models.FileEntryDto](docs/FileEntryDto.md)
 - [\Models.FileEntryDtoAllOfAvailableShareRights](docs/FileEntryDtoAllOfAvailableShareRights.md)
 - [\Models.FileEntryDtoAllOfSecurity](docs/FileEntryDtoAllOfSecurity.md)
 - [\Models.FileEntryDtoAllOfShareSettings](docs/FileEntryDtoAllOfShareSettings.md)
 - [\Models.FileEntryType](docs/FileEntryType.md)
 - [\Models.FileKeysDto](docs/FileKeysDto.md)
 - [\Models.FileKeysWrittenDto](docs/FileKeysWrittenDto.md)
 - [\Models.FileKeysWrittenWrapper](docs/FileKeysWrittenWrapper.md)
 - [\Models.FileLinkDto](docs/FileLinkDto.md)
 - [\Models.FileLinkRequest](docs/FileLinkRequest.md)
 - [\Models.FileLinkWrapper](docs/FileLinkWrapper.md)
 - [\Models.FileOperationArrayWrapper](docs/FileOperationArrayWrapper.md)
 - [\Models.FileOperationDto](docs/FileOperationDto.md)
 - [\Models.FileOperationRequestBaseDto](docs/FileOperationRequestBaseDto.md)
 - [\Models.FileOperationType](docs/FileOperationType.md)
 - [\Models.FileOperationWrapper](docs/FileOperationWrapper.md)
 - [\Models.FileReferenceDataDto](docs/FileReferenceDataDto.md)
 - [\Models.FileReferenceDto](docs/FileReferenceDto.md)
 - [\Models.FileReferenceWrapper](docs/FileReferenceWrapper.md)
 - [\Models.FileShare](docs/FileShare.md)
 - [\Models.FileShareArrayWrapper](docs/FileShareArrayWrapper.md)
 - [\Models.FileShareDto](docs/FileShareDto.md)
 - [\Models.FileShareLink](docs/FileShareLink.md)
 - [\Models.FileShareParams](docs/FileShareParams.md)
 - [\Models.FileShareResponseArrayWrapper](docs/FileShareResponseArrayWrapper.md)
 - [\Models.FileShareWrapper](docs/FileShareWrapper.md)
 - [\Models.FileStatus](docs/FileStatus.md)
 - [\Models.FileType](docs/FileType.md)
 - [\Models.FileUploadResultDto](docs/FileUploadResultDto.md)
 - [\Models.FileUploadResultWrapper](docs/FileUploadResultWrapper.md)
 - [\Models.FileWrapper](docs/FileWrapper.md)
 - [\Models.FilesSettingsDto](docs/FilesSettingsDto.md)
 - [\Models.FilesSettingsDtoInternalFormats](docs/FilesSettingsDtoInternalFormats.md)
 - [\Models.FilesSettingsWrapper](docs/FilesSettingsWrapper.md)
 - [\Models.FilesStatisticsFolder](docs/FilesStatisticsFolder.md)
 - [\Models.FilesStatisticsResultDto](docs/FilesStatisticsResultDto.md)
 - [\Models.FilesStatisticsResultWrapper](docs/FilesStatisticsResultWrapper.md)
 - [\Models.FillFormRequestDto](docs/FillFormRequestDto.md)
 - [\Models.FillingFormResultDto](docs/FillingFormResultDto.md)
 - [\Models.FillingFormResultWrapper](docs/FillingFormResultWrapper.md)
 - [\Models.FilterType](docs/FilterType.md)
 - [\Models.FinishDto](docs/FinishDto.md)
 - [\Models.FirebaseDeviceDto](docs/FirebaseDeviceDto.md)
 - [\Models.FirebaseDeviceWrapper](docs/FirebaseDeviceWrapper.md)
 - [\Models.FirebaseDto](docs/FirebaseDto.md)
 - [\Models.FirebaseRequestDto](docs/FirebaseRequestDto.md)
 - [\Models.FolderArrayWrapper](docs/FolderArrayWrapper.md)
 - [\Models.FolderContentArrayWrapper](docs/FolderContentArrayWrapper.md)
 - [\Models.FolderContentDto](docs/FolderContentDto.md)
 - [\Models.FolderContentWrapper](docs/FolderContentWrapper.md)
 - [\Models.FolderDto](docs/FolderDto.md)
 - [\Models.FolderLinkRequest](docs/FolderLinkRequest.md)
 - [\Models.FolderMetadataSearch](docs/FolderMetadataSearch.md)
 - [\Models.FolderType](docs/FolderType.md)
 - [\Models.FolderWrapper](docs/FolderWrapper.md)
 - [\Models.FormFieldDto](docs/FormFieldDto.md)
 - [\Models.FormFieldKeyChangeRequest](docs/FormFieldKeyChangeRequest.md)
 - [\Models.FormFieldType](docs/FormFieldType.md)
 - [\Models.FormFieldsDto](docs/FormFieldsDto.md)
 - [\Models.FormFieldsWrapper](docs/FormFieldsWrapper.md)
 - [\Models.FormFillingManageAction](docs/FormFillingManageAction.md)
 - [\Models.FormFillingStatus](docs/FormFillingStatus.md)
 - [\Models.FormGalleryDto](docs/FormGalleryDto.md)
 - [\Models.FormMetadataDto](docs/FormMetadataDto.md)
 - [\Models.FormResultsDto](docs/FormResultsDto.md)
 - [\Models.FormRoleArrayWrapper](docs/FormRoleArrayWrapper.md)
 - [\Models.FormRoleDto](docs/FormRoleDto.md)
 - [\Models.FormRoleRequest](docs/FormRoleRequest.md)
 - [\Models.FormSubmissionsDto](docs/FormSubmissionsDto.md)
 - [\Models.FormSubmissionsWrapper](docs/FormSubmissionsWrapper.md)
 - [\Models.FormsItemArrayWrapper](docs/FormsItemArrayWrapper.md)
 - [\Models.FormsItemDataDto](docs/FormsItemDataDto.md)
 - [\Models.FormsItemDto](docs/FormsItemDto.md)
 - [\Models.GenerateDocxToolCallParametersDto](docs/GenerateDocxToolCallParametersDto.md)
 - [\Models.GenerateFormToolCallParametersDto](docs/GenerateFormToolCallParametersDto.md)
 - [\Models.GeneratePresentationToolCallParametersDto](docs/GeneratePresentationToolCallParametersDto.md)
 - [\Models.GetPortalPrices200Response](docs/GetPortalPrices200Response.md)
 - [\Models.GetPortalPrices200ResponseLinksInner](docs/GetPortalPrices200ResponseLinksInner.md)
 - [\Models.GetReferenceDataDto](docs/GetReferenceDataDto.md)
 - [\Models.GobackConfigDto](docs/GobackConfigDto.md)
 - [\Models.GoodwillBalanceDto](docs/GoodwillBalanceDto.md)
 - [\Models.GoodwillBalanceWrapper](docs/GoodwillBalanceWrapper.md)
 - [\Models.GoodwillLotDto](docs/GoodwillLotDto.md)
 - [\Models.GreetingSettingsRequestDto](docs/GreetingSettingsRequestDto.md)
 - [\Models.GroupArrayWrapper](docs/GroupArrayWrapper.md)
 - [\Models.GroupDto](docs/GroupDto.md)
 - [\Models.GroupMemberSecurityArrayWrapper](docs/GroupMemberSecurityArrayWrapper.md)
 - [\Models.GroupMemberSecurityDto](docs/GroupMemberSecurityDto.md)
 - [\Models.GroupRequestDto](docs/GroupRequestDto.md)
 - [\Models.GroupSummaryArrayWrapper](docs/GroupSummaryArrayWrapper.md)
 - [\Models.GroupSummaryDto](docs/GroupSummaryDto.md)
 - [\Models.GroupWrapper](docs/GroupWrapper.md)
 - [\Models.HideConfirmConvertRequestDto](docs/HideConfirmConvertRequestDto.md)
 - [\Models.HistoryActionDto](docs/HistoryActionDto.md)
 - [\Models.HistoryArrayWrapper](docs/HistoryArrayWrapper.md)
 - [\Models.HistoryDataDto](docs/HistoryDataDto.md)
 - [\Models.HistoryDto](docs/HistoryDto.md)
 - [\Models.ICompressWrapper](docs/ICompressWrapper.md)
 - [\Models.IconRequest](docs/IconRequest.md)
 - [\Models.ImageSizeDto](docs/ImageSizeDto.md)
 - [\Models.ImportableApiEntity](docs/ImportableApiEntity.md)
 - [\Models.InfoConfigDto](docs/InfoConfigDto.md)
 - [\Models.Int32Wrapper](docs/Int32Wrapper.md)
 - [\Models.Int64Wrapper](docs/Int64Wrapper.md)
 - [\Models.InvitationLinkCreateRequestDto](docs/InvitationLinkCreateRequestDto.md)
 - [\Models.InvitationLinkDeleteRequestDto](docs/InvitationLinkDeleteRequestDto.md)
 - [\Models.InvitationLinkDto](docs/InvitationLinkDto.md)
 - [\Models.InvitationLinkUpdateRequestDto](docs/InvitationLinkUpdateRequestDto.md)
 - [\Models.InvitationLinkWrapper](docs/InvitationLinkWrapper.md)
 - [\Models.InviteUsersRequestDto](docs/InviteUsersRequestDto.md)
 - [\Models.IpRestrictionArrayWrapper](docs/IpRestrictionArrayWrapper.md)
 - [\Models.IpRestrictionDto](docs/IpRestrictionDto.md)
 - [\Models.IpRestrictionEntryDto](docs/IpRestrictionEntryDto.md)
 - [\Models.IpRestrictionsDto](docs/IpRestrictionsDto.md)
 - [\Models.IpRestrictionsSettingsDto](docs/IpRestrictionsSettingsDto.md)
 - [\Models.IpRestrictionsSettingsWrapper](docs/IpRestrictionsSettingsWrapper.md)
 - [\Models.IpRestrictionsWrapper](docs/IpRestrictionsWrapper.md)
 - [\Models.IsDefaultWhiteLabelLogosArrayWrapper](docs/IsDefaultWhiteLabelLogosArrayWrapper.md)
 - [\Models.IsDefaultWhiteLabelLogosDto](docs/IsDefaultWhiteLabelLogosDto.md)
 - [\Models.IsDefaultWhiteLabelLogosWrapper](docs/IsDefaultWhiteLabelLogosWrapper.md)
 - [\Models.ItemKeyValuePairBooleanString](docs/ItemKeyValuePairBooleanString.md)
 - [\Models.ItemKeyValuePairBooleanStringWrapper](docs/ItemKeyValuePairBooleanStringWrapper.md)
 - [\Models.ItemKeyValuePairObjectObject](docs/ItemKeyValuePairObjectObject.md)
 - [\Models.ItemKeyValuePairStringBoolean](docs/ItemKeyValuePairStringBoolean.md)
 - [\Models.ItemKeyValuePairStringLogoRequestDto](docs/ItemKeyValuePairStringLogoRequestDto.md)
 - [\Models.ItemKeyValuePairStringString](docs/ItemKeyValuePairStringString.md)
 - [\Models.JsonValueWrapper](docs/JsonValueWrapper.md)
 - [\Models.KnowledgeBaseCreatingStatusArrayWrapper](docs/KnowledgeBaseCreatingStatusArrayWrapper.md)
 - [\Models.KnowledgeBaseCreatingStatusDto](docs/KnowledgeBaseCreatingStatusDto.md)
 - [\Models.KnowledgeBaseCreatingStatusWrapper](docs/KnowledgeBaseCreatingStatusWrapper.md)
 - [\Models.KnowledgeBaseSkipReason](docs/KnowledgeBaseSkipReason.md)
 - [\Models.KnowledgeBaseSkippedFilesDto](docs/KnowledgeBaseSkippedFilesDto.md)
 - [\Models.KnowledgeBaseSourceFileDto](docs/KnowledgeBaseSourceFileDto.md)
 - [\Models.KnowledgeBaseSourceSummaryDto](docs/KnowledgeBaseSourceSummaryDto.md)
 - [\Models.KnowledgeBaseSourceSummaryWrapper](docs/KnowledgeBaseSourceSummaryWrapper.md)
 - [\Models.LicenseQuotaReportResponseDto](docs/LicenseQuotaReportResponseDto.md)
 - [\Models.LicenseQuotaResponseDto](docs/LicenseQuotaResponseDto.md)
 - [\Models.LicensorDetailsArrayWrapper](docs/LicensorDetailsArrayWrapper.md)
 - [\Models.LicensorDetailsDto](docs/LicensorDetailsDto.md)
 - [\Models.LicensorDetailsWrapper](docs/LicensorDetailsWrapper.md)
 - [\Models.LinkAccountRequestDto](docs/LinkAccountRequestDto.md)
 - [\Models.LinkAiProjectSourcesRequest](docs/LinkAiProjectSourcesRequest.md)
 - [\Models.LinkSecretWrapDto](docs/LinkSecretWrapDto.md)
 - [\Models.LinkSecretWrapRequest](docs/LinkSecretWrapRequest.md)
 - [\Models.LinkType](docs/LinkType.md)
 - [\Models.LocationType](docs/LocationType.md)
 - [\Models.LockFileRequest](docs/LockFileRequest.md)
 - [\Models.LoginEventArrayWrapper](docs/LoginEventArrayWrapper.md)
 - [\Models.LoginEventDto](docs/LoginEventDto.md)
 - [\Models.LoginProvider](docs/LoginProvider.md)
 - [\Models.LoginSettingsDto](docs/LoginSettingsDto.md)
 - [\Models.LoginSettingsRequestDto](docs/LoginSettingsRequestDto.md)
 - [\Models.LoginSettingsWrapper](docs/LoginSettingsWrapper.md)
 - [\Models.LogoConfigDto](docs/LogoConfigDto.md)
 - [\Models.LogoCoverDto](docs/LogoCoverDto.md)
 - [\Models.LogoDto](docs/LogoDto.md)
 - [\Models.LogoRequest](docs/LogoRequest.md)
 - [\Models.LogoRequestDto](docs/LogoRequestDto.md)
 - [\Models.MailDomainSettingsRequestDto](docs/MailDomainSettingsRequestDto.md)
 - [\Models.ManageFormFillingDto](docs/ManageFormFillingDto.md)
 - [\Models.MemberRequestDto](docs/MemberRequestDto.md)
 - [\Models.MemberWebPluginArrayWrapper](docs/MemberWebPluginArrayWrapper.md)
 - [\Models.MemberWebPluginDto](docs/MemberWebPluginDto.md)
 - [\Models.MemberWebPluginWrapper](docs/MemberWebPluginWrapper.md)
 - [\Models.MembersRequest](docs/MembersRequest.md)
 - [\Models.MentionArrayWrapper](docs/MentionArrayWrapper.md)
 - [\Models.MentionDto](docs/MentionDto.md)
 - [\Models.MentionMessageRequest](docs/MentionMessageRequest.md)
 - [\Models.MessageAction](docs/MessageAction.md)
 - [\Models.MetadataConflictResolveType](docs/MetadataConflictResolveType.md)
 - [\Models.MetadataFieldDto](docs/MetadataFieldDto.md)
 - [\Models.MetadataFieldOptionDto](docs/MetadataFieldOptionDto.md)
 - [\Models.MetadataFieldOptionRequest](docs/MetadataFieldOptionRequest.md)
 - [\Models.MetadataFieldRequest](docs/MetadataFieldRequest.md)
 - [\Models.MetadataFieldType](docs/MetadataFieldType.md)
 - [\Models.MetadataFieldWrapper](docs/MetadataFieldWrapper.md)
 - [\Models.MetadataFilterConditionRequest](docs/MetadataFilterConditionRequest.md)
 - [\Models.MetadataMatchDto](docs/MetadataMatchDto.md)
 - [\Models.MetadataOperationDto](docs/MetadataOperationDto.md)
 - [\Models.MetadataOperationWrapper](docs/MetadataOperationWrapper.md)
 - [\Models.MetadataTemplateArrayWrapper](docs/MetadataTemplateArrayWrapper.md)
 - [\Models.MetadataTemplateDto](docs/MetadataTemplateDto.md)
 - [\Models.MetadataTemplateWrapper](docs/MetadataTemplateWrapper.md)
 - [\Models.MetadataValueDto](docs/MetadataValueDto.md)
 - [\Models.MetadataValueRequest](docs/MetadataValueRequest.md)
 - [\Models.MigratingApiFiles](docs/MigratingApiFiles.md)
 - [\Models.MigratingApiGroup](docs/MigratingApiGroup.md)
 - [\Models.MigratingApiUser](docs/MigratingApiUser.md)
 - [\Models.MigrationApiInfo](docs/MigrationApiInfo.md)
 - [\Models.MigrationStatusDto](docs/MigrationStatusDto.md)
 - [\Models.MigrationStatusWrapper](docs/MigrationStatusWrapper.md)
 - [\Models.MobilePhoneActivationStatus](docs/MobilePhoneActivationStatus.md)
 - [\Models.MobileRequestDto](docs/MobileRequestDto.md)
 - [\Models.Module](docs/Module.md)
 - [\Models.ModuleWrapper](docs/ModuleWrapper.md)
 - [\Models.MultiSizeLogoCoverDto](docs/MultiSizeLogoCoverDto.md)
 - [\Models.NewItemsDtoFileEntryBaseDto](docs/NewItemsDtoFileEntryBaseDto.md)
 - [\Models.NewItemsDtoRoomNewItemsDto](docs/NewItemsDtoRoomNewItemsDto.md)
 - [\Models.NewItemsFileEntryBaseArrayWrapper](docs/NewItemsFileEntryBaseArrayWrapper.md)
 - [\Models.NewItemsRoomNewItemsArrayWrapper](docs/NewItemsRoomNewItemsArrayWrapper.md)
 - [\Models.NotificationChannelDto](docs/NotificationChannelDto.md)
 - [\Models.NotificationChannelStatusDto](docs/NotificationChannelStatusDto.md)
 - [\Models.NotificationChannelStatusWrapper](docs/NotificationChannelStatusWrapper.md)
 - [\Models.NotificationSettingsDto](docs/NotificationSettingsDto.md)
 - [\Models.NotificationSettingsRequestDto](docs/NotificationSettingsRequestDto.md)
 - [\Models.NotificationSettingsWrapper](docs/NotificationSettingsWrapper.md)
 - [\Models.NotificationType](docs/NotificationType.md)
 - [\Models.ObjectArrayWrapper](docs/ObjectArrayWrapper.md)
 - [\Models.OpenDepositDto](docs/OpenDepositDto.md)
 - [\Models.OpenDepositItemDto](docs/OpenDepositItemDto.md)
 - [\Models.OpenDepositStatus](docs/OpenDepositStatus.md)
 - [\Models.OpenDepositWrapper](docs/OpenDepositWrapper.md)
 - [\Models.OperationDto](docs/OperationDto.md)
 - [\Models.OperationOrderType](docs/OperationOrderType.md)
 - [\Models.OperationSourceDto](docs/OperationSourceDto.md)
 - [\Models.OperationStatus](docs/OperationStatus.md)
 - [\Models.OperationTokenUsageDto](docs/OperationTokenUsageDto.md)
 - [\Models.OperationType](docs/OperationType.md)
 - [\Models.OrderByDto](docs/OrderByDto.md)
 - [\Models.OrderRequestDto](docs/OrderRequestDto.md)
 - [\Models.OrdersItemRequestDto](docs/OrdersItemRequestDto.md)
 - [\Models.OrdersRequestDto](docs/OrdersRequestDto.md)
 - [\Models.OwnerChangeInstructionsDto](docs/OwnerChangeInstructionsDto.md)
 - [\Models.OwnerChangeInstructionsWrapper](docs/OwnerChangeInstructionsWrapper.md)
 - [\Models.OwnerIdSettingsRequestDto](docs/OwnerIdSettingsRequestDto.md)
 - [\Models.PageableClientInfoResponse](docs/PageableClientInfoResponse.md)
 - [\Models.PageableClientResponse](docs/PageableClientResponse.md)
 - [\Models.PageableModificationResponse](docs/PageableModificationResponse.md)
 - [\Models.PageableResponse](docs/PageableResponse.md)
 - [\Models.PasswordHashSettingsDto](docs/PasswordHashSettingsDto.md)
 - [\Models.PasswordSettingsDto](docs/PasswordSettingsDto.md)
 - [\Models.PasswordSettingsRequestDto](docs/PasswordSettingsRequestDto.md)
 - [\Models.PasswordSettingsWrapper](docs/PasswordSettingsWrapper.md)
 - [\Models.PaymentCalculationDto](docs/PaymentCalculationDto.md)
 - [\Models.PaymentCalculationWrapper](docs/PaymentCalculationWrapper.md)
 - [\Models.PaymentMethodStatus](docs/PaymentMethodStatus.md)
 - [\Models.PaymentSettingsDto](docs/PaymentSettingsDto.md)
 - [\Models.PaymentSettingsWrapper](docs/PaymentSettingsWrapper.md)
 - [\Models.PaymentUrlRequestDto](docs/PaymentUrlRequestDto.md)
 - [\Models.Payments](docs/Payments.md)
 - [\Models.PermissionsConfigDto](docs/PermissionsConfigDto.md)
 - [\Models.PluginsConfigDto](docs/PluginsConfigDto.md)
 - [\Models.PluginsDto](docs/PluginsDto.md)
 - [\Models.PortalListResponseDto](docs/PortalListResponseDto.md)
 - [\Models.PortalNameValidationResponseDto](docs/PortalNameValidationResponseDto.md)
 - [\Models.PortalRegistrationResponseDto](docs/PortalRegistrationResponseDto.md)
 - [\Models.PortalRemovalResponseDto](docs/PortalRemovalResponseDto.md)
 - [\Models.PortalSettingResponseDto](docs/PortalSettingResponseDto.md)
 - [\Models.PortalSignInLinkDto](docs/PortalSignInLinkDto.md)
 - [\Models.PortalSignInResponseDto](docs/PortalSignInResponseDto.md)
 - [\Models.PortalStatusResponseDto](docs/PortalStatusResponseDto.md)
 - [\Models.PortalUserDto](docs/PortalUserDto.md)
 - [\Models.PortalUserWrapper](docs/PortalUserWrapper.md)
 - [\Models.PriceDto](docs/PriceDto.md)
 - [\Models.PriceStatus](docs/PriceStatus.md)
 - [\Models.PriceTimeUnit](docs/PriceTimeUnit.md)
 - [\Models.ProblemDetail](docs/ProblemDetail.md)
 - [\Models.ProductAdministratorDto](docs/ProductAdministratorDto.md)
 - [\Models.ProductAdministratorWrapper](docs/ProductAdministratorWrapper.md)
 - [\Models.ProductQuantityType](docs/ProductQuantityType.md)
 - [\Models.ProductType](docs/ProductType.md)
 - [\Models.PromoCodeDto](docs/PromoCodeDto.md)
 - [\Models.PromoCodeStatus](docs/PromoCodeStatus.md)
 - [\Models.PromoCodeWrapper](docs/PromoCodeWrapper.md)
 - [\Models.ProviderArrayWrapper](docs/ProviderArrayWrapper.md)
 - [\Models.ProviderDto](docs/ProviderDto.md)
 - [\Models.ProviderFilter](docs/ProviderFilter.md)
 - [\Models.ProvisionPortalRequestDto](docs/ProvisionPortalRequestDto.md)
 - [\Models.ProvisionProviderDto](docs/ProvisionProviderDto.md)
 - [\Models.QuantityRequestDto](docs/QuantityRequestDto.md)
 - [\Models.QuotaArrayWrapper](docs/QuotaArrayWrapper.md)
 - [\Models.QuotaDto](docs/QuotaDto.md)
 - [\Models.QuotaFilter](docs/QuotaFilter.md)
 - [\Models.QuotaScope](docs/QuotaScope.md)
 - [\Models.QuotaSettingsRequestDto](docs/QuotaSettingsRequestDto.md)
 - [\Models.QuotaSettingsRequestDtoDefaultQuota](docs/QuotaSettingsRequestDtoDefaultQuota.md)
 - [\Models.QuotaState](docs/QuotaState.md)
 - [\Models.QuotaUsageDto](docs/QuotaUsageDto.md)
 - [\Models.QuotaWrapper](docs/QuotaWrapper.md)
 - [\Models.RecaptchaType](docs/RecaptchaType.md)
 - [\Models.RecentConfigDto](docs/RecentConfigDto.md)
 - [\Models.RegStatus](docs/RegStatus.md)
 - [\Models.ReportDto](docs/ReportDto.md)
 - [\Models.ReportWrapper](docs/ReportWrapper.md)
 - [\Models.RequestLocation](docs/RequestLocation.md)
 - [\Models.RestrictedAiModelsDto](docs/RestrictedAiModelsDto.md)
 - [\Models.RestrictedAiModelsWrapper](docs/RestrictedAiModelsWrapper.md)
 - [\Models.ReviewConfigDto](docs/ReviewConfigDto.md)
 - [\Models.RoomDataLifetimeDto](docs/RoomDataLifetimeDto.md)
 - [\Models.RoomDataLifetimePeriod](docs/RoomDataLifetimePeriod.md)
 - [\Models.RoomFromTemplateStatusDto](docs/RoomFromTemplateStatusDto.md)
 - [\Models.RoomFromTemplateStatusWrapper](docs/RoomFromTemplateStatusWrapper.md)
 - [\Models.RoomGroupArrayWrapper](docs/RoomGroupArrayWrapper.md)
 - [\Models.RoomGroupDto](docs/RoomGroupDto.md)
 - [\Models.RoomGroupRequestDto](docs/RoomGroupRequestDto.md)
 - [\Models.RoomGroupWrapper](docs/RoomGroupWrapper.md)
 - [\Models.RoomInvitation](docs/RoomInvitation.md)
 - [\Models.RoomInvitationRequest](docs/RoomInvitationRequest.md)
 - [\Models.RoomLinkRequest](docs/RoomLinkRequest.md)
 - [\Models.RoomMissingFileKeysArrayWrapper](docs/RoomMissingFileKeysArrayWrapper.md)
 - [\Models.RoomMissingFileKeysDto](docs/RoomMissingFileKeysDto.md)
 - [\Models.RoomNewItemsDto](docs/RoomNewItemsDto.md)
 - [\Models.RoomPrivacyFilter](docs/RoomPrivacyFilter.md)
 - [\Models.RoomSecurityDto](docs/RoomSecurityDto.md)
 - [\Models.RoomSecurityError](docs/RoomSecurityError.md)
 - [\Models.RoomSecurityWrapper](docs/RoomSecurityWrapper.md)
 - [\Models.RoomTemplateDto](docs/RoomTemplateDto.md)
 - [\Models.RoomTemplateStatusDto](docs/RoomTemplateStatusDto.md)
 - [\Models.RoomTemplateStatusWrapper](docs/RoomTemplateStatusWrapper.md)
 - [\Models.RoomType](docs/RoomType.md)
 - [\Models.RoomsMetadataSearchRequestDto](docs/RoomsMetadataSearchRequestDto.md)
 - [\Models.RoomsNotificationSettingsDto](docs/RoomsNotificationSettingsDto.md)
 - [\Models.RoomsNotificationSettingsWrapper](docs/RoomsNotificationSettingsWrapper.md)
 - [\Models.RoomsNotificationsSettingsRequestDto](docs/RoomsNotificationsSettingsRequestDto.md)
 - [\Models.RunBuilderScriptOutputRequest](docs/RunBuilderScriptOutputRequest.md)
 - [\Models.RunBuilderScriptRequestDto](docs/RunBuilderScriptRequestDto.md)
 - [\Models.RunBuilderScriptRequestDtoArgument](docs/RunBuilderScriptRequestDtoArgument.md)
 - [\Models.SalesRequestDto](docs/SalesRequestDto.md)
 - [\Models.SaveAdditionalResourcesRequest](docs/SaveAdditionalResourcesRequest.md)
 - [\Models.SaveAsPdfRequest](docs/SaveAsPdfRequest.md)
 - [\Models.SaveAuthKeysRequestDto](docs/SaveAuthKeysRequestDto.md)
 - [\Models.SaveCompanyInfoRequest](docs/SaveCompanyInfoRequest.md)
 - [\Models.SaveFormRoleMappingDto](docs/SaveFormRoleMappingDto.md)
 - [\Models.ScheduleDto](docs/ScheduleDto.md)
 - [\Models.ScheduleWrapper](docs/ScheduleWrapper.md)
 - [\Models.ScopeResponse](docs/ScopeResponse.md)
 - [\Models.SearchArea](docs/SearchArea.md)
 - [\Models.SecurityArrayWrapper](docs/SecurityArrayWrapper.md)
 - [\Models.SecurityDto](docs/SecurityDto.md)
 - [\Models.SecurityInfoRequestDto](docs/SecurityInfoRequestDto.md)
 - [\Models.SecurityInfoSimpleRequestDto](docs/SecurityInfoSimpleRequestDto.md)
 - [\Models.SecurityRequestDto](docs/SecurityRequestDto.md)
 - [\Models.SendModuleEventRequest](docs/SendModuleEventRequest.md)
 - [\Models.ServiceLimitDto](docs/ServiceLimitDto.md)
 - [\Models.ServiceLimitOrderBy](docs/ServiceLimitOrderBy.md)
 - [\Models.ServiceLimitPeriod](docs/ServiceLimitPeriod.md)
 - [\Models.ServiceLimitReportDto](docs/ServiceLimitReportDto.md)
 - [\Models.ServiceLimitReportWrapper](docs/ServiceLimitReportWrapper.md)
 - [\Models.ServiceLimitScope](docs/ServiceLimitScope.md)
 - [\Models.ServiceLimitUsageDto](docs/ServiceLimitUsageDto.md)
 - [\Models.ServiceLimitWrapper](docs/ServiceLimitWrapper.md)
 - [\Models.ServicePriceArrayWrapper](docs/ServicePriceArrayWrapper.md)
 - [\Models.ServicePriceDto](docs/ServicePriceDto.md)
 - [\Models.SessionRequest](docs/SessionRequest.md)
 - [\Models.SetAppEnabledRequest](docs/SetAppEnabledRequest.md)
 - [\Models.SetAppSettingsRequest](docs/SetAppSettingsRequest.md)
 - [\Models.SetAuditLifetimeSettingsRequest](docs/SetAuditLifetimeSettingsRequest.md)
 - [\Models.SetCustomFields](docs/SetCustomFields.md)
 - [\Models.SetDeepLinkHandlingModeRequestDto](docs/SetDeepLinkHandlingModeRequestDto.md)
 - [\Models.SetFormFieldChangesRequest](docs/SetFormFieldChangesRequest.md)
 - [\Models.SetManagerRequest](docs/SetManagerRequest.md)
 - [\Models.SetMemberWebPluginRequest](docs/SetMemberWebPluginRequest.md)
 - [\Models.SetMetadataValues](docs/SetMetadataValues.md)
 - [\Models.SetParticipantServiceLimitsRequestDto](docs/SetParticipantServiceLimitsRequestDto.md)
 - [\Models.SetPublicDto](docs/SetPublicDto.md)
 - [\Models.SetRestrictedAiModelsRequestDto](docs/SetRestrictedAiModelsRequestDto.md)
 - [\Models.SetWalletTopUpSettingsRequest](docs/SetWalletTopUpSettingsRequest.md)
 - [\Models.SettingsDto](docs/SettingsDto.md)
 - [\Models.SettingsModel](docs/SettingsModel.md)
 - [\Models.SettingsRequestDto](docs/SettingsRequestDto.md)
 - [\Models.SettingsWrapper](docs/SettingsWrapper.md)
 - [\Models.ShareFilterType](docs/ShareFilterType.md)
 - [\Models.SignupAccountRequestDto](docs/SignupAccountRequestDto.md)
 - [\Models.SmtpOperationStatusDto](docs/SmtpOperationStatusDto.md)
 - [\Models.SmtpOperationStatusWrapper](docs/SmtpOperationStatusWrapper.md)
 - [\Models.SmtpSettingsDto](docs/SmtpSettingsDto.md)
 - [\Models.SmtpSettingsWrapper](docs/SmtpSettingsWrapper.md)
 - [\Models.SocketSettingsDto](docs/SocketSettingsDto.md)
 - [\Models.SocketSettingsWrapper](docs/SocketSettingsWrapper.md)
 - [\Models.SortOrder](docs/SortOrder.md)
 - [\Models.SortedByType](docs/SortedByType.md)
 - [\Models.SsoBindingTypeDto](docs/SsoBindingTypeDto.md)
 - [\Models.SsoCertificateDto](docs/SsoCertificateDto.md)
 - [\Models.SsoEncryptAlgorithmTypeDto](docs/SsoEncryptAlgorithmTypeDto.md)
 - [\Models.SsoFieldMappingDto](docs/SsoFieldMappingDto.md)
 - [\Models.SsoIdpCertificateActionTypeDto](docs/SsoIdpCertificateActionTypeDto.md)
 - [\Models.SsoIdpCertificateAdvancedDto](docs/SsoIdpCertificateAdvancedDto.md)
 - [\Models.SsoIdpSettingsDto](docs/SsoIdpSettingsDto.md)
 - [\Models.SsoNameIdFormatTypeDto](docs/SsoNameIdFormatTypeDto.md)
 - [\Models.SsoSettingsConstantsDto](docs/SsoSettingsConstantsDto.md)
 - [\Models.SsoSettingsConstantsWrapper](docs/SsoSettingsConstantsWrapper.md)
 - [\Models.SsoSettingsDto](docs/SsoSettingsDto.md)
 - [\Models.SsoSettingsRequestDto](docs/SsoSettingsRequestDto.md)
 - [\Models.SsoSettingsWrapper](docs/SsoSettingsWrapper.md)
 - [\Models.SsoSigningAlgorithmTypeDto](docs/SsoSigningAlgorithmTypeDto.md)
 - [\Models.SsoSpCertificateActionTypeDto](docs/SsoSpCertificateActionTypeDto.md)
 - [\Models.SsoSpCertificateAdvancedDto](docs/SsoSpCertificateAdvancedDto.md)
 - [\Models.StartBackupRequestDto](docs/StartBackupRequestDto.md)
 - [\Models.StartBackupRestoreRequestDto](docs/StartBackupRestoreRequestDto.md)
 - [\Models.StartEditRequest](docs/StartEditRequest.md)
 - [\Models.StartFillingForm](docs/StartFillingForm.md)
 - [\Models.StartFillingMode](docs/StartFillingMode.md)
 - [\Models.StartReassignRequestDto](docs/StartReassignRequestDto.md)
 - [\Models.StartUpdateUserTypeDto](docs/StartUpdateUserTypeDto.md)
 - [\Models.StorageArrayWrapper](docs/StorageArrayWrapper.md)
 - [\Models.StorageDto](docs/StorageDto.md)
 - [\Models.StorageEncryptionRequestDto](docs/StorageEncryptionRequestDto.md)
 - [\Models.StorageFilter](docs/StorageFilter.md)
 - [\Models.StorageRequestDto](docs/StorageRequestDto.md)
 - [\Models.StorageSettingsDto](docs/StorageSettingsDto.md)
 - [\Models.StorageSettingsWrapper](docs/StorageSettingsWrapper.md)
 - [\Models.StringArrayWrapper](docs/StringArrayWrapper.md)
 - [\Models.StringWrapper](docs/StringWrapper.md)
 - [\Models.StudioDefaultPageSettingsDto](docs/StudioDefaultPageSettingsDto.md)
 - [\Models.StudioDefaultPageSettingsWrapper](docs/StudioDefaultPageSettingsWrapper.md)
 - [\Models.SubAccountDto](docs/SubAccountDto.md)
 - [\Models.SubjectType](docs/SubjectType.md)
 - [\Models.SubmitFormDto](docs/SubmitFormDto.md)
 - [\Models.SubscriptionBalanceDto](docs/SubscriptionBalanceDto.md)
 - [\Models.SubscriptionBalanceWrapper](docs/SubscriptionBalanceWrapper.md)
 - [\Models.TariffDto](docs/TariffDto.md)
 - [\Models.TariffQuotaDto](docs/TariffQuotaDto.md)
 - [\Models.TariffState](docs/TariffState.md)
 - [\Models.TariffWrapper](docs/TariffWrapper.md)
 - [\Models.TaskProgressResponseDto](docs/TaskProgressResponseDto.md)
 - [\Models.TaskProgressResponseWrapper](docs/TaskProgressResponseWrapper.md)
 - [\Models.TelegramStatusDto](docs/TelegramStatusDto.md)
 - [\Models.TelegramStatusWrapper](docs/TelegramStatusWrapper.md)
 - [\Models.TemplatesConfigDto](docs/TemplatesConfigDto.md)
 - [\Models.TemplatesRequestDto](docs/TemplatesRequestDto.md)
 - [\Models.TenantAiAccessSettingsDto](docs/TenantAiAccessSettingsDto.md)
 - [\Models.TenantAiAccessSettingsRequestDto](docs/TenantAiAccessSettingsRequestDto.md)
 - [\Models.TenantAiAccessSettingsWrapper](docs/TenantAiAccessSettingsWrapper.md)
 - [\Models.TenantAuditSettingsDto](docs/TenantAuditSettingsDto.md)
 - [\Models.TenantAuditSettingsRequestDto](docs/TenantAuditSettingsRequestDto.md)
 - [\Models.TenantAuditSettingsWrapper](docs/TenantAuditSettingsWrapper.md)
 - [\Models.TenantBannerSettingsDto](docs/TenantBannerSettingsDto.md)
 - [\Models.TenantBannerSettingsRequestDto](docs/TenantBannerSettingsRequestDto.md)
 - [\Models.TenantBannerSettingsWrapper](docs/TenantBannerSettingsWrapper.md)
 - [\Models.TenantDeepLinkSettingsDto](docs/TenantDeepLinkSettingsDto.md)
 - [\Models.TenantDeepLinkSettingsWrapper](docs/TenantDeepLinkSettingsWrapper.md)
 - [\Models.TenantDevToolsAccessSettingsDto](docs/TenantDevToolsAccessSettingsDto.md)
 - [\Models.TenantDevToolsAccessSettingsRequestDto](docs/TenantDevToolsAccessSettingsRequestDto.md)
 - [\Models.TenantDevToolsAccessSettingsWrapper](docs/TenantDevToolsAccessSettingsWrapper.md)
 - [\Models.TenantDto](docs/TenantDto.md)
 - [\Models.TenantIndustry](docs/TenantIndustry.md)
 - [\Models.TenantModel](docs/TenantModel.md)
 - [\Models.TenantOwnerDto](docs/TenantOwnerDto.md)
 - [\Models.TenantQuotaDto](docs/TenantQuotaDto.md)
 - [\Models.TenantQuotaFeatureDto](docs/TenantQuotaFeatureDto.md)
 - [\Models.TenantQuotaSettingsDto](docs/TenantQuotaSettingsDto.md)
 - [\Models.TenantQuotaSettingsRequestDto](docs/TenantQuotaSettingsRequestDto.md)
 - [\Models.TenantQuotaSettingsWrapper](docs/TenantQuotaSettingsWrapper.md)
 - [\Models.TenantQuotaWrapper](docs/TenantQuotaWrapper.md)
 - [\Models.TenantResponseDto](docs/TenantResponseDto.md)
 - [\Models.TenantStatus](docs/TenantStatus.md)
 - [\Models.TenantTrustedDomainsType](docs/TenantTrustedDomainsType.md)
 - [\Models.TenantUserInvitationSettingsDto](docs/TenantUserInvitationSettingsDto.md)
 - [\Models.TenantUserInvitationSettingsRequestDto](docs/TenantUserInvitationSettingsRequestDto.md)
 - [\Models.TenantUserInvitationSettingsWrapper](docs/TenantUserInvitationSettingsWrapper.md)
 - [\Models.TenantWalletService](docs/TenantWalletService.md)
 - [\Models.TenantWalletServiceSettingsDto](docs/TenantWalletServiceSettingsDto.md)
 - [\Models.TenantWalletServiceSettingsWrapper](docs/TenantWalletServiceSettingsWrapper.md)
 - [\Models.TenantWalletSettingsDto](docs/TenantWalletSettingsDto.md)
 - [\Models.TenantWalletSettingsRequestDto](docs/TenantWalletSettingsRequestDto.md)
 - [\Models.TenantWalletSettingsWrapper](docs/TenantWalletSettingsWrapper.md)
 - [\Models.TenantWizardSettingsDto](docs/TenantWizardSettingsDto.md)
 - [\Models.TenantWrapper](docs/TenantWrapper.md)
 - [\Models.TerminateRequestDto](docs/TerminateRequestDto.md)
 - [\Models.TfaAppCodeArrayWrapper](docs/TfaAppCodeArrayWrapper.md)
 - [\Models.TfaAppCodeDto](docs/TfaAppCodeDto.md)
 - [\Models.TfaConfirmDataDto](docs/TfaConfirmDataDto.md)
 - [\Models.TfaConfirmDataWrapper](docs/TfaConfirmDataWrapper.md)
 - [\Models.TfaRequestDto](docs/TfaRequestDto.md)
 - [\Models.TfaSettingsArrayWrapper](docs/TfaSettingsArrayWrapper.md)
 - [\Models.TfaSettingsDto](docs/TfaSettingsDto.md)
 - [\Models.TfaSetupCodeDto](docs/TfaSetupCodeDto.md)
 - [\Models.TfaSetupCodeWrapper](docs/TfaSetupCodeWrapper.md)
 - [\Models.TfaType](docs/TfaType.md)
 - [\Models.TfaValidateRequestDto](docs/TfaValidateRequestDto.md)
 - [\Models.ThirdPartyAccountArrayWrapper](docs/ThirdPartyAccountArrayWrapper.md)
 - [\Models.ThirdPartyAccountDto](docs/ThirdPartyAccountDto.md)
 - [\Models.ThirdPartyBackupRequestDto](docs/ThirdPartyBackupRequestDto.md)
 - [\Models.ThirdPartyCheckConversionRequestDto](docs/ThirdPartyCheckConversionRequestDto.md)
 - [\Models.ThirdPartyChunkedUploadSessionDto](docs/ThirdPartyChunkedUploadSessionDto.md)
 - [\Models.ThirdPartyChunkedUploadSessionResultDto](docs/ThirdPartyChunkedUploadSessionResultDto.md)
 - [\Models.ThirdPartyChunkedUploadSessionResultWrapper](docs/ThirdPartyChunkedUploadSessionResultWrapper.md)
 - [\Models.ThirdPartyChunkedUploadSessionWrapper](docs/ThirdPartyChunkedUploadSessionWrapper.md)
 - [\Models.ThirdPartyConfigurationDto](docs/ThirdPartyConfigurationDto.md)
 - [\Models.ThirdPartyConfigurationWrapper](docs/ThirdPartyConfigurationWrapper.md)
 - [\Models.ThirdPartyDraftLocation](docs/ThirdPartyDraftLocation.md)
 - [\Models.ThirdPartyFileArrayWrapper](docs/ThirdPartyFileArrayWrapper.md)
 - [\Models.ThirdPartyFileDto](docs/ThirdPartyFileDto.md)
 - [\Models.ThirdPartyFileEntryDto](docs/ThirdPartyFileEntryDto.md)
 - [\Models.ThirdPartyFileWrapper](docs/ThirdPartyFileWrapper.md)
 - [\Models.ThirdPartyFolderArrayWrapper](docs/ThirdPartyFolderArrayWrapper.md)
 - [\Models.ThirdPartyFolderContentDto](docs/ThirdPartyFolderContentDto.md)
 - [\Models.ThirdPartyFolderContentWrapper](docs/ThirdPartyFolderContentWrapper.md)
 - [\Models.ThirdPartyFolderDto](docs/ThirdPartyFolderDto.md)
 - [\Models.ThirdPartyFolderWrapper](docs/ThirdPartyFolderWrapper.md)
 - [\Models.ThirdPartyRequestDto](docs/ThirdPartyRequestDto.md)
 - [\Models.ThirdPartySaveAsPdfRequest](docs/ThirdPartySaveAsPdfRequest.md)
 - [\Models.ThirdPartyUploadSessionResponseDto](docs/ThirdPartyUploadSessionResponseDto.md)
 - [\Models.ThirdPartyUploadSessionResponseWrapper](docs/ThirdPartyUploadSessionResponseWrapper.md)
 - [\Models.Thumbnail](docs/Thumbnail.md)
 - [\Models.ThumbnailsDataDto](docs/ThumbnailsDataDto.md)
 - [\Models.ThumbnailsDataWrapper](docs/ThumbnailsDataWrapper.md)
 - [\Models.ThumbnailsRequest](docs/ThumbnailsRequest.md)
 - [\Models.TimeBoundDto](docs/TimeBoundDto.md)
 - [\Models.TimezoneArrayWrapper](docs/TimezoneArrayWrapper.md)
 - [\Models.TimezoneDto](docs/TimezoneDto.md)
 - [\Models.TokenDiagnosticsDto](docs/TokenDiagnosticsDto.md)
 - [\Models.TokenDiagnosticsWrapper](docs/TokenDiagnosticsWrapper.md)
 - [\Models.TopUpDepositRequestDto](docs/TopUpDepositRequestDto.md)
 - [\Models.TransactionInfoDto](docs/TransactionInfoDto.md)
 - [\Models.TurnOnAdminMessageSettingsRequestDto](docs/TurnOnAdminMessageSettingsRequestDto.md)
 - [\Models.UnlinkAiProjectSourcesRequest](docs/UnlinkAiProjectSourcesRequest.md)
 - [\Models.UpcomingPaymentArrayWrapper](docs/UpcomingPaymentArrayWrapper.md)
 - [\Models.UpcomingPaymentDto](docs/UpcomingPaymentDto.md)
 - [\Models.UpdateAiProjectModelRequest](docs/UpdateAiProjectModelRequest.md)
 - [\Models.UpdateApiKeyRequest](docs/UpdateApiKeyRequest.md)
 - [\Models.UpdateClientRequest](docs/UpdateClientRequest.md)
 - [\Models.UpdateCommentRequest](docs/UpdateCommentRequest.md)
 - [\Models.UpdateFileRequest](docs/UpdateFileRequest.md)
 - [\Models.UpdateFolderMetadataTemplateRequest](docs/UpdateFolderMetadataTemplateRequest.md)
 - [\Models.UpdateGroupRequest](docs/UpdateGroupRequest.md)
 - [\Models.UpdateMemberCultureRequest](docs/UpdateMemberCultureRequest.md)
 - [\Models.UpdateMemberRequestDto](docs/UpdateMemberRequestDto.md)
 - [\Models.UpdateMembersQuotaRequestDto](docs/UpdateMembersQuotaRequestDto.md)
 - [\Models.UpdateMembersQuotaRequestDtoQuota](docs/UpdateMembersQuotaRequestDtoQuota.md)
 - [\Models.UpdateMembersRequestDto](docs/UpdateMembersRequestDto.md)
 - [\Models.UpdateMetadataFieldRequest](docs/UpdateMetadataFieldRequest.md)
 - [\Models.UpdateMetadataTemplate](docs/UpdateMetadataTemplate.md)
 - [\Models.UpdatePhotoMemberRequest](docs/UpdatePhotoMemberRequest.md)
 - [\Models.UpdateRoomGroupRequest](docs/UpdateRoomGroupRequest.md)
 - [\Models.UpdateRoomRequest](docs/UpdateRoomRequest.md)
 - [\Models.UpdateRoomsQuotaRequestDto](docs/UpdateRoomsQuotaRequestDto.md)
 - [\Models.UpdateRoomsRoomIdsRequestDto](docs/UpdateRoomsRoomIdsRequestDto.md)
 - [\Models.UpdateServiceLimitRequestDto](docs/UpdateServiceLimitRequestDto.md)
 - [\Models.UpdateTagRequestDto](docs/UpdateTagRequestDto.md)
 - [\Models.UpdateWebhooksConfigRequestDto](docs/UpdateWebhooksConfigRequestDto.md)
 - [\Models.UploadResultDto](docs/UploadResultDto.md)
 - [\Models.UploadResultWrapper](docs/UploadResultWrapper.md)
 - [\Models.UploadSessionResponseDto](docs/UploadSessionResponseDto.md)
 - [\Models.UploadSessionResponseWrapper](docs/UploadSessionResponseWrapper.md)
 - [\Models.UsageSpaceStatItemArrayWrapper](docs/UsageSpaceStatItemArrayWrapper.md)
 - [\Models.UsageSpaceStatItemDto](docs/UsageSpaceStatItemDto.md)
 - [\Models.UserConfigDto](docs/UserConfigDto.md)
 - [\Models.UserExistsResponseDto](docs/UserExistsResponseDto.md)
 - [\Models.UserExistsResponseWrapper](docs/UserExistsResponseWrapper.md)
 - [\Models.UserInvitation](docs/UserInvitation.md)
 - [\Models.UserInvitationRequestDto](docs/UserInvitationRequestDto.md)
 - [\Models.UserServiceLimitDto](docs/UserServiceLimitDto.md)
 - [\Models.ValidationErrorResponse](docs/ValidationErrorResponse.md)
 - [\Models.ValidationResult](docs/ValidationResult.md)
 - [\Models.VectorizationStatus](docs/VectorizationStatus.md)
 - [\Models.WalletQuantityRequestDto](docs/WalletQuantityRequestDto.md)
 - [\Models.WalletServiceArrayWrapper](docs/WalletServiceArrayWrapper.md)
 - [\Models.WalletServiceDto](docs/WalletServiceDto.md)
 - [\Models.WalletServiceWrapper](docs/WalletServiceWrapper.md)
 - [\Models.WatermarkAdditions](docs/WatermarkAdditions.md)
 - [\Models.WatermarkDto](docs/WatermarkDto.md)
 - [\Models.WatermarkOnDrawDto](docs/WatermarkOnDrawDto.md)
 - [\Models.WatermarkParagraphDto](docs/WatermarkParagraphDto.md)
 - [\Models.WatermarkRequestDto](docs/WatermarkRequestDto.md)
 - [\Models.WatermarkTextRunDto](docs/WatermarkTextRunDto.md)
 - [\Models.WebItemSecurityRequestDto](docs/WebItemSecurityRequestDto.md)
 - [\Models.WebItemsSecurityRequestDto](docs/WebItemsSecurityRequestDto.md)
 - [\Models.WebPluginArrayWrapper](docs/WebPluginArrayWrapper.md)
 - [\Models.WebPluginBaseDto](docs/WebPluginBaseDto.md)
 - [\Models.WebPluginDto](docs/WebPluginDto.md)
 - [\Models.WebPluginRequest](docs/WebPluginRequest.md)
 - [\Models.WebPluginWrapper](docs/WebPluginWrapper.md)
 - [\Models.WebhookGroupStatus](docs/WebhookGroupStatus.md)
 - [\Models.WebhookRetryRequestDto](docs/WebhookRetryRequestDto.md)
 - [\Models.WebhookTrigger](docs/WebhookTrigger.md)
 - [\Models.WebhookTriggerArrayWrapper](docs/WebhookTriggerArrayWrapper.md)
 - [\Models.WebhookTriggerDto](docs/WebhookTriggerDto.md)
 - [\Models.WebhooksConfigDto](docs/WebhooksConfigDto.md)
 - [\Models.WebhooksConfigWithStatusArrayWrapper](docs/WebhooksConfigWithStatusArrayWrapper.md)
 - [\Models.WebhooksConfigWithStatusDto](docs/WebhooksConfigWithStatusDto.md)
 - [\Models.WebhooksConfigWrapper](docs/WebhooksConfigWrapper.md)
 - [\Models.WebhooksLogArrayWrapper](docs/WebhooksLogArrayWrapper.md)
 - [\Models.WebhooksLogDto](docs/WebhooksLogDto.md)
 - [\Models.WebhooksLogWrapper](docs/WebhooksLogWrapper.md)
 - [\Models.WhiteLabelItemArrayWrapper](docs/WhiteLabelItemArrayWrapper.md)
 - [\Models.WhiteLabelItemDto](docs/WhiteLabelItemDto.md)
 - [\Models.WhiteLabelItemPathDto](docs/WhiteLabelItemPathDto.md)
 - [\Models.WhiteLabelItemSizeDto](docs/WhiteLabelItemSizeDto.md)
 - [\Models.WhiteLabelLogoType](docs/WhiteLabelLogoType.md)
 - [\Models.WhiteLabelRequestDto](docs/WhiteLabelRequestDto.md)
 - [\Models.WizardRequestDto](docs/WizardRequestDto.md)
 - [\Models.WizardSettingsDto](docs/WizardSettingsDto.md)
 - [\Models.WizardSettingsWrapper](docs/WizardSettingsWrapper.md)
 - [\Models.XlsxReportResponseDto](docs/XlsxReportResponseDto.md)
 - [\Models.XlsxReportResponseWrapper](docs/XlsxReportResponseWrapper.md)

</details>

# How do I migrate from the Swift 5 generator to the swift 6 generator?

https://openapi-generator.tech/docs/faq-generators#how-do-i-migrate-from-the-swift-5-generator-to-the-swift-6-generator

### How do I implement bearer token authentication with Alamofire on the Swift 6 API client?

https://openapi-generator.tech/docs/faq-generators#how-do-i-implement-bearer-token-authentication-with-alamofire-on-the-swift-6-api-client

## Author

support@onlyoffice.com

