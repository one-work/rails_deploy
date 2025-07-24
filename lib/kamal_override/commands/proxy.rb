# frozen_string_literal: true

module KamalOverride::Commands
  module Proxy

    private
    def docker_run
      docker(
        :run,
        '--name', container_name,
        '--network', 'kamal',
        '--detach',
        '--restart', 'unless-stopped',
        '--volume', 'kamal-proxy-config:/home/kamal-proxy/.config/kamal-proxy',
        '--volume', '~/app/acme:/certs',  # 这行代码是新增的，用于配置 proxy 读取证书的地址
        *config.proxy_boot.apps_volume.docker_args
      )
    end

  end
end

Kamal::Commands::Proxy.prepend KamalOverride::Commands::Proxy
