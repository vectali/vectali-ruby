# Vectali::DefaultApi

All URIs are relative to *https://api.vectali.com*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**convert_image**](DefaultApi.md#convert_image) | **POST** /api/v1/vectorize | Convert a PNG, JPG, GIF, BMP or WebP into SVG |
| [**get_allowance**](DefaultApi.md#get_allowance) | **GET** /api/v1/billing | Read current account allowance |
| [**get_vector**](DefaultApi.md#get_vector) | **GET** /api/v1/files/{conversion_id}/{format} | Download an owned vector as SVG, PDF, EPS or DXF |
| [**health**](DefaultApi.md#health) | **GET** /health | Check service availability |


## convert_image

> <Conversion> convert_image(image, opts)

Convert a PNG, JPG, GIF, BMP or WebP into SVG

Use for user-requested vectorization. Maximum 10 MiB and 4000000 pixels (4096 per side). Requires remaining monthly API allowance or granted API credits. One successful request consumes one conversion. Reuse the same Idempotency-Key and image when retrying. Processing can take up to 240 seconds. Plan-based limits are shared across API keys, browser sessions, legacy routes and MCP. Starter permits 60 requests/minute, 6 conversion/export attempts/minute and one concurrent engine job; larger plans permit 120–300 requests/minute, 12–60 engine attempts/minute and two concurrent engine jobs. See x-vectali-plan-limits and https://vectali.com/docs/api-lifecycle/#rate-limits. PDF/EPS/DXF exports share the engine budget; saved SVG downloads do not. Attempts, including invalid requests and completed retries, count toward the minute budget. RateLimit-Limit, RateLimit-Remaining, RateLimit-Reset and RateLimit-Scope identify the applicable window; Retry-After accompanies 429. Concurrency limits return concurrency_limited and X-Concurrency-Limit. Photos and tiny details may need manual cleanup.

### Examples

```ruby
require 'time'
require 'vectali'
# setup authorization
Vectali.configure do |config|
  # Configure Bearer authorization (Vectali API key): ApiKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Vectali::DefaultApi.new
image = File.new('/path/to/some/file') # File | PNG, JPG, GIF, BMP or WebP, up to 10485760 bytes and 4000000 pixels (4096 per side).
opts = {
  idempotency_key: 'idempotency_key_example' # String | Recommended: reuse the same key with identical image bytes when retrying. Different bytes with a completed key return 409 idempotency_conflict. Omission creates a fresh key per call.
}

begin
  # Convert a PNG, JPG, GIF, BMP or WebP into SVG
  result = api_instance.convert_image(image, opts)
  p result
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->convert_image: #{e}"
end
```

#### Using the convert_image_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Conversion>, Integer, Hash)> convert_image_with_http_info(image, opts)

```ruby
begin
  # Convert a PNG, JPG, GIF, BMP or WebP into SVG
  data, status_code, headers = api_instance.convert_image_with_http_info(image, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Conversion>
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->convert_image_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **image** | **File** | PNG, JPG, GIF, BMP or WebP, up to 10485760 bytes and 4000000 pixels (4096 per side). |  |
| **idempotency_key** | **String** | Recommended: reuse the same key with identical image bytes when retrying. Different bytes with a completed key return 409 idempotency_conflict. Omission creates a fresh key per call. | [optional] |

### Return type

[**Conversion**](Conversion.md)

### Authorization

[ApiKey](../README.md#ApiKey)

### HTTP request headers

- **Content-Type**: multipart/form-data
- **Accept**: application/json


## get_allowance

> <BillingSummary> get_allowance

Read current account allowance

Read monthly API allowance (apiStarter.remaining), free lifetime API trial conversions (freeApiConversions.remaining), and total non-subscription API credits (apiCredits.available, which combines free trial conversions and apiCredits.granted). Total available conversions is apiStarter.remaining + apiCredits.available; free trials and granted credits work without a subscription. No purchases or changes. Account request limits depend on the active API plan and are shared with legacy routes and MCP; see x-vectali-plan-limits.

### Examples

```ruby
require 'time'
require 'vectali'
# setup authorization
Vectali.configure do |config|
  # Configure Bearer authorization (Vectali API key): ApiKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Vectali::DefaultApi.new

begin
  # Read current account allowance
  result = api_instance.get_allowance
  p result
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->get_allowance: #{e}"
end
```

#### Using the get_allowance_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<BillingSummary>, Integer, Hash)> get_allowance_with_http_info

```ruby
begin
  # Read current account allowance
  data, status_code, headers = api_instance.get_allowance_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <BillingSummary>
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->get_allowance_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**BillingSummary**](BillingSummary.md)

### Authorization

[ApiKey](../README.md#ApiKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## get_vector

> File get_vector(conversion_id, format)

Download an owned vector as SVG, PDF, EPS or DXF

Export the saved SVG after validating account ownership. Native PDF/EPS/DXF generation also shares the account engine-attempt and concurrency limits; saved SVG downloads need no engine slot. PDF preserves vector paint; EPS uses a white matte and simplifies mesh paint. DXF exports outlines in millimeters at 96 px/inch. Does not consume another conversion. Account request limits depend on the active API plan and are shared with legacy routes and MCP; see x-vectali-plan-limits.

### Examples

```ruby
require 'time'
require 'vectali'
# setup authorization
Vectali.configure do |config|
  # Configure Bearer authorization (Vectali API key): ApiKey
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = Vectali::DefaultApi.new
conversion_id = '38400000-8cf0-11bd-b23e-10b96e4ef00d' # String | 
format = 'svg' # String | 

begin
  # Download an owned vector as SVG, PDF, EPS or DXF
  result = api_instance.get_vector(conversion_id, format)
  p result
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->get_vector: #{e}"
end
```

#### Using the get_vector_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(File, Integer, Hash)> get_vector_with_http_info(conversion_id, format)

```ruby
begin
  # Download an owned vector as SVG, PDF, EPS or DXF
  data, status_code, headers = api_instance.get_vector_with_http_info(conversion_id, format)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => File
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->get_vector_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **conversion_id** | **String** |  |  |
| **format** | **String** |  |  |

### Return type

**File**

### Authorization

[ApiKey](../README.md#ApiKey)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: image/svg+xml, application/pdf, application/postscript, image/vnd.dxf, application/json


## health

> <Health200Response> health

Check service availability

Public service availability probe. Does not expose account information or run a conversion.

### Examples

```ruby
require 'time'
require 'vectali'

api_instance = Vectali::DefaultApi.new

begin
  # Check service availability
  result = api_instance.health
  p result
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->health: #{e}"
end
```

#### Using the health_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Health200Response>, Integer, Hash)> health_with_http_info

```ruby
begin
  # Check service availability
  data, status_code, headers = api_instance.health_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Health200Response>
rescue Vectali::ApiError => e
  puts "Error when calling DefaultApi->health_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**Health200Response**](Health200Response.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

