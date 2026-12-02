# Vectali::BillingSummary

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **mode** | **String** |  |  |
| **available_plans** | **Array&lt;String&gt;** |  | [optional] |
| **free_exports** | [**BillingSummaryFreeExports**](BillingSummaryFreeExports.md) |  |  |
| **free_api_conversions** | [**BillingSummaryFreeExports**](BillingSummaryFreeExports.md) |  |  |
| **web_credits** | [**BillingSummaryWebCredits**](BillingSummaryWebCredits.md) |  |  |
| **api_credits** | [**BillingSummaryApiCredits**](BillingSummaryApiCredits.md) |  |  |
| **web_pro** | [**BillingSummaryWebPro**](BillingSummaryWebPro.md) |  |  |
| **api_starter** | [**BillingSummaryApiStarter**](BillingSummaryApiStarter.md) |  |  |
| **customer_portal_available** | **Boolean** |  |  |

## Example

```ruby
require 'vectali'

instance = Vectali::BillingSummary.new(
  mode: null,
  available_plans: null,
  free_exports: null,
  free_api_conversions: null,
  web_credits: null,
  api_credits: null,
  web_pro: null,
  api_starter: null,
  customer_portal_available: null
)
```

