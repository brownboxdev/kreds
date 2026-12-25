# Kreds: Streamlined Rails Credentials Access

[![Gem Version](https://badge.fury.io/rb/kreds.svg)](http://badge.fury.io/rb/kreds)
[![Downloads](https://img.shields.io/gem/dt/kreds.svg)](https://rubygems.org/gems/kreds)
[![Github Actions badge](https://github.com/brownboxdev/kreds/actions/workflows/ci.yml/badge.svg)](https://github.com/brownboxdev/kreds/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/brownboxdev/kreds.svg)](LICENSE)

Rails credentials are a convenient way to store secrets, but retrieving them could be more intuitive. Kreds provides a simpler, shorter, and safer way to access Rails credentials with blank value detection and clear human-readable error messages.

**Example of Usage:**

Say you want to fetch `[:recaptcha][:site_key]` from your Rails credentials but forgot to set a value or made a typo in the key name:

```ruby
# Rails credentials (silent failure, unclear errors):
Rails.application.credentials[:recaptcha][:site_key]
# => nil

Rails.application.credentials[:captcha][:site_key]
# => undefined method `[]' for nil:NilClass (NoMethodError)

Rails.application.credentials.fetch(:recaptcha).fetch(:key)
# => key not found: :key (KeyError)

# Kreds (clear, human-readable errors):
Kreds.fetch!(:recaptcha, :site_key)
# => Blank value in credentials: :recaptcha => :site_key (Kreds::BlankCredentialsError)

Kreds.fetch!(:recaptcha, :key)
# => Credentials key not found: :recaptcha => :key (Kreds::UnknownCredentialsError)
```

## Table of Contents

**Gem Usage:**
  - [Installation](#installation)
  - [Credential Fetching](#credential-fetching)
  - [Environment-Scoped Credentials](#environment-scoped-credentials)
  - [Environment Variables](#environment-variables)
  - [Debug and Inspection](#debug-and-inspection)

**Community Resources:**
  - [Getting Help and Contributing](#getting-help-and-contributing)
  - [License](#license)
  - [Code of Conduct](#code-of-conduct)

## Installation

Add Kreds to your Gemfile:

```ruby
gem "kreds"
```

Install the gem:

```shell
bundle install
```

## Credential Fetching

**`Kreds.fetch!(*keys, var: nil, &block)`**

Fetches credentials from the Rails credentials store.

**Parameters:**
- `*keys` - Variable number of symbols or strings representing the key path
- `var` - Optional environment variable name as fallback
- `&block` - Optional block to execute if fetch fails

**Returns:** The credential value

**Raises:**
- `Kreds::UnknownCredentialsError` - if the key path doesn't exist
- `Kreds::BlankCredentialsError` - if the value exists but is blank
- `Kreds::Error` - if both the credential and `var` fallback fail

```ruby
# Basic usage
Kreds.fetch!(:aws, :s3, :credentials, :access_key_id)

# With environment variable fallback
Kreds.fetch!(:aws, :access_key_id, var: "AWS_ACCESS_KEY_ID")

# With block
Kreds.fetch!(:api_key) do
  raise MyCustomError, "API key not configured"
end
```

## Environment-Scoped Credentials

**`Kreds.env_fetch!(*keys, var: nil, &block)`**

Fetches credentials scoped by the current Rails environment (e.g., `:production`, `:staging`, `:development`).

**Parameters:** Same as `fetch!`

**Returns:** The credential value from `Rails.application.credentials[Rails.env]` followed by the provided key path

**Raises:** Same exceptions as `fetch!`

```ruby
# Looks in credentials[:production][:recaptcha][:site_key] in production
Kreds.env_fetch!(:recaptcha, :site_key)
```

## Environment Variables

**`Kreds.var!(name, &block)`**

Fetches a value directly from environment variables.

**Parameters:**
- `name` - Environment variable name
- `&block` - Optional block to execute if variable is missing/blank

**Returns:** The environment variable value

**Raises:**
- `Kreds::UnknownEnvironmentVariableError` - if the variable doesn't exist
- `Kreds::BlankEnvironmentVariableError` - if the variable exists but is blank

```ruby
# Direct environment variable access
Kreds.var!("AWS_ACCESS_KEY_ID")

# With block
Kreds.var!("THREADS") { 1 }
```

## Debug and Inspection

**`Kreds.show`**

Useful for debugging and exploring available credentials in the Rails console.

**Returns:** Hash containing all credentials

```ruby
Kreds.show
# => { production: { aws: { access_key_id: "...", secret_access_key: "..." } }, ... }
```

**`Kreds.env_show`**

Like `show`, but scoped to the current Rails environment.

**Returns:** Hash containing credentials for `Rails.env`

```ruby
# In production, returns credentials[:production]
Kreds.env_show
# => { aws: { access_key_id: "...", secret_access_key: "..." }, ... }
```

## Getting Help and Contributing

### Getting Help

Have a question or need assistance? Open a discussion in the [discussions section](https://github.com/brownboxdev/kreds/discussions) for:

- Usage questions
- Implementation guidance
- Open-ended ideas or suggestions

### Issues

[Issues](https://github.com/brownboxdev/kreds/issues) track bugs, planned features, and other work. When reporting a bug, please include:

- A clear description of the problem
- Steps to reproduce the issue
- Your environment details (Rails and Ruby versions, OS, etc.)

### Contributing Code

Any open issue is free to pick up or discuss. Check the [issues tab](https://github.com/brownboxdev/kreds/issues).

Before contributing, please read the [contributing guidelines](https://github.com/brownboxdev/kreds/blob/master/CONTRIBUTING.md).

## License

The gem is available as open source under the terms of the [MIT License](https://github.com/brownboxdev/kreds/blob/master/LICENSE.txt).

## Code of Conduct

Everyone interacting in the Kreds project is expected to follow the [code of conduct](https://github.com/brownboxdev/kreds/blob/master/CODE_OF_CONDUCT.md).
