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

open class PeoplePhotosApi {

    /**
     Create photo thumbnails
     
     See also:
     REST API Reference for createMemberPhotoThumbnails Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-member-photo-thumbnails/
     - parameter userId: (path) The profile whose avatar is cropped, taken from the route. Either the ID of the account or its user name is  accepted, and it has to be the calling account, because a profile photo can only be changed by its owner.      - parameter thumbnailsRequest: (body) The crop rectangle, and optionally the temporary image to crop. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThumbnailsDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func createMemberPhotoThumbnails(userId: String, thumbnailsRequest: ThumbnailsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThumbnailsDataWrapper {
        return try await createMemberPhotoThumbnailsWithRequestBuilder(userId: userId, thumbnailsRequest: thumbnailsRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Create photo thumbnails
     
     See also:
     REST API Reference for createMemberPhotoThumbnails Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/create-member-photo-thumbnails/
     
     - POST /api/2.0/people/{userId}/photo/thumbnails
     - Crops the avatar of your own profile and rebuilds all its thumbnail sizes.  This is the second step of changing an avatar by hand.  With `tmpFile`, the call crops the temporary image from `POST api/2.0/people/{userId}/photo` with `autosave`  off. Then it makes the result the main photo and deletes the temporary file.  Without `tmpFile`, the call crops the current photo of the profile again.  A `width` and `height` of 0 keep the whole image.  Any signed-in user can call it for their own profile only.  A call for another profile returns 403, even from a DocSpace admin.  The call changes data and replaces the previous crop.  You can repeat it without `tmpFile` and with new coordinates.  A repeated call with the same `tmpFile` returns 404.  The call returns the URLs of every size, as `GET api/2.0/people/{userId}/photo` does.  If no user has the ID or no temporary file has the name in `tmpFile`, the call returns 404. If `tmpFile` is  empty or not an image, the call returns 400. A too large image also returns 400.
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
     - parameter userId: (path) The profile whose avatar is cropped, taken from the route. Either the ID of the account or its user name is  accepted, and it has to be the calling account, because a profile photo can only be changed by its owner. 
     - parameter thumbnailsRequest: (body) The crop rectangle, and optionally the temporary image to crop. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThumbnailsDataWrapper> 
     */
    open class func createMemberPhotoThumbnailsWithRequestBuilder(userId: String, thumbnailsRequest: ThumbnailsRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThumbnailsDataWrapper> {
        var localVariablePath = "/api/2.0/people/{userId}/photo/thumbnails"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: thumbnailsRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThumbnailsDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Delete a user photo
     
     See also:
     REST API Reference for deleteMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-member-photo/
     - parameter userId: (path) The profile whose avatar the operation addresses, taken from the route. Either the ID of the account or its  user name is accepted. Reading a photo works for any account the caller may see, while deleting one only  works for the calling account itself. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThumbnailsDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func deleteMemberPhoto(userId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThumbnailsDataWrapper {
        return try await deleteMemberPhotoWithRequestBuilder(userId: userId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Delete a user photo
     
     See also:
     REST API Reference for deleteMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/delete-member-photo/
     
     - DELETE /api/2.0/people/{userId}/photo
     - Deletes the avatar of your own profile, so the profile shows the default image.  Any signed-in user can call it for their own profile only.  A call for another profile returns 403, even from a DocSpace admin.  The call deletes the stored image and all its sizes, and this cannot be undone.  You can repeat the call, even when the profile has no avatar.  It returns the URLs of every size, which now point to the default image.  To set a new avatar, use `POST api/2.0/people/{userId}/photo`.  If no user has the ID, the call returns 404.  Raises the `user.updated` webhook even when the profile had no avatar.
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
     - parameter userId: (path) The profile whose avatar the operation addresses, taken from the route. Either the ID of the account or its  user name is accepted. Reading a photo works for any account the caller may see, while deleting one only  works for the calling account itself. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThumbnailsDataWrapper> 
     */
    open class func deleteMemberPhotoWithRequestBuilder(userId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThumbnailsDataWrapper> {
        var localVariablePath = "/api/2.0/people/{userId}/photo"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThumbnailsDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "DELETE", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Get a user photo
     
     See also:
     REST API Reference for getMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-member-photo/
     - parameter userId: (path) The profile whose avatar the operation addresses, taken from the route. Either the ID of the account or its  user name is accepted. Reading a photo works for any account the caller may see, while deleting one only  works for the calling account itself. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThumbnailsDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func getMemberPhoto(userId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThumbnailsDataWrapper {
        return try await getMemberPhotoWithRequestBuilder(userId: userId, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Get a user photo
     
     See also:
     REST API Reference for getMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/get-member-photo/
     
     - GET /api/2.0/people/{userId}/photo
     - Returns the URLs of the avatar of a profile in every size the portal keeps.  Any signed-in user can call it for an account they can see.  If the caller cannot see the account, the call returns 403.  A guest sees only the accounts related to them.  The call is read-only.  A profile without its own avatar gets the URLs of the default image.  The URLs change with the avatar. Request them again before each use.  To change the avatar, use `POST api/2.0/people/{userId}/photo` for a file or  `PUT api/2.0/people/{userId}/photo` for a URL.  To delete it, use `DELETE api/2.0/people/{userId}/photo`.  If no user has the ID, the call returns 404.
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
     - parameter userId: (path) The profile whose avatar the operation addresses, taken from the route. Either the ID of the account or its  user name is accepted. Reading a photo works for any account the caller may see, while deleting one only  works for the calling account itself. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThumbnailsDataWrapper> 
     */
    open class func getMemberPhotoWithRequestBuilder(userId: String, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThumbnailsDataWrapper> {
        var localVariablePath = "/api/2.0/people/{userId}/photo"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters: [String: any Sendable]? = nil

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            :
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThumbnailsDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "GET", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Update a user photo
     
     See also:
     REST API Reference for updateMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-member-photo/
     - parameter userId: (path) The profile whose avatar is replaced, taken from the route. Either the ID of the account or its user name is  accepted, and it has to be the calling account, because a profile photo can only be changed by its owner.      - parameter updatePhotoMemberRequest: (body) The address of the image to use as the new avatar. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: ThumbnailsDataWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func updateMemberPhoto(userId: String, updatePhotoMemberRequest: UpdatePhotoMemberRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> ThumbnailsDataWrapper {
        return try await updateMemberPhotoWithRequestBuilder(userId: userId, updatePhotoMemberRequest: updatePhotoMemberRequest, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Update a user photo
     
     See also:
     REST API Reference for updateMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/update-member-photo/
     
     - PUT /api/2.0/people/{userId}/photo
     - Sets the avatar of your own profile from an image that the portal downloads from the URL in `files`.  Any signed-in user can call it for their own profile only.  A call for another profile returns 403, even from a DocSpace admin.  The URL is absolute or relative to the portal.  It must use HTTPS. Only a request that came over HTTP may pass an HTTP URL.  The call changes data and replaces the avatar and all its sizes.  You can repeat it with the same body.  If `files` is the URL the profile already uses, the call keeps the current image.  To send the image bytes, use `POST api/2.0/people/{userId}/photo`.  To delete the avatar, use `DELETE api/2.0/people/{userId}/photo`.  If `files` is empty, the call returns 400.  It also returns 403 if the portal refuses the URL or the server behind it returns an error.  If no user has the ID, the call returns 404.  Raises the `user.updated` webhook on every call, even when `files` is the current avatar.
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
     - parameter userId: (path) The profile whose avatar is replaced, taken from the route. Either the ID of the account or its user name is  accepted, and it has to be the calling account, because a profile photo can only be changed by its owner. 
     - parameter updatePhotoMemberRequest: (body) The address of the image to use as the new avatar. 
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<ThumbnailsDataWrapper> 
     */
    open class func updateMemberPhotoWithRequestBuilder(userId: String, updatePhotoMemberRequest: UpdatePhotoMemberRequest, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<ThumbnailsDataWrapper> {
        var localVariablePath = "/api/2.0/people/{userId}/photo"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableParameters = JSONEncodingHelper.encodingParameters(forEncodableObject: updatePhotoMemberRequest, codableHelper: apiConfiguration.codableHelper)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "application/json",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<ThumbnailsDataWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "PUT", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }

    /**
     Upload a user photo
     
     See also:
     REST API Reference for uploadMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-member-photo/
     - parameter userId: (path) The profile whose avatar is uploaded, taken from the route. Either the ID of the account or its user name is  accepted, and it has to be the calling account, because a profile photo can only be changed by its owner.      - parameter file: (form) The image itself, sent as a multipart form field. It has to be a raster format the portal can read and stay  within the portal limit on image size; sending no file makes the operation answer with `success` false rather  than an error status.      - parameter autosave: (form) Set it to true to make the uploaded image the avatar right away. With the default false the image is only  stored as a temporary file whose name comes back in `data`, and it has to be passed to  `POST api/2.0/people/{userId}/photo/thumbnails` to take effect. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: FileUploadResultWrapper
     */
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    open class func uploadMemberPhoto(userId: String, file: URL, autosave: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FileUploadResultWrapper {
        return try await uploadMemberPhotoWithRequestBuilder(userId: userId, file: file, autosave: autosave, apiConfiguration: apiConfiguration).execute().body
    }

    /**
     Upload a user photo
     
     See also:
     REST API Reference for uploadMemberPhoto Operation
     https://api.onlyoffice.com/docspace/api-backend/usage-api/upload-member-photo/
     
     - POST /api/2.0/people/{userId}/photo
     - Uploads an image as the avatar of your own profile, or as a temporary file.  With `autosave` set to true, the image immediately becomes the avatar.  The call builds all its sizes and returns their URLs in `data`.  Each URL has a `hash` parameter that changes with the avatar. So an app can cache these URLs.  With `autosave` false, the call only saves a temporary file and returns it in `data`.  Pass this value as `tmpFile` to `POST api/2.0/people/{userId}/photo/thumbnails` to choose the crop.  The profile does not change until that call succeeds.  Any signed-in user can call it for their own profile only.  A call for another profile gets 200 with `success` set to false.  With `autosave` true, the call changes data. You can repeat it with the same file.  The image must be PNG or JPEG and fit the image size limit.  The call reports every error in the body, with the status 200.  It sets `success` to false and puts the reason in `message`.  This covers a missing file, a wrong format, and a too large image.  So check `success`, not the status.  Raises the `user.updated` webhook only when `autosave` is true and the image is saved to the profile.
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
     - parameter userId: (path) The profile whose avatar is uploaded, taken from the route. Either the ID of the account or its user name is  accepted, and it has to be the calling account, because a profile photo can only be changed by its owner. 
     - parameter file: (form) The image itself, sent as a multipart form field. It has to be a raster format the portal can read and stay  within the portal limit on image size; sending no file makes the operation answer with `success` false rather  than an error status. 
     - parameter autosave: (form) Set it to true to make the uploaded image the avatar right away. With the default false the image is only  stored as a temporary file whose name comes back in `data`, and it has to be passed to  `POST api/2.0/people/{userId}/photo/thumbnails` to take effect. (optional)
     - parameter apiConfiguration: The configuration for the http request.
     - returns: RequestBuilder<FileUploadResultWrapper> 
     */
    open class func uploadMemberPhotoWithRequestBuilder(userId: String, file: URL, autosave: Bool? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) -> RequestBuilder<FileUploadResultWrapper> {
        var localVariablePath = "/api/2.0/people/{userId}/photo"
        let userIdPreEscape = "\(APIHelper.mapValueToPathItem(userId))"
        let userIdPostEscape = userIdPreEscape.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        localVariablePath = localVariablePath.replacingOccurrences(of: "{userId}", with: userIdPostEscape, options: .literal, range: nil)
        let localVariableURLString = apiConfiguration.basePath + localVariablePath
        let localVariableFormParams: [String: (any Sendable)?] = [
            "file": file.asParameter(codableHelper: apiConfiguration.codableHelper),
            "autosave": autosave?.asParameter(codableHelper: apiConfiguration.codableHelper),
        ]

        let localVariableNonNullParameters = APIHelper.rejectNil(localVariableFormParams)
        let localVariableParameters = APIHelper.convertBoolToString(localVariableNonNullParameters)

        let localVariableUrlComponents = URLComponents(string: localVariableURLString)

        let localVariableNillableHeaders: [String: (any Sendable)?] = [
            "Content-Type": "multipart/form-data",
        ]

        let localVariableHeaderParameters = APIHelper.rejectNilHeaders(localVariableNillableHeaders)

        let localVariableRequestBuilder: RequestBuilder<FileUploadResultWrapper>.Type = apiConfiguration.requestBuilderFactory.getBuilder()

        return localVariableRequestBuilder.init(method: "POST", URLString: (localVariableUrlComponents?.string ?? localVariableURLString), parameters: localVariableParameters, headers: localVariableHeaderParameters, requiresAuthentication: true, apiConfiguration: apiConfiguration)
    }
}
