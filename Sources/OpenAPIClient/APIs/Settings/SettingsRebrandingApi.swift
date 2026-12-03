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

open class SettingsRebrandingApi {

    /**
     Delete the additional white label settings
     
     See also:
     REST API Reference for deleteAdditionalWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-additional-white-label-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AdditionalResourcesWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteAdditionalWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AdditionalResourcesWrapper {
        return try await deleteAdditionalWhiteLabelSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete the additional white label settings
     
     See also:
     REST API Reference for deleteAdditionalWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-additional-white-label-settings/
     
     - DELETE /api/2.0/settings/rebranding/additional
     - Deletes the stored resource flags of the installation and brings back the built-in set. The interface then  shows the help and community resources as it does by default. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. Only a self-hosted installation  without limited space access allows the call. Elsewhere, including a SaaS portal, it returns 403. Unlike the  save call, it works without a plan that includes customization. The call cannot be undone. To get the old  flags back, save them again. You can repeat it. The call returns the built-in flags that are now in effect.  The reset reaches every portal of the installation. To reset the company details, use  `DELETE api/2.0/settings/rebranding/company`.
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
     - returns: RequestBuilder<AdditionalResourcesWrapper> 
     */
    open class func deleteAdditionalWhiteLabelSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AdditionalResourcesWrapper> {
        let localVariablePath = "/api/2.0/settings/rebranding/additional"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AdditionalResourcesWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete the company white label settings
     
