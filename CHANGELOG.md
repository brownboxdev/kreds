## v2.0.2

- Added support for Ruby 4.1
- Minor improvements

## v2.0.1

- Fixed `false` credential values being treated as blank
- Clarified the error message raised when no credentials keys are provided

## v2.0.0

- Dropped support for Ruby 3.2
- Dropped support for Rails 7.1
- Improved error messages and input validation
- Added `Kreds.env_show` method
- `Kreds.env_fetch!` now raises `InvalidArgumentError` when called with no keys

## v1.1.7

- Added support for Ruby 4
- Dropped unnecessary dependencies

## v1.1.6

- Added support for Rails 8.1

## v1.1.5

- Performance improvement

## v1.1.4

- Relaxed dependency versions
- Minor code optimizations

## v1.1.3

- Improved error messages for better clarity
- Minor code optimizations and cleanup

## v1.1.2

- Added input validation using `dry-types` for user-facing API
- Internal code optimizations

## v1.1.1

- Updated gemspec metadata to include the correct homepage URL

## v1.1.0

- Added block support for fallback behavior in all fetching methods

## v1.0.0

- Dropped support for Rails 7.0
- Dropped support for Ruby 3.1
- Replaced `Kreds::BlankValueError` and `Kreds::UnknownKeyError` with `Kreds::BlankCredentialsError` and `Kreds::UnknownCredentialsError`, respectively
- Added optional fallback to environment variables for `Kreds.fetch!` method
- Added shortcut method `Kreds.var!` for fetching values directly from environment variables
- Added `Kreds.env_fetch!` method for fetching values from credentials per Rails environment
- Added `Kreds.show` method for displaying all credentials as a hash

## v0.1.0

- Initial release
