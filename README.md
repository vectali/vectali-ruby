<a href="https://vectali.com">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/vectali/.github/main/assets/vectali-logo-dark.svg#gh-dark-mode-only">
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/vectali/.github/main/assets/vectali-logo-light.svg#gh-light-mode-only">
    <img alt="Vectali" width="240" src="https://raw.githubusercontent.com/vectali/.github/main/assets/vectali-logo-light.svg">
  </picture>
</a>

# Vectali Ruby SDK

Official Ruby client for converting raster artwork to clean SVG, PDF, EPS, and DXF vectors. Requires Ruby 3.2+ and Bundler 4.

[Documentation](https://vectali.com/docs/) · [Code Examples](https://vectali.com/docs/code-examples/) · [API Keys](https://app.vectali.com/api) · [Pricing](https://vectali.com/pricing/#api) · [API Reference](./REFERENCE.md)

## Install

Install from this GitHub release (`v0.3.1`):

```bash
git clone --branch v0.3.1 https://github.com/vectali/vectali-ruby.git
cd vectali-ruby && bundle install
```

> Every Vectali account includes **3 free hosted API trial conversions** so you can test end-to-end before choosing a plan.

## Quickstart

```ruby
require 'pathname'
require 'vectali'

client = Vectali::Client.new(ENV.fetch('VECTALI_API_KEY'))
result = client.convert(Pathname('logo.png'))

File.write('logo.svg', result.svg)
File.binwrite('logo.pdf', client.download(result.conversion_id, 'pdf'))
```

## Key Methods

- `client.convert(input, filename: nil, idempotency_key: nil)` accepts `Pathname`, a file path string, a binary `String`, or an `IO` stream (borrowed streams remain open).
- `client.download(conversion_id, format)` returns a binary `String` in memory for `'svg'`, `'pdf'`, `'eps'`, or `'dxf'`.
- `client.get_allowance` and `client.health` inspect credits and public API status.
- Optional `base_url:` and `timeout:` constructor keyword arguments configure transport. Failures raise `ApiError` with status and response headers.

## Limits & Billing

| Limit | Value |
| --- | --- |
| Input formats | PNG, JPG, GIF, BMP, WebP |
| Output formats | SVG, PDF, EPS, DXF |
| Max file size | 10 MiB |
| Max resolution | 4,000,000 pixels (4096 px max per side) |
| Billing | 3 free hosted trial conversions included; 1 credit per successful conversion, downloads are free |

- **Idempotent retries:** Every conversion accepts an `Idempotency-Key` (auto-generated UUID v4 if omitted). Reuse the same key and image bytes after an uncertain network error to avoid double-charging.
- **No automatic retries:** Failed requests raise a structured error with HTTP status, `X-Vectali-Request-Id`, and `Retry-After`.
- **Server-side only:** Keep `VECTALI_API_KEY` in server environment variables, never in browser code, prompts, or Git.
- **Safe transport defaults:** 260-second timeout, redirects disabled, and cookies ignored.

---

Apache-2.0 · Source & tests in [vectali/api-tooling](https://github.com/vectali/api-tooling) (`v0.3.1`).