     See also:
     REST API Reference for deleteCompanyWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-company-white-label-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: LicensorDetailsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteCompanyWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicensorDetailsWrapper {
        return try await deleteCompanyWhiteLabelSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete the company white label settings
     
     See also:
     REST API Reference for deleteCompanyWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-company-white-label-settings/
     
     - DELETE /api/2.0/settings/rebranding/company
     - Deletes the stored company details of the installation and brings back the built-in ONLYOFFICE ones. The About  page and letters then show the original vendor. Requires the EditPortalSettings permission, which the portal  owner and DocSpace admins have. Other callers get 403. Only a self-hosted installation without limited space  access allows the call. Elsewhere, including a SaaS portal, it returns 403. Unlike the save call, it works  without a plan that includes customization. The call cannot be undone. To get the old details back, save them  again. You can repeat it. The call returns the built-in details that are now in effect. The reset reaches  every portal of the installation. To reset the help links, use  `DELETE api/2.0/settings/rebranding/additional`.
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
     - returns: RequestBuilder<LicensorDetailsWrapper> 
     */
    open class func deleteCompanyWhiteLabelSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<LicensorDetailsWrapper> {
        let localVariablePath = "/api/2.0/settings/rebranding/company"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<LicensorDetailsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the additional white label settings
     
     See also:
     REST API Reference for getAdditionalWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-additional-white-label-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: AdditionalWhiteLabelSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getAdditionalWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> AdditionalWhiteLabelSettingsWrapper {
        return try await getAdditionalWhiteLabelSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the additional white label settings
     
     See also:
     REST API Reference for getAdditionalWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-additional-white-label-settings/
     
     - GET /api/2.0/settings/rebranding/additional
     - Returns which help and community resources the interface may show. An app hides the entries whose flags are  `false`. Any signed-in user can call it, even when the portal payment has lapsed. The call is read-only. The  flags apply to the whole installation, so all its portals return the same values. They do not depend on the  permissions of the caller. The answer does not include the addresses of the entries. To change the flags, use  `POST api/2.0/settings/rebranding/additional`.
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
     - returns: RequestBuilder<AdditionalWhiteLabelSettingsWrapper> 
     */
    open class func getAdditionalWhiteLabelSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<AdditionalWhiteLabelSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/rebranding/additional"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<AdditionalWhiteLabelSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the company white label settings
     
     See also:
     REST API Reference for getCompanyWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-company-white-label-settings/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: CompanyWhiteLabelSettingsWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getCompanyWhiteLabelSettings(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> CompanyWhiteLabelSettingsWrapper {
        return try await getCompanyWhiteLabelSettingsWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the company white label settings
     
     See also:
     REST API Reference for getCompanyWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-company-white-label-settings/
     
     - GET /api/2.0/settings/rebranding/company
     - Returns the company details that the About page and letters show as the vendor. This is the form the settings  page edits. Any signed-in user can call it, even when the portal payment has lapsed. The call is read-only.  The details apply to the whole installation, so all its portals return the same values. The answer has a  `Last-Modified` header. Send that value in `If-Modified-Since` to check for changes. If nothing changed, the  call returns 304 with an empty body. To show both a reseller and the original vendor, use  `GET api/2.0/settings/companywhitelabel`. To change the details, use  `POST api/2.0/settings/rebranding/company`.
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
     - returns: RequestBuilder<CompanyWhiteLabelSettingsWrapper> 
     */
    open class func getCompanyWhiteLabelSettingsWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<CompanyWhiteLabelSettingsWrapper> {
        let localVariablePath = "/api/2.0/settings/rebranding/company"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<CompanyWhiteLabelSettingsWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check the white label availability
     
     See also:
     REST API Reference for getEnableWhitelabel Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-enable-whitelabel/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getEnableWhitelabel(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await getEnableWhitelabelWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the white label availability
     
     See also:
     REST API Reference for getEnableWhitelabel Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-enable-whitelabel/
     
     - GET /api/2.0/settings/enablewhitelabel
     - Returns whether the current portal can change its branding. Requires the EditPortalSettings permission, which  the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The answer is `true`  only if the installation does not hide branding and the portal plan includes customization. If it is `false`,  every branding save call returns 402. This includes the logo and logo text saves under  `api/2.0/settings/whitelabel`. It also includes the company and help link saves under  `api/2.0/settings/rebranding`. The restore and delete calls work in both cases. The installation-wide branding  also needs a self-hosted installation, which this answer does not check.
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
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func getEnableWhitelabelWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/enablewhitelabel"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check the default logo text
     
     See also:
     REST API Reference for getIsDefaultWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-white-label-logo-text/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: IsDefaultWhiteLabelLogosWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getIsDefaultWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IsDefaultWhiteLabelLogosWrapper {
        return try await getIsDefaultWhiteLabelLogoTextWithRequestBuilder(isDark: isDark, isDefault: isDefault, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the default logo text
     
     See also:
     REST API Reference for getIsDefaultWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-white-label-logo-text/
     
     - GET /api/2.0/settings/whitelabel/logotext/isdefault
     - Returns whether the current portal has no logo text of its own. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. The call is read-only. The answer has  `name` set to `logotext`. Its `default` is `true` while the portal has no stored text. Saving `ONLYOFFICE`  itself clears the setting, so `default` stays `true`. After `POST api/2.0/settings/whitelabel/logotext/save`  with another text, `default` becomes `false`. After `PUT api/2.0/settings/whitelabel/logotext/restore`, it  becomes `true` again. With `isDefault=true`, the call checks the installation-wide default text instead. To  check the logos, use `GET api/2.0/settings/whitelabel/logos/isdefault`.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<IsDefaultWhiteLabelLogosWrapper> 
     */
    open class func getIsDefaultWhiteLabelLogoTextWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<IsDefaultWhiteLabelLogosWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logotext/isdefault"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<IsDefaultWhiteLabelLogosWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Check the default white label logos
     
     See also:
     REST API Reference for getIsDefaultWhiteLabelLogos Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-white-label-logos/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: IsDefaultWhiteLabelLogosArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getIsDefaultWhiteLabelLogos(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> IsDefaultWhiteLabelLogosArrayWrapper {
        return try await getIsDefaultWhiteLabelLogosWithRequestBuilder(isDark: isDark, isDefault: isDefault, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Check the default white label logos
     
     See also:
     REST API Reference for getIsDefaultWhiteLabelLogos Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-is-default-white-label-logos/
     
     - GET /api/2.0/settings/whitelabel/logos/isdefault
     - Returns whether each logo slot of the current portal has no image of its own and shows the installation default.  Requires the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get  403. The call is read-only. The list includes the notification slot 8. So it has one entry more than `GET  api/2.0/settings/whitelabel/logos`. Each entry has the slot name in `name`. Its `default` is `true` until the  portal stores an image for the slot in either theme. Slot 8 always has the same `default` as the login-page slot  2. With `isDefault=true`, the call checks the installation-wide default logos instead. To get the logo URLs, use  `GET api/2.0/settings/whitelabel/logos`. To check the logo text, use `GET  api/2.0/settings/whitelabel/logotext/isdefault`.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<IsDefaultWhiteLabelLogosArrayWrapper> 
     */
    open class func getIsDefaultWhiteLabelLogosWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<IsDefaultWhiteLabelLogosArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logos/isdefault"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<IsDefaultWhiteLabelLogosArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the licensor data
     
     See also:
     REST API Reference for getLicensorData Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-licensor-data/

     - parameter apiConfiguration: The configuration for the http request.
     - returns: LicensorDetailsArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getLicensorData(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> LicensorDetailsArrayWrapper {
        return try await getLicensorDataWithRequestBuilder(apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the licensor data
     
     See also:
     REST API Reference for getLicensorData Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-licensor-data/
     
     - GET /api/2.0/settings/companywhitelabel
     - Returns the licensor details that the About page and letters show as the vendor. Any signed-in user can call  it. The call is read-only. The first item holds the details in effect. A reseller can replace them without  marking its details as the licensor. Then a second item holds the built-in ONLYOFFICE details, so the page can  show both. A single item means there is nothing else to show. The details apply to the whole installation, so  all its portals return the same list. To read the details in the form the settings page edits, use  `GET api/2.0/settings/rebranding/company`. To change them, use `POST api/2.0/settings/rebranding/company`.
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
     - returns: RequestBuilder<LicensorDetailsArrayWrapper> 
     */
    open class func getLicensorDataWithRequestBuilder(apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<LicensorDetailsArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/companywhitelabel"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<LicensorDetailsArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the white label logo text
     
     See also:
     REST API Reference for getWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-white-label-logo-text/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: StringWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> StringWrapper {
        return try await getWhiteLabelLogoTextWithRequestBuilder(isDark: isDark, isDefault: isDefault, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the white label logo text
     
     See also:
     REST API Reference for getWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-white-label-logo-text/
     
     - GET /api/2.0/settings/whitelabel/logotext
     - Returns the logo text of the current portal. The answer is a string, not an object. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. The  call is read-only. If the portal has no stored text, the call returns `ONLYOFFICE`, even if the installation  default differs. To learn whether a text is stored, use `GET api/2.0/settings/whitelabel/logotext/isdefault`.  With `isDefault=true`, the call returns the installation-wide default text instead. The text is the same for  every user and is not translated. To get public branding without signing in, use  `GET api/2.0/settings/whitelabel/logos`.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<StringWrapper> 
     */
    open class func getWhiteLabelLogoTextWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<StringWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logotext"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<StringWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get the white label logos
     
     See also:
     REST API Reference for getWhiteLabelLogos Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-white-label-logos/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: WhiteLabelItemArrayWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getWhiteLabelLogos(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> WhiteLabelItemArrayWrapper {
        return try await getWhiteLabelLogosWithRequestBuilder(isDark: isDark, isDefault: isDefault, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get the white label logos
     
     See also:
     REST API Reference for getWhiteLabelLogos Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-white-label-logos/
     
     - GET /api/2.0/settings/whitelabel/logos
     - Returns the logo slots of the current portal with the image URLs to show. Anyone can call it without signing in.  The call takes the portal from the request address. The call is read-only. Each item has the slot number in  `type`, its name, its image size, and the URLs in `path`. If `isDark` is `true`, the call fills only `dark`. If  `isDark` is `false`, it fills only `light`. Without `isDark`, the call fills both URLs. Then `dark` is empty for  a slot without a separate dark image. The list leaves out the notification slot 8, which only letters use. With  `isDefault=true`, the call returns the installation-wide default logos instead. To learn which slots have no  image of the portal's own, use `GET api/2.0/settings/whitelabel/logos/isdefault`.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<WhiteLabelItemArrayWrapper> 
     */
    open class func getWhiteLabelLogosWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<WhiteLabelItemArrayWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logos"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<WhiteLabelItemArrayWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Restore the white label logo text
     
     See also:
     REST API Reference for restoreWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-white-label-logo-text/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func restoreWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await restoreWhiteLabelLogoTextWithRequestBuilder(isDark: isDark, isDefault: isDefault, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Restore the white label logo text
     
     See also:
     REST API Reference for restoreWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-white-label-logo-text/
     
     - PUT /api/2.0/settings/whitelabel/logotext/restore
     - Clears the logo text of the current portal. The portal then shows the built-in `ONLYOFFICE` again. Requires  the EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403.  Unlike the save call, it works without a plan that includes customization. The call cannot be undone. To get  the old text back, save it again. You can repeat the call, and it returns `true` each time. It does not change  logo images. To reset them, use `PUT api/2.0/settings/whitelabel/logos/restore`. With `isDefault=true`, the  call clears the installation-wide default text instead. Only a self-hosted installation without limited space  access allows this. Elsewhere the call returns 403.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func restoreWhiteLabelLogoTextWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logotext/restore"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Restore the white label logos
     
     See also:
     REST API Reference for restoreWhiteLabelLogos Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-white-label-logos/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func restoreWhiteLabelLogos(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await restoreWhiteLabelLogosWithRequestBuilder(isDark: isDark, isDefault: isDefault, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Restore the white label logos
     
     See also:
     REST API Reference for restoreWhiteLabelLogos Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/restore-white-label-logos/
     
     - PUT /api/2.0/settings/whitelabel/logos/restore
     - Deletes all logo images of the current portal and brings back the built-in ones. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. Unlike  the save calls, it works without a plan that includes customization. The call deletes the stored image files,  so it cannot be undone. To get the images back, upload them again with  `POST api/2.0/settings/whitelabel/logos/save`. You can repeat the call, and it returns `true` each time. It  resets all slots together, not one by one. For a portal, it also resets the logo of older letter templates. It  does not change the logo text. To reset the text, use `PUT api/2.0/settings/whitelabel/logotext/restore`. With  `isDefault=true`, the call resets the installation-wide default logos instead. Only a self-hosted installation  without limited space access allows this. Elsewhere the call returns 403.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func restoreWhiteLabelLogosWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logos/restore"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the additional white label settings
     
     See also:
     REST API Reference for saveAdditionalWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-additional-white-label-settings/
     - parameter additionalWhiteLabelSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveAdditionalWhiteLabelSettings(additionalWhiteLabelSettingsRequestDto: AdditionalWhiteLabelSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await saveAdditionalWhiteLabelSettingsWithRequestBuilder(additionalWhiteLabelSettingsRequestDto: additionalWhiteLabelSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the additional white label settings
     
     See also:
     REST API Reference for saveAdditionalWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-additional-white-label-settings/
     
     - POST /api/2.0/settings/rebranding/additional
     - Changes which help and community resources the interface shows. The `settings` object replaces the whole set,  so send every flag. The call stores a missing flag as `false`. Requires the EditPortalSettings permission,  which the portal owner and DocSpace admins have. Other callers get 403. Only a self-hosted installation  without limited space access allows the call. Elsewhere, including a SaaS portal, it returns 403. If the plan  has no customization or the installation hides branding, the call returns 402. The flags apply to the whole  installation and reach all its portals. They control only whether entries show, not their addresses. The call  changes data and returns `true`. You can repeat it with the same body. To undo the call, use  `DELETE api/2.0/settings/rebranding/additional`. If `settings` is missing, the call returns 400.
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
     - parameter additionalWhiteLabelSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func saveAdditionalWhiteLabelSettingsWithRequestBuilder(additionalWhiteLabelSettingsRequestDto: AdditionalWhiteLabelSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/rebranding/additional"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: additionalWhiteLabelSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the company white label settings
     
     See also:
     REST API Reference for saveCompanyWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-company-white-label-settings/
     - parameter companyWhiteLabelSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveCompanyWhiteLabelSettings(companyWhiteLabelSettingsRequestDto: CompanyWhiteLabelSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await saveCompanyWhiteLabelSettingsWithRequestBuilder(companyWhiteLabelSettingsRequestDto: companyWhiteLabelSettingsRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the company white label settings
     
     See also:
     REST API Reference for saveCompanyWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-company-white-label-settings/
     
     - POST /api/2.0/settings/rebranding/company
     - Changes the company details that the About page and letters show as the vendor. The `settings` object replaces  the whole set, so send every field. Requires the EditPortalSettings permission, which the portal owner and  DocSpace admins have. Other callers get 403. Only a self-hosted installation without limited space access  allows the call. Elsewhere, including a SaaS portal, it returns 403. If the plan has no customization or the  installation hides branding, the call returns 402. The details apply to the whole installation and reach all  its portals. The call always stores `isLicensor` as `false`. It stores `hideAbout` only if the plan includes  branding. The call changes data and returns `true`. You can repeat it with the same body. To undo the call,  use `DELETE api/2.0/settings/rebranding/company`. The call returns 400 if `settings`, `email`, or `site` is  missing or not valid.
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
     - parameter companyWhiteLabelSettingsRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func saveCompanyWhiteLabelSettingsWithRequestBuilder(companyWhiteLabelSettingsRequestDto: CompanyWhiteLabelSettingsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/rebranding/company"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: companyWhiteLabelSettingsRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the white label logo text
     
     See also:
     REST API Reference for saveWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-logo-text/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)     - parameter whiteLabelRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveWhiteLabelLogoText(isDark: Bool? = nil, isDefault: Bool? = nil, whiteLabelRequestDto: WhiteLabelRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await saveWhiteLabelLogoTextWithRequestBuilder(isDark: isDark, isDefault: isDefault, whiteLabelRequestDto: whiteLabelRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the white label logo text
     
     See also:
     REST API Reference for saveWhiteLabelLogoText Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-logo-text/
     
     - POST /api/2.0/settings/whitelabel/logotext/save
     - Changes the logo text of the current portal. The portal shows it next to or instead of a logo, on the login  page, in editors, and in letters. The call reads only `logoText` from the body. An empty or blank text, or  `ONLYOFFICE` itself, clears the setting. This has the same effect as  `PUT api/2.0/settings/whitelabel/logotext/restore`. Requires the EditPortalSettings permission, which the  portal owner and DocSpace admins have. Other callers get 403. If the plan has no customization or the  installation hides branding, the call returns 402. The call changes data and returns `true`. You can repeat it  with the same body. It does not change logo images and does not draw the text into them. With  `isDefault=true`, the call changes the installation-wide default text instead. Only a self-hosted installation  without limited space access allows this. Elsewhere the call returns 403. If the text is too long, the call  returns 400. To read the text, use `GET api/2.0/settings/whitelabel/logotext`.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter whiteLabelRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func saveWhiteLabelLogoTextWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, whiteLabelRequestDto: WhiteLabelRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logotext/save"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: whiteLabelRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the white label logos
     
     See also:
     REST API Reference for saveWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-settings/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)     - parameter whiteLabelRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveWhiteLabelSettings(isDark: Bool? = nil, isDefault: Bool? = nil, whiteLabelRequestDto: WhiteLabelRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await saveWhiteLabelSettingsWithRequestBuilder(isDark: isDark, isDefault: isDefault, whiteLabelRequestDto: whiteLabelRequestDto, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the white label logos
     
     See also:
     REST API Reference for saveWhiteLabelSettings Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-settings/
     
     - POST /api/2.0/settings/whitelabel/logos/save
     - Replaces logo images of the current portal. The portal shows them on the login page, in the menu, in editors,  and in letters. Each `logo` entry names a slot by its `type` number from  `GET api/2.0/settings/whitelabel/logos`. A slot left out of the request keeps its image. Only slots 1, 2, 6,  7, and 8 have a dark image. For other slots, the call ignores `dark`. Saving slot 2 also rebuilds the  notification logo, slot 8, from the light image. The call reads only `logo` from the body. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. If the  plan has no customization or the installation hides branding, the call returns 402. To check this first, use  `GET api/2.0/settings/enablewhitelabel`. The call changes data and returns `true`. You can repeat it with  base64 images. The call deletes a used temporary file, so a repeat must send that image again. To undo the  call, use `PUT api/2.0/settings/whitelabel/logos/restore`. With `isDefault=true`, the call changes the  installation-wide default logos instead. Only a self-hosted installation without limited space access allows  this. Elsewhere the call returns 403. The call also returns 400 if `logoText` is too long, although it does  not store the text. To upload image files, use `POST api/2.0/settings/whitelabel/logos/savefromfiles`.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter whiteLabelRequestDto: (body)  (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func saveWhiteLabelSettingsWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, whiteLabelRequestDto: WhiteLabelRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logos/save"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: whiteLabelRequestDto, codableHelper: apiConfiguration.codableHelper)

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Save the logos from files
     
     See also:
     REST API Reference for saveWhiteLabelSettingsFromFiles Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-settings-from-files/
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: BooleanWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func saveWhiteLabelSettingsFromFiles(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> BooleanWrapper {
        return try await saveWhiteLabelSettingsFromFilesWithRequestBuilder(isDark: isDark, isDefault: isDefault, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Save the logos from files
     
     See also:
     REST API Reference for saveWhiteLabelSettingsFromFiles Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/save-white-label-settings-from-files/
     
     - POST /api/2.0/settings/whitelabel/logos/savefromfiles
     - Replaces logo images of the current portal with files from a `multipart/form-data` request. The call ignores  form field names and reads each file name instead. A file name starts with the slot `type` number from  `GET api/2.0/settings/whitelabel/logos`. It ends with the image extension, as in `2.png`. A name that contains  `dark`, as in `2.dark.png`, sets the dark image of the slot. Only slots 1, 2, 6, 7, and 8 have a dark image.  For other slots, the call skips dark files. Slots without a file keep their image. Requires the  EditPortalSettings permission, which the portal owner and DocSpace admins have. Other callers get 403. A  request without files also returns 403. If the plan has no customization or the installation hides branding,  the call returns 402. The call changes data and returns `true`. You can repeat it with the same files. To undo  the call, use `PUT api/2.0/settings/whitelabel/logos/restore`. With `isDefault=true`, the call changes the  installation-wide default logos instead. Only a self-hosted installation without limited space access allows  this. Elsewhere the call returns 403. To send images as base64, use  `POST api/2.0/settings/whitelabel/logos/save`.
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
     - parameter isDark: (query) Which theme the answer is filled in for: `true` fills the dark image only, `false` the light one only.  Omitting it fills both, leaving the dark one empty for the slots that have no separate dark image. (optional)
     - parameter isDefault: (query) Whether the installation-wide default branding is addressed instead of this portal own. Writing the default  branding is only allowed on a self-hosted installation; elsewhere it is refused with 403. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<BooleanWrapper> 
     */
    open class func saveWhiteLabelSettingsFromFilesWithRequestBuilder(isDark: Bool? = nil, isDefault: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<BooleanWrapper> {
        let localVariablePath = "/api/2.0/settings/whitelabel/logos/savefromfiles"
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableQueryItems: [String: (wrappedValue: (any Sendable)?, isExplode: Bool)] = [
            "isDark": (wrappedValue: isDark?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
            "isDefault": (wrappedValue: isDefault?.asParameter(codableHelper: apiConfiguration.codableHelper), isExplode: true),
        ]
        var localVariableUrlComponents = URLComponents(string: localVariableURLString)
        localVariableUrlComponents?.queryItems = APIHelper.mapValuesToQueryItems(localVariableQueryItems)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<BooleanWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
