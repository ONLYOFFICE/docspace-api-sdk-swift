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

open class SettingsCommonSettingsApi {

    /**
     Close the admin helper
     
     See also:
     REST API Reference for closeAdminHelper Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/close-admin-helper/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: Void
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func closeAdminHelper(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) {
        return try await closeAdminHelperWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Close the admin helper
     
     See also:
     REST API Reference for closeAdminHelper Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/close-admin-helper/
     
     - PUT /api/2.0/settings/closeadminhelper
     - Hides the admin helper tip for the calling account. It does not hide the tip for other admins. Requires a  DocSpace admin on a Standalone installation outside custom mode. In other cases, the call returns 415. The  call changes data, and you can repeat it. It returns no data.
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
     - returns: RequestBuilder<Void> 
     */
    open class func closeAdminHelperWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<Void> {
        let localVariablePath = "/api/2.0/settings/closeadminhelper"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<Void>.Type = apiConfiguration.requestBuilderFactory.getNonDecodableBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Complete the Wizard settings
     
     See also:
     REST API Reference for completeWizard Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/complete-wizard/
     - parameter wizardRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: WizardSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func completeWizard(wizardRequestDto: WizardRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WizardSettingsWrapper {
        return try await completeWizardWithRequestBuilder(wizardRequestDto: wizardRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Complete the Wizard settings
     
     See also:
     REST API Reference for completeWizard Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/complete-wizard/
     
     - PUT /api/2.0/settings/wizard/complete
     - Completes the first setup of the portal. It sets the email and password of the portal owner, the language, and  the time zone. It also applies the license if the installation needs one. An Enterprise installation may have no  license file while its editing service runs a trial. Then the call puts the portal's trial in force instead.  That trial ends by the day the editing service's trial ends. The license then counts as accepted. If the  portal's own trial already ended, a license file is still required. A license file activated later replaces the  trial.  If the editing service does not answer at that moment, the portal keeps its own trial and its end. Then a  license file is still required if that trial is not in force or already ended. It is also required if the  editing service last said it has no trial, or that its trial ended. Without a required file, the call returns 400  and does not complete the wizard. Sign the request with the confirmation token of the setup wizard, whose account  also needs the EditPortalSettings permission. Other callers get 403. Take the token from `wizardToken` of  `GET api/2.0/settings` before setup is complete. The call changes data. A repeated call returns 409. If the  email changes, the owner must confirm the new address. It returns the wizard settings with `completed` set. The  call returns 400 if `email` or `passwordHash` is missing, or the email is malformed. It also returns 400 if the  new password is the owner's current password. A license that is invalid or starts later also returns 400.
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
     - parameter wizardRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<WizardSettingsWrapper> 
     */
    open class func completeWizardWithRequestBuilder(wizardRequestDto: WizardRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<WizardSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/wizard/complete"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: wizardRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<WizardSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Configure the deep link settings
     
     See also:
     REST API Reference for configureDeepLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/configure-deep-link/
     - parameter deepLinkConfigurationRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantDeepLinkSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func configureDeepLink(deepLinkConfigurationRequestDto: DeepLinkConfigurationRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantDeepLinkSettingsWrapper {
        return try await configureDeepLinkWithRequestBuilder(deepLinkConfigurationRequestDto: deepLinkConfigurationRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Configure the deep link settings
     
     See also:
     REST API Reference for configureDeepLink Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/configure-deep-link/
     
     - POST /api/2.0/settings/deeplink
     - Sets how mobile devices open portal links: in the browser, in the app, or by asking the user. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data. You can repeat it with the same body. It returns the saved settings. To read them without  signing in, use `GET api/2.0/settings/deeplink`. Without `deepLinkSettings` or with an undefined mode, the  call returns 400 and saves nothing.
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
     - parameter deepLinkConfigurationRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantDeepLinkSettingsWrapper> 
     */
    open class func configureDeepLinkWithRequestBuilder(deepLinkConfigurationRequestDto: DeepLinkConfigurationRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantDeepLinkSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/deeplink"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: deepLinkConfigurationRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantDeepLinkSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a color theme
     
     See also:
     REST API Reference for deletePortalColorTheme Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-portal-color-theme/
     - parameter id: (query) The theme to remove, by theme ID. An ID belonging to a built-in theme leaves the list untouched, and so does  one that is already gone - neither is reported as an error. Removing the theme currently in use moves the  portal to the remaining theme with the lowest ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomColorThemesSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deletePortalColorTheme(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomColorThemesSettingsWrapper {
        return try await deletePortalColorThemeWithRequestBuilder(id: id, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a color theme
     
     See also:
     REST API Reference for deletePortalColorTheme Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-portal-color-theme/
     
     - DELETE /api/2.0/settings/colortheme
     - Deletes a custom color theme of the portal by its ID. Requires the EditPortalSettings permission, which the  portal owner and DocSpace admins have. Other callers get 403. The call changes data, and you can repeat it.  For the ID of a built-in or a deleted theme, it changes nothing and returns no error. If the deleted theme was  selected, the portal selects the theme with the lowest remaining ID. It returns all remaining themes and the  selected one.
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
     - parameter id: (query) The theme to remove, by theme ID. An ID belonging to a built-in theme leaves the list untouched, and so does  one that is already gone - neither is reported as an error. Removing the theme currently in use moves the  portal to the remaining theme with the lowest ID. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CustomColorThemesSettingsWrapper> 
     */
    open class func deletePortalColorThemeWithRequestBuilder(id: Int, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomColorThemesSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/colortheme"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "id": (wrappedValue: id.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomColorThemesSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the deep link settings
     
     See also:
     REST API Reference for getDeepLinkSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-deep-link-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantDeepLinkSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getDeepLinkSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantDeepLinkSettingsWrapper {
        return try await getDeepLinkSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the deep link settings
     
     See also:
     REST API Reference for getDeepLinkSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-deep-link-settings/
     
     - GET /api/2.0/settings/deeplink
     - Returns how mobile devices open portal links: in the browser, in the app, or by asking the user. Anyone can  call it without signing in. The call is read-only. It supports `If-Modified-Since` with the `Last-Modified`  value of the last answer. If nothing changed, it returns 304 with an empty body. To change the mode, use  `POST api/2.0/settings/deeplink`.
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
     - returns: RequestBuilder<TenantDeepLinkSettingsWrapper> 
     */
    open class func getDeepLinkSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantDeepLinkSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/deeplink"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantDeepLinkSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the payment settings
     
     See also:
     REST API Reference for getPaymentSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: PaymentSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPaymentSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> PaymentSettingsWrapper {
        return try await getPaymentSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the payment settings
     
     See also:
     REST API Reference for getPaymentSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-payment-settings/
     
     - GET /api/2.0/settings/payment
     - Returns the payment settings of the portal: sales email, purchase URL, license state, and purchase limit.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers  get 403. The call is read-only. It works even when the portal is unpaid, so the caller can find the link to pay.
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
     - returns: RequestBuilder<PaymentSettingsWrapper> 
     */
    open class func getPaymentSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<PaymentSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/payment"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<PaymentSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a color theme
     
     See also:
     REST API Reference for getPortalColorTheme Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-color-theme/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomColorThemesSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalColorTheme(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomColorThemesSettingsWrapper {
        return try await getPortalColorThemeWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a color theme
     
     See also:
     REST API Reference for getPortalColorTheme Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-color-theme/
     
     - GET /api/2.0/settings/colortheme
     - Returns the color themes of the portal, the selected theme, and the limit on their number. Anyone can call it  without signing in, even when the portal is unpaid, suspended, or blocked. The call is read-only. It supports  `If-Modified-Since` with the `Last-Modified` value of the last answer. If nothing changed, it returns 304 with  an empty body.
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
     - returns: RequestBuilder<CustomColorThemesSettingsWrapper> 
     */
    open class func getPortalColorThemeWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomColorThemesSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/colortheme"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomColorThemesSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the portal hostname
     
     See also:
     REST API Reference for getPortalHostname Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-hostname/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalHostname(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getPortalHostnameWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the portal hostname
     
     See also:
     REST API Reference for getPortalHostname Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-hostname/
     
     - GET /api/2.0/settings/machine
     - Returns the host name of the current request, as its `Host` header states it. Sign the request with the  confirmation token of the setup wizard. A signed-in user without the token gets 403, even a DocSpace admin. An  invalid or expired token returns 401. Take the token from `wizardToken` of `GET api/2.0/settings` before setup  is complete. The call is read-only. The value is the name that the caller connected to, such as the public  name of a proxy. It can differ from the alias or the custom domain of the portal.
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
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getPortalHostnameWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/machine"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a portal logo
     
     See also:
     REST API Reference for getPortalLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-logo/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalLogo(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getPortalLogoWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a portal logo
     
     See also:
     REST API Reference for getPortalLogo Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-logo/
     
     - GET /api/2.0/settings/logo
     - Returns the absolute URL of the current logo of the portal. If the portal has no custom logo, the URL points  to the default DocSpace logo. Any signed-in user can call it, including a guest. The call is read-only. It  supports `If-Modified-Since` with the `Last-Modified` value of the last answer. If nothing changed, it returns  304 with an empty body.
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
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getPortalLogoWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/logo"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the portal settings
     
     See also:
     REST API Reference for getPortalSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-settings/
     - parameter withpassword: (query) Whether the answer also carries the salt, iteration count and hash size a client needs to hash a password  before sending it to the authentication operations. They are included for an anonymous caller anyway; for a  signed-in one they are left out unless this is set. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: SettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getPortalSettings(withpassword: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SettingsWrapper {
        return try await getPortalSettingsWithRequestBuilder(withpassword: withpassword, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the portal settings
     
     See also:
     REST API Reference for getPortalSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-portal-settings/
     
     - GET /api/2.0/settings
     - Returns the general portal settings: culture, branding, feature flags, and installation type. Anyone can call  it without signing in, even when the portal is unpaid, suspended, or blocked. The call is read-only. The  fields depend on the caller. An anonymous caller gets only public fields, such as culture, branding, and setup  and join hints. A signed-in caller also gets the owner ID, time zone, invitation limit, and feature flags. A  DocSpace admin also gets the low wallet balance flag. Password hashing parameters come back to an anonymous  caller, or if `withPassword` is true. Use them to hash a password for the sign-in operations.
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
     - parameter withpassword: (query) Whether the answer also carries the salt, iteration count and hash size a client needs to hash a password  before sending it to the authentication operations. They are included for an anonymous caller anyway; for a  signed-in one they are left out unless this is set. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<SettingsWrapper> 
     */
    open class func getPortalSettingsWithRequestBuilder(withpassword: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SettingsWrapper> {
        let localVariablePath = "/api/2.0/settings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "withpassword": (wrappedValue: withpassword?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the socket settings
     
     See also:
     REST API Reference for getSocketSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-socket-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: SocketSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSocketSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> SocketSettingsWrapper {
        return try await getSocketSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the socket settings
     
     See also:
     REST API Reference for getSocketSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-socket-settings/
     
     - GET /api/2.0/settings/socket
     - Returns the base URL of the real-time notification hub of the portal. Apps connect to it to get live updates.  Any signed-in user can call it, including a guest. The call is read-only. The value comes from the server  configuration, and no API operation changes it. An empty `url` means that the portal has no hub, so do not  connect.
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
     - returns: RequestBuilder<SocketSettingsWrapper> 
     */
    open class func getSocketSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<SocketSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/socket"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<SocketSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get supported languages
     
     See also:
     REST API Reference for getSupportedCultures Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-supported-cultures/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getSupportedCultures(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringArrayWrapper {
        return try await getSupportedCulturesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get supported languages
     
     See also:
     REST API Reference for getSupportedCultures Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-supported-cultures/
     
     - GET /api/2.0/settings/cultures
     - Returns the codes of the languages that the installation supports, such as `en-US`. Anyone can call it without  signing in, even when the portal is unpaid. The call is read-only. It returns the whole list without paging.  It supports `If-None-Match` with the `ETag` of the last answer. If the list did not change, it returns 304  with an empty body.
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
     - returns: RequestBuilder<StringArrayWrapper> 
     */
    open class func getSupportedCulturesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/cultures"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the AI access settings
     
     See also:
     REST API Reference for getTenantAiAccessSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-ai-access-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantAiAccessSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantAiAccessSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAiAccessSettingsWrapper {
        return try await getTenantAiAccessSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the AI access settings
     
     See also:
     REST API Reference for getTenantAiAccessSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-ai-access-settings/
     
     - GET /api/2.0/settings/ai-access
     - Returns whether AI features are turned on for the portal: chat, agents, and vectorization. They are on by  default. Any signed-in user can call it, including a guest. The call is read-only. If AI is turned off, all AI  operations and folders are unavailable to every user.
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
     - returns: RequestBuilder<TenantAiAccessSettingsWrapper> 
     */
    open class func getTenantAiAccessSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantAiAccessSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/ai-access"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantAiAccessSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the user invitation settings
     
     See also:
     REST API Reference for getTenantUserInvitationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-user-invitation-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantUserInvitationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTenantUserInvitationSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantUserInvitationSettingsWrapper {
        return try await getTenantUserInvitationSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the user invitation settings
     
     See also:
     REST API Reference for getTenantUserInvitationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-tenant-user-invitation-settings/
     
     - GET /api/2.0/settings/invitationsettings
     - Returns whether the portal allows invitations of new members and of guests. Anyone can call it without signing  in. The call is read-only. It supports `If-Modified-Since` with the `Last-Modified` value of the last answer.  If nothing changed, it returns 304 with an empty body.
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
     - returns: RequestBuilder<TenantUserInvitationSettingsWrapper> 
     */
    open class func getTenantUserInvitationSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantUserInvitationSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/invitationsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantUserInvitationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get time zones
     
     See also:
     REST API Reference for getTimeZones Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-time-zones/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: TimezoneArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getTimeZones(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TimezoneArrayWrapper {
        return try await getTimeZonesWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get time zones
     
     See also:
     REST API Reference for getTimeZones Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-time-zones/
     
     - GET /api/2.0/settings/timezones
     - Returns the time zones of the server, with the IANA ID and the display name of each. The list always includes  UTC and is sorted by standard UTC offset, without daylight saving time. Requires a DocSpace admin, or the  confirmation token of the setup wizard. Other signed-in users get 403. An invalid or expired token returns 401.  The call is read-only. It returns the whole list without paging. Use the returned `id` values where the portal  asks for a time zone.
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
     - returns: RequestBuilder<TimezoneArrayWrapper> 
     */
    open class func getTimeZonesWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TimezoneArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/timezones"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TimezoneArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the default folder
     
     See also:
     REST API Reference for saveDefaultFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-default-folder/
     - parameter defaultProductRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StudioDefaultPageSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveDefaultFolder(defaultProductRequestDto: DefaultProductRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StudioDefaultPageSettingsWrapper {
        return try await saveDefaultFolderWithRequestBuilder(defaultProductRequestDto: defaultProductRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the default folder
     
     See also:
     REST API Reference for saveDefaultFolder Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-default-folder/
     
     - PUT /api/2.0/settings/defaultfolder
     - Sets the section that opens first for the calling user, such as My documents, rooms, or favorites. Any  signed-in user can call it, including a guest. It does not change the setting of other users. The call changes  data. You can repeat it with the same body. It returns the saved setting. The call returns 400 for a missing  or unsupported type, or for My documents chosen by a guest.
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
     - parameter defaultProductRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StudioDefaultPageSettingsWrapper> 
     */
    open class func saveDefaultFolderWithRequestBuilder(defaultProductRequestDto: DefaultProductRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StudioDefaultPageSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/defaultfolder"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: defaultProductRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StudioDefaultPageSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the DNS settings
     
     See also:
     REST API Reference for saveDnsSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-dns-settings/
     - parameter dnsSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveDnsSettings(dnsSettingsRequestDto: DnsSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await saveDnsSettingsWithRequestBuilder(dnsSettingsRequestDto: dnsSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the DNS settings
     
     See also:
     REST API Reference for saveDnsSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-dns-settings/
     
     - PUT /api/2.0/settings/dns
     - Sets a custom domain for the portal on a Standalone installation, or removes it. The portal address then  changes to that domain. If `enable` is false or the name is empty, the call removes the custom domain. On  SaaS, the call returns 415. Requires the EditPortalSettings permission, which the portal owner and DocSpace  admins have. Other callers get 403. The call changes data. Do not repeat it with the same domain. You can repeat  a removal. After the change, CSP settings that named the old domain name the new one. The call returns 400 if  `dnsName` is not a valid domain name, or is too short or too long. A reserved name or the name of another  portal also returns 400. If the installation hides this section, the call returns 402.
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
     - parameter dnsSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func saveDnsSettingsWithRequestBuilder(dnsSettingsRequestDto: DnsSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/dns"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: dnsSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the mail domain settings
     
     See also:
     REST API Reference for saveMailDomainSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-mail-domain-settings/
     - parameter mailDomainSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveMailDomainSettings(mailDomainSettingsRequestDto: MailDomainSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await saveMailDomainSettingsWithRequestBuilder(mailDomainSettingsRequestDto: mailDomainSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the mail domain settings
     
     See also:
     REST API Reference for saveMailDomainSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-mail-domain-settings/
     
     - POST /api/2.0/settings/maildomainsettings
     - Changes the trusted mail domains of the portal. People with an email address in these domains can join the  portal without an invitation. The `type` value picks the mode: no trusted domains, the domains of `domains`,  or any domain. Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have.  Other callers get 403. The call changes data. You can repeat it with the same body. For the `Custom` mode, the  call trims and lowercases each domain. For other modes, it ignores `domains`. It returns a confirmation text,  not the saved settings. To read them, use `GET api/2.0/settings`. The call returns 400 for a missing field, an  empty `Custom` list, or an empty or malformed domain. In that case, it saves nothing.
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
     - parameter mailDomainSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func saveMailDomainSettingsWithRequestBuilder(mailDomainSettingsRequestDto: MailDomainSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/maildomainsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: mailDomainSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save a color theme
     
     See also:
     REST API Reference for savePortalColorTheme Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-portal-color-theme/
     - parameter customColorThemesSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: CustomColorThemesSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func savePortalColorTheme(customColorThemesSettingsRequestDto: CustomColorThemesSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CustomColorThemesSettingsWrapper {
        return try await savePortalColorThemeWithRequestBuilder(customColorThemesSettingsRequestDto: customColorThemesSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save a color theme
     
     See also:
     REST API Reference for savePortalColorTheme Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-portal-color-theme/
     
     - PUT /api/2.0/settings/colortheme
     - Adds or changes a custom color theme of the portal, or selects the theme that the portal uses. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data. With `theme`, the call changes the theme with the same ID or adds a new one. A repeated  call with a theme ID of 0 adds another theme. A built-in theme ID also adds a new theme and keeps the built-in  one. If the portal already has `limit` themes, the call skips a new theme and returns no error. So compare the  returned `themes` with what you sent. With `selected`, the call applies the theme with that ID. It ignores an  ID that no theme has. It returns all themes and the selected one.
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
     - parameter customColorThemesSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<CustomColorThemesSettingsWrapper> 
     */
    open class func savePortalColorThemeWithRequestBuilder(customColorThemesSettingsRequestDto: CustomColorThemesSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CustomColorThemesSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/colortheme"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: customColorThemesSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CustomColorThemesSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Set the AI access settings
     
     See also:
     REST API Reference for setTenantAiAccessSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-ai-access-settings/
     - parameter tenantAiAccessSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantAiAccessSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func setTenantAiAccessSettings(tenantAiAccessSettingsRequestDto: TenantAiAccessSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantAiAccessSettingsWrapper {
        return try await setTenantAiAccessSettingsWithRequestBuilder(tenantAiAccessSettingsRequestDto: tenantAiAccessSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Set the AI access settings
     
     See also:
     REST API Reference for setTenantAiAccessSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/set-tenant-ai-access-settings/
     
     - POST /api/2.0/settings/ai-access
     - Turns AI features on or off for the whole portal: chat, agents, and vectorization. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call changes data. You can repeat it with the same body. Turning AI off hides the AI agents and AI rooms  folders from all users. AI rooms and their files then return 403, and AI chat operations stop working. The  call deletes nothing, so turning AI on again restores access. It returns the saved setting.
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
     - parameter tenantAiAccessSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantAiAccessSettingsWrapper> 
     */
    open class func setTenantAiAccessSettingsWithRequestBuilder(tenantAiAccessSettingsRequestDto: TenantAiAccessSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantAiAccessSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/ai-access"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantAiAccessSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantAiAccessSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update the email activation settings
     
     See also:
     REST API Reference for updateEmailActivationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-email-activation-settings/
     - parameter emailActivationSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: EmailActivationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateEmailActivationSettings(emailActivationSettingsRequestDto: EmailActivationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> EmailActivationSettingsWrapper {
        return try await updateEmailActivationSettingsWithRequestBuilder(emailActivationSettingsRequestDto: emailActivationSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update the email activation settings
     
     See also:
     REST API Reference for updateEmailActivationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-email-activation-settings/
     
     - PUT /api/2.0/settings/emailactivation
     - Sets whether the calling user sees the reminder to confirm their email address. Any signed-in user can call  it. It does not change the setting of other users. The call changes data. You can repeat it with the same  body. The call does not check whether the address is already confirmed. It returns the saved setting.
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
     - parameter emailActivationSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<EmailActivationSettingsWrapper> 
     */
    open class func updateEmailActivationSettingsWithRequestBuilder(emailActivationSettingsRequestDto: EmailActivationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<EmailActivationSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/emailactivation"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: emailActivationSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<EmailActivationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update the user invitation settings
     
     See also:
     REST API Reference for updateInvitationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-invitation-settings/
     - parameter tenantUserInvitationSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: TenantUserInvitationSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateInvitationSettings(tenantUserInvitationSettingsRequestDto: TenantUserInvitationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> TenantUserInvitationSettingsWrapper {
        return try await updateInvitationSettingsWithRequestBuilder(tenantUserInvitationSettingsRequestDto: tenantUserInvitationSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update the user invitation settings
     
     See also:
     REST API Reference for updateInvitationSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-invitation-settings/
     
     - PUT /api/2.0/settings/invitationsettings
     - Sets whether the portal allows invitations of new members and of guests. Requires the EditPortalSettings  permission, which the portal owner and DocSpace admins have. Other callers get 403. The call changes data. You  can repeat it with the same body. Turning invitations off blocks only new ones. Links already sent keep  working, and invited people stay. It returns the saved setting.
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
     - parameter tenantUserInvitationSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<TenantUserInvitationSettingsWrapper> 
     */
    open class func updateInvitationSettingsWithRequestBuilder(tenantUserInvitationSettingsRequestDto: TenantUserInvitationSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<TenantUserInvitationSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/invitationsettings"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: tenantUserInvitationSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<TenantUserInvitationSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
