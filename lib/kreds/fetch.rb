module Kreds
  module Fetch
    def fetch!(*keys, var: nil, &)
      symbolized_keys = Kreds::Inputs.process(keys, as: :symbol_array)
      validated_var = Kreds::Inputs.process(var, as: :non_empty_string, optional: true)

      path = []

      symbolized_keys.reduce(Rails.application.credentials) do |hash, key|
        path << key
        fetch_key(hash, key, path, symbolized_keys)
      end
    rescue Kreds::BlankCredentialsError, Kreds::UnknownCredentialsError => e
      fallback_to_var(e, validated_var, &)
    end

    def env_fetch!(*keys, var: nil, &)
      fetch!(Rails.env, *Kreds::Inputs.process(keys, as: :symbol_array), var:, &)
    end

    def var!(var, &)
      value = ENV.fetch(Kreds::Inputs.process(var, as: :non_empty_string))

      return raise_or_yield(Kreds::BlankEnvironmentVariableError.new("Blank value in environment variable: #{var.inspect}"), &) if value.blank?

      value
    rescue KeyError
      raise_or_yield(Kreds::UnknownEnvironmentVariableError.new("Environment variable not found: #{var.inspect}"), &)
    end

    private

    def fetch_key(hash, key, path, keys)
      value = hash.fetch(key)

      raise Kreds::BlankCredentialsError, "Blank value in credentials: #{path_to_s(path)}" if value != false && value.blank?
      raise Kreds::UnknownCredentialsError, "Credentials key not found: #{path_to_s(path.append(keys[path.size]))}" unless value.is_a?(Hash) || keys == path

      value
    rescue KeyError
      raise Kreds::UnknownCredentialsError, "Credentials key not found: #{path_to_s(path)}"
    end

    def fallback_to_var(error, var, &)
      return raise_or_yield(error, &) if var.nil?

      var!(var, &)
    rescue Kreds::BlankEnvironmentVariableError, Kreds::UnknownEnvironmentVariableError => e
      raise_or_yield(Kreds::Error.new("#{error.message}, #{e.message}"), &)
    end

    def raise_or_yield(error, &)
      block_given? ? yield : raise(error)
    end

    def path_to_s(path)
      path.map(&:inspect).join(" => ")
    end
  end
end
