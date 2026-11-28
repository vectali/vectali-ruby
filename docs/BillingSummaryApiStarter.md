# Vectali::BillingSummaryApiStarter

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **plan** | **String** |  | [optional] |
| **active** | **Boolean** |  |  |
| **status** | **String** |  |  |
| **limit** | **Integer** |  |  |
| **used** | **Integer** |  |  |
| **remaining** | **Integer** |  |  |
| **current_period_start** | **String** |  |  |
| **current_period_end** | **String** |  |  |
| **cancel_at_period_end** | **Boolean** |  |  |

## Example

```ruby
require 'vectali'

instance = Vectali::BillingSummaryApiStarter.new(
  plan: null,
  active: null,
  status: null,
  limit: null,
  used: null,
  remaining: null,
  current_period_start: null,
  current_period_end: null,
  cancel_at_period_end: null
)
```

