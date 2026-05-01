# frozen_string_literal: true

module KamalOverride::Configuration
  module Run

    def apps_volume_args
      [
        apps_volume.docker_args,
        ['--volume', '~/app/acme:/certs'] # 这行代码是新增的，用于配置 proxy 读取证书的地址
      ]
    end

  end
end

Kamal::Configuration::Proxy::Run.prepend KamalOverride::Configuration::Run
