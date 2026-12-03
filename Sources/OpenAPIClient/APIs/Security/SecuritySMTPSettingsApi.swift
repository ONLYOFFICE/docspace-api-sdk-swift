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

open class SecuritySMTPSettingsApi {

    /**
     Get SMTP test status
     
     See also:
     REST API Reference for getSmtpOperationStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-smtp-operation-status/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SmtpOperationStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSmtpOperationStatus(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SmtpOperationStatusWrapper {
        return try await getSmtpOperationStatusWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get SMTP test status
     
     See also:
     REST API Reference for getSmtpOperationStatus Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-smtp-operation-status/
     
     - GET /api/2.0/smtpsettings/smtp/test/status
     - Returns the state of the SMTP test email that `GET api/2.0/smtpsettings/smtp/test` started for the portal.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. If the SMTP settings section is turned off for the portal, the call returns 402. This is the call to  poll. Repeat it until `completed` is true. The call changes data only once. The first answer with `completed`  true deletes the finished job. So keep `error` from that answer. If `error` is empty, the mail server accepted the email. An empty answer  means that no test was started, or its result was already returned.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SmtpOperationStatusWrapper> 
     */
    open class func getSmtpOperationStatusWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SmtpOperationStatusWrapper> {
        let localVariablePath = "/api/2.0/smtpsettings/smtp/test/status"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SmtpOperationStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get SMTP settings
     
     See also:
     REST API Reference for getSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-smtp-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SmtpSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSmtpSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SmtpSettingsWrapper {
        return try await getSmtpSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get SMTP settings
     
     See also:
     REST API Reference for getSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-smtp-settings/
     
     - GET /api/2.0/smtpsettings/smtp
     - Returns the SMTP settings that the portal sends its mail through. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. If the SMTP settings section is turned  off for the portal, the call returns 402. The call is read-only. If `isDefaultSettings` is true, the portal has  no settings of its own and uses those of the installation. A standalone installation then returns its values,  and a cloud portal returns empty fields. The password in `credentialsUserPassword` is always empty. So ask the  user for it before you save the settings again. To check that the mail server accepts mail, use  `GET api/2.0/smtpsettings/smtp/test`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SmtpSettingsWrapper> 
     */
    open class func getSmtpSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SmtpSettingsWrapper> {
        let localVariablePath = "/api/2.0/smtpsettings/smtp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SmtpSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Reset SMTP settings
     
     See also:
     REST API Reference for resetSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-smtp-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SmtpSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func resetSmtpSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SmtpSettingsWrapper {
        return try await resetSmtpSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Reset SMTP settings
     
     See also:
     REST API Reference for resetSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-smtp-settings/
     
     - DELETE /api/2.0/smtpsettings/smtp
     - Deletes the SMTP settings of the portal. After this call, the portal uses the mail settings of the  installation. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. If the SMTP settings section is turned off for the portal, the call returns 402. The  call cannot be undone. To use the deleted settings again, save them with `POST api/2.0/smtpsettings/smtp`.  You can repeat the call. If the portal has no settings of its own, it changes nothing. The call returns the  settings now in use, with `isDefaultSettings` true. A standalone installation returns its values, and a cloud  portal returns empty fields. The password is always empty.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SmtpSettingsWrapper> 
     */
    open class func resetSmtpSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SmtpSettingsWrapper> {
        let localVariablePath = "/api/2.0/smtpsettings/smtp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SmtpSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save SMTP settings
     
     See also:
     REST API Reference for saveSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-smtp-settings/
     - parameter smtpSettingsDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: SmtpSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveSmtpSettings(smtpSettingsDto: SmtpSettingsDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SmtpSettingsWrapper {
        return try await saveSmtpSettingsWithRequestBuilder(smtpSettingsDto: smtpSettingsDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save SMTP settings
     
     See also:
     REST API Reference for saveSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-smtp-settings/
     
     - POST /api/2.0/smtpsettings/smtp
     - Saves the SMTP settings of the portal and replaces the saved ones or the settings of the installation.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. If the SMTP settings section is turned off for the portal, the call returns 402. The call changes  data. You can repeat it with the same body. The portal uses the new settings for its next email. The call does not  connect to `host` or check the settings. To check them, use `GET api/2.0/smtpsettings/smtp/test` after this  call. If `port` is omitted, the portal saves `25`. The call does not save `useNtlm`, so the portal never signs  in with NTLM. It returns the saved settings with an empty password. The call returns 400 if `host` or  `senderAddress` is empty, or `senderDisplayName` is missing. It also returns 400 if `enableAuth` is true and  `credentialsUserName` or `credentialsUserPassword` is empty. It also returns 400 if a text field is too long or  `port` is out of range. Nothing is saved after a 400. To return to the settings of the installation, use  `DELETE api/2.0/smtpsettings/smtp`.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter smtpSettingsDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SmtpSettingsWrapper> 
     */
    open class func saveSmtpSettingsWithRequestBuilder(smtpSettingsDto: SmtpSettingsDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SmtpSettingsWrapper> {
        let localVariablePath = "/api/2.0/smtpsettings/smtp"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: smtpSettingsDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SmtpSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Test SMTP settings
     
     See also:
     REST API Reference for testSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/test-smtp-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SmtpOperationStatusWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func testSmtpSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SmtpOperationStatusWrapper {
        return try await testSmtpSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Test SMTP settings
     
     See also:
     REST API Reference for testSmtpSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/test-smtp-settings/
     
     - GET /api/2.0/smtpsettings/smtp/test
     - Starts a job that sends a test email through the saved SMTP settings of the portal. The portal sends it to the  email address of the caller. First, save the settings with `POST api/2.0/smtpsettings/smtp`. Without them, the  job uses the settings of the installation. Requires the EditPortalSettings permission, which the portal owner  and DocSpace admins have. Other callers get 403. If the SMTP settings section is turned off for the portal, the  call returns 402. The call queues work and sends an email. While a test runs, a repeated call returns the same  job. After the test ends, each call sends another email. The call returns before the email is sent. Repeat  `GET api/2.0/smtpsettings/smtp/test/status` until `completed` is true. Then an empty `error` means that the  mail server accepted the email. Otherwise, `error` holds the reason. A failed test does not make the request  fail. By default, the limit is 5 calls in 15 minutes per user. More calls return 429.
     - BASIC:
       - type: http
       - name: Basic
     - OAuth:
       - type: oauth2
       - name: OAuth2
     - API Key:
       - type: apiKey ApiKeyBearer (HEADER)
       - name: ApiKeyBearer
     - API Key:
       - type: apiKey asc_auth_key 
       - name: asc_auth_key
     - Bearer Token:
       - type: http
       - name: Bearer
     - :
       - type: openIdConnect
       - name: OpenId
     - responseHeaders: [X-RateLimit-Limit(Int), X-RateLimit-Remaining(Int), X-RateLimit-Reset(Int64)]
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SmtpOperationStatusWrapper> 
     */
    open class func testSmtpSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SmtpOperationStatusWrapper> {
        let localVariablePath = "/api/2.0/smtpsettings/smtp/test"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SmtpOperationStatusWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
