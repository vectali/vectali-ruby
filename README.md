# Vectali Ruby SDK

Generated from Vectali's published OpenAPI contract. Upload PNG/JPG/GIF/BMP/WebP artwork and retrieve SVG, PDF, EPS or DXF. [API keys](https://app.vectali.com/api) · [Generated API reference](./REFERENCE.md) · [Generator and release pipeline](https://github.com/vectali/api-tooling).

This GitHub source release is version 0.2.0. Package registry publication is separate; no Maven Central, NuGet, Packagist or RubyGems listing is claimed. Go uses GitHub version tags.

Requires Ruby 3.2+ for the locked dependency set and Bundler 4. In the checked-out tag run `bundle install` and use `bundle exec ruby`.

```ruby
require_relative 'lib/vectali'
config = Vectali::Configuration.new
config.access_token = ENV.fetch('VECTALI_API_KEY')
config.timeout = 260
api = Vectali::DefaultApi.new(Vectali::ApiClient.new(config))
File.open('logo.png', 'rb') do |image|
  result = api.convert_image(image, idempotency_key: 'your-unique-request-uuid')
  pdf = api.get_vector(result.conversion_id, 'pdf')
  begin
    FileUtils.cp(pdf.path, 'logo.pdf') # require 'fileutils'
  ensure
    pdf.close
    File.unlink(pdf.path)
  end
end
```

Faraday has no retry or redirect middleware enabled. Downloads return a closed Tempfile with a valid path; copy/read that path before deleting it.

See the executable example in `verification/` and language-specific generated reference for client construction and method signatures. Tests use a local HTTP fixture and spend no real conversion credits.

Every language exposes health, allowance, multipart convertImage and binary getVector operations. A successful conversion spends one existing API credit. Downloads do not consume another conversion credit. Free browser exports are separate from API allowance. Limits: 10 MiB, 4,000,000 pixels and 4096 per side.

Keep bearer API keys on your server. Set a timeout of at least 260 seconds, disable redirect following, and do not add automatic conversion retries. Pass a unique Idempotency-Key and reuse both it and the original image bytes after an uncertain failure. Inspect error status, X-Vectali-Request-Id and Retry-After before deciding what to do next. Binary downloads may use a temporary file or stream depending on the language; close and remove temporary files when finished.

Generated files are updated by verified release events. Edit the generator configuration or tests in api-tooling rather than this distribution. Provenance records the contract hash, generator artifact digest, reviewed tooling revision and target configuration.
