module KamalOverride::Configuration
  module Proxy
    extend ActiveSupport::Concern

    class_methods do
      def validation_doc
        @validation_doc ||= File.read(File.join(File.dirname(__FILE__), 'docs', "#{validation_config_key}.yml"))
      end
    end

    def container_tls_cert
    end

    def container_tls_key
    end

    def custom_ssl_certificate?
      ssl = proxy_config['ssl']
      return false unless ssl.is_a?(Hash)
      ssl['certificate_pem_path'].present? && ssl['private_key_pem_path'].present?
    end

    def deploy_options
      super.merge!(
        'tls-certificate-path': proxy_config['ssl_certificate_path'].presence,
        'tls-private-key-path': proxy_config['ssl_private_key_path'].presence
      ).compact
    end

  end
end

Kamal::Configuration::Proxy.prepend KamalOverride::Configuration::Proxy