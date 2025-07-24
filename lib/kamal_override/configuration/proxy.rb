module KamalOverride::Configuration
  module Proxy
    extend ActiveSupport::Concern

    def container_tls_cert
      ssl = proxy_config['ssl']
      return nil unless ssl.is_a?(Hash)
      ssl['certificate_path']
    end

    def container_tls_key
      ssl = proxy_config['ssl']
      return nil unless ssl.is_a?(Hash)
      ssl['private_key_path']
    end

  end
end

Kamal::Configuration::Proxy.prepend KamalOverride::Configuration::Proxy