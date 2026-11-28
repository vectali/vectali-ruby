# Vectali::Conversion

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **svg** | **String** |  |  |
| **format** | **String** |  |  |
| **conversion_id** | **String** |  |  |
| **processing_ms** | **Integer** |  |  |
| **paths** | **Integer** | Artwork path count, excluding clipping paths, masks, definitions and seam helpers. Not a quality score. |  |
| **optimized_bytes** | **Integer** |  |  |
| **allowance_used_this_call** | **Integer** |  | [optional] |
| **reused_result** | **Boolean** |  | [optional] |

## Example

```ruby
require 'vectali'

instance = Vectali::Conversion.new(
  svg: null,
  format: null,
  conversion_id: null,
  processing_ms: null,
  paths: null,
  optimized_bytes: null,
  allowance_used_this_call: null,
  reused_result: null
)
```

