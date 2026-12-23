//
//  Copyright (c) Ascensio System SIA 2026
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.

import Foundation

open class AISettingsApi {

    /**
     Get AI settings
     
     See also:
     REST API Reference for aiSettingsGet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsGet(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSettingsWrapper {
        return try await aiSettingsGetWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get AI settings
     
     See also:
     REST API Reference for aiSettingsGet Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get/
     
     - GET /api/2.0/ai/config
     - Reports the portal's AI configuration and whether AI is usable at all, which is the first call a client makes before offering any AI feature. It takes no parameters and is proxied unchanged to the DocSpace AI service, so the answer is that service's settings payload. Among other things it says whether the portal runs on the central AI gateway, which decides whether provider profiles can be edited here at all. This is a read-only operation.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSettingsWrapper> 
     */
    open class func aiSettingsGetWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSettingsWrapper> {
        let localVariablePath = "/api/2.0/ai/config"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the document agent settings
     
     See also:
     REST API Reference for aiSettingsGetDocumentAgent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-document-agent/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSettingsGetDocumentAgent200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsGetDocumentAgent(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSettingsGetDocumentAgent200Response {
        return try await aiSettingsGetDocumentAgentWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the document agent settings
     
     See also:
     REST API Reference for aiSettingsGetDocumentAgent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-document-agent/
     
     - GET /api/2.0/ai/document-agent/settings
     - Returns the portal's document agent settings, as the Document Agent tab of the portal settings shows them: `enabled` (whether the `document_agent` tool is offered to the chat), `profileId` (the model profile its tasks run on, null for the chat's own model), `reasoning` (`default` for the model's own default, else `off`, `low`, `medium`, `high`, `max`), `maxToolCalls` and `maxFileBytes` (the limits of one task, at most the agent's own ceilings of 150 and 32 MiB), `taskLog` (whether every task leaves its full log as a file) and `taskLogFolderId` (where the logs go, null for next to the task's results). The settings are kept by the DocSpace AI service and proxied from it; a portal that never saved any gets the defaults, and a profile or a log folder that no longer exists comes back as null. Any member of the portal may read them, a guest may not.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSettingsGetDocumentAgent200Response> 
     */
    open class func aiSettingsGetDocumentAgentWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSettingsGetDocumentAgent200Response> {
        let localVariablePath = "/api/2.0/ai/document-agent/settings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSettingsGetDocumentAgent200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the availability of the plugin agent
     
     See also:
     REST API Reference for aiSettingsGetPluginAgent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-plugin-agent/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSettingsGetPluginAgent200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsGetPluginAgent(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSettingsGetPluginAgent200Response {
        return try await aiSettingsGetPluginAgentWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the availability of the plugin agent
     
     See also:
     REST API Reference for aiSettingsGetPluginAgent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-plugin-agent/
     
     - GET /api/2.0/ai/plugin-agent
     - Reports whether the calling user can have a plugin built in the chat: `available` is true when the installation configures a plugin agent with its plugin skill and switches plugins and their upload on, and the caller is the portal owner or a DocSpace admin, who installs for the portal, or any other member but a Guest when the installation switches personal plugins on too and the portal does not limit the developer tools to admins, who installs for themselves alone. It is the same condition under which the chat offers the model its `plugin_agent` and `install_plugin` tools. No reason is given for a false: an installation without a plugin agent and a caller who may not use one answer alike. A client reads it before it offers to build a plugin.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSettingsGetPluginAgent200Response> 
     */
    open class func aiSettingsGetPluginAgentWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSettingsGetPluginAgent200Response> {
        let localVariablePath = "/api/2.0/ai/plugin-agent"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSettingsGetPluginAgent200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the tool permission mode
     
     See also:
     REST API Reference for aiSettingsGetToolMode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-tool-mode/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiToolPermissionModeWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsGetToolMode(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiToolPermissionModeWrapper {
        return try await aiSettingsGetToolModeWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the tool permission mode
     
     See also:
     REST API Reference for aiSettingsGetToolMode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-tool-mode/
     
     - GET /api/2.0/ai/config/tool-mode
     - Returns the calling user's tool permission mode as the DocSpace AI service spells it - `{ mode }` with the service's `ToolPermissionMode` enum (`Ask`, `Auto`, `Allow`), inside the service's `response` envelope, proxied unchanged. The chat reads the same value in its own spelling through `GET api/2.0/ai/preferences/get-tool-permission-mode`. This is a read-only operation.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiToolPermissionModeWrapper> 
     */
    open class func aiSettingsGetToolModeWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiToolPermissionModeWrapper> {
        let localVariablePath = "/api/2.0/ai/config/tool-mode"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiToolPermissionModeWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get user AI settings
     
     See also:
     REST API Reference for aiSettingsGetUser Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-user/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiUserSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsGetUser(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiUserSettingsWrapper {
        return try await aiSettingsGetUserWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get user AI settings
     
     See also:
     REST API Reference for aiSettingsGetUser Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-user/
     
     - GET /api/2.0/ai/config/user
     - Returns the AI settings of the calling user, as opposed to the portal-wide ones. It takes no parameters - the user is the authenticated caller, and there is no way to read somebody else's settings - and is proxied unchanged to the DocSpace AI service. Use `GET api/2.0/ai/config` for the portal-wide configuration. This is a read-only operation.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiUserSettingsWrapper> 
     */
    open class func aiSettingsGetUserWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiUserSettingsWrapper> {
        let localVariablePath = "/api/2.0/ai/config/user"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiUserSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get vectorization settings
     
     See also:
     REST API Reference for aiSettingsGetVectorization Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-vectorization/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiVectorizationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsGetVectorization(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiVectorizationSettingsWrapper {
        return try await aiSettingsGetVectorizationWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get vectorization settings
     
     See also:
     REST API Reference for aiSettingsGetVectorization Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-get-vectorization/
     
     - GET /api/2.0/ai/config/vectorization
     - Returns the portal's vectorization settings - the embedding provider and the options used when portal content is indexed for retrieval. It takes no parameters and is proxied unchanged to the DocSpace AI service. Vectorization is a portal-wide setting, so there is no room-scoped form of it. Change it with `PUT api/2.0/ai/config/vectorization`.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiVectorizationSettingsWrapper> 
     */
    open class func aiSettingsGetVectorizationWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiVectorizationSettingsWrapper> {
        let localVariablePath = "/api/2.0/ai/config/vectorization"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiVectorizationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the document agent settings
     
     See also:
     REST API Reference for aiSettingsSetDocumentAgent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-document-agent/
     - parameter aiSettingsSetDocumentAgentRequest: (body) The portal's document agent settings, every field required. Read the current one with `GET api/2.0/ai/document-agent/settings` and send it back changed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiSettingsSetDocumentAgent200Response
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsSetDocumentAgent(aiSettingsSetDocumentAgentRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiSettingsSetDocumentAgent200Response {
        return try await aiSettingsSetDocumentAgentWithRequestBuilder(aiSettingsSetDocumentAgentRequest: aiSettingsSetDocumentAgentRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the document agent settings
     
     See also:
     REST API Reference for aiSettingsSetDocumentAgent Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-document-agent/
     
     - PUT /api/2.0/ai/document-agent/settings
     - Replaces the portal's document agent settings and returns the stored result. The whole object is required, every field as `GET api/2.0/ai/document-agent/settings` returns it; a limit above the agent's ceiling, an unknown reasoning level or a missing field is rejected rather than coerced. The DocSpace AI service stores them and checks the rest: the profile has to exist, and the log folder has to be a portal folder (not a third-party one, not in the trash) the caller may create files in. Only a portal administrator may write.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSettingsSetDocumentAgentRequest: (body) The portal's document agent settings, every field required. Read the current one with `GET api/2.0/ai/document-agent/settings` and send it back changed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiSettingsSetDocumentAgent200Response> 
     */
    open class func aiSettingsSetDocumentAgentWithRequestBuilder(aiSettingsSetDocumentAgentRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiSettingsSetDocumentAgent200Response> {
        let localVariablePath = "/api/2.0/ai/document-agent/settings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSettingsSetDocumentAgentRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiSettingsSetDocumentAgent200Response>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the tool permission mode
     
     See also:
     REST API Reference for aiSettingsSetToolMode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-tool-mode/
     - parameter aiSettingsSetToolModeRequest: (body) `{ mode }` with the AI service's `ToolPermissionMode` enum, proxied unchanged; the service rejects anything outside the enum. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiToolPermissionModeWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsSetToolMode(aiSettingsSetToolModeRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiToolPermissionModeWrapper {
        return try await aiSettingsSetToolModeWithRequestBuilder(aiSettingsSetToolModeRequest: aiSettingsSetToolModeRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the tool permission mode
     
     See also:
     REST API Reference for aiSettingsSetToolMode Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-tool-mode/
     
     - PUT /api/2.0/ai/config/tool-mode
     - Stores the calling user's tool permission mode and returns the stored result. The body (`{ mode }`) is proxied unchanged to the DocSpace AI service, which rejects a value outside its `ToolPermissionMode` enum with 400; the answer is the stored mode inside the service's `response` envelope. The mode applies to every chat of the user in the portal.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSettingsSetToolModeRequest: (body) `{ mode }` with the AI service's `ToolPermissionMode` enum, proxied unchanged; the service rejects anything outside the enum. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiToolPermissionModeWrapper> 
     */
    open class func aiSettingsSetToolModeWithRequestBuilder(aiSettingsSetToolModeRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiToolPermissionModeWrapper> {
        let localVariablePath = "/api/2.0/ai/config/tool-mode"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSettingsSetToolModeRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiToolPermissionModeWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update user AI settings
     
     See also:
     REST API Reference for aiSettingsSetUser Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-user/
     - parameter aiSettingsSetUserRequest: (body) The user's AI settings: `chatRecommendedModelVisible` as a boolean, required. Read the current one with `GET api/2.0/ai/config/user` and send it back changed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiUserSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsSetUser(aiSettingsSetUserRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiUserSettingsWrapper {
        return try await aiSettingsSetUserWithRequestBuilder(aiSettingsSetUserRequest: aiSettingsSetUserRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update user AI settings
     
     See also:
     REST API Reference for aiSettingsSetUser Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-user/
     
     - PUT /api/2.0/ai/config/user
     - Replaces the AI settings of the calling user and returns the stored result. `chatRecommendedModelVisible` is required and has to be a real boolean - a body the JSON parser cannot read, such as one sent as text/plain, used to arrive empty and answer 200 having stored nothing. The body is then proxied to the DocSpace AI service, which validates the rest, so a rejected value comes back with that service's verdict. Only the caller's own settings can be written. Portal-wide configuration is not touched by this operation.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSettingsSetUserRequest: (body) The user's AI settings: `chatRecommendedModelVisible` as a boolean, required. Read the current one with `GET api/2.0/ai/config/user` and send it back changed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiUserSettingsWrapper> 
     */
    open class func aiSettingsSetUserWithRequestBuilder(aiSettingsSetUserRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiUserSettingsWrapper> {
        let localVariablePath = "/api/2.0/ai/config/user"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSettingsSetUserRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiUserSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update vectorization settings
     
     See also:
     REST API Reference for aiSettingsSetVectorization Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-vectorization/
     - parameter aiSettingsSetVectorizationRequest: (body) The portal's vectorization settings, proxied unchanged to the DocSpace AI service, which owns and validates the shape. Read the current one with `GET api/2.0/ai/config/vectorization` and send it back changed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: AiVectorizationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func aiSettingsSetVectorization(aiSettingsSetVectorizationRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AiVectorizationSettingsWrapper {
        return try await aiSettingsSetVectorizationWithRequestBuilder(aiSettingsSetVectorizationRequest: aiSettingsSetVectorizationRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update vectorization settings
     
     See also:
     REST API Reference for aiSettingsSetVectorization Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/ai-settings-set-vectorization/
     
     - PUT /api/2.0/ai/config/vectorization
     - Replaces the portal's vectorization settings and returns the stored result. The body is proxied unchanged to the DocSpace AI service, which validates it, so a rejected value is reported with that service's own verdict rather than being checked here. Changing the embedding provider does not re-index anything already indexed - start that separately with `POST api/2.0/ai/vectorization/tasks`. This is a portal-wide setting and requires the permissions the AI service demands for it.
     - API Key:
       - type: apiKey asc_auth_key 
       - name: cookieAuth
     - Bearer Token:
       - type: http
       - name: bearerAuth
     - parameter aiSettingsSetVectorizationRequest: (body) The portal's vectorization settings, proxied unchanged to the DocSpace AI service, which owns and validates the shape. Read the current one with `GET api/2.0/ai/config/vectorization` and send it back changed. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<AiVectorizationSettingsWrapper> 
     */
    open class func aiSettingsSetVectorizationWithRequestBuilder(aiSettingsSetVectorizationRequest: [String: JSONValue?], apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AiVectorizationSettingsWrapper> {
        let localVariablePath = "/api/2.0/ai/config/vectorization"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: aiSettingsSetVectorizationRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AiVectorizationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
