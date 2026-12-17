module KamalOverride::Commands
  module BuilderBase

    private
    def driver_options
      r = ['image=ccr.ccs.tencentyun.com/kamal/buildkit:buildx-stable-1']
      if registry_config.local?
        r << 'network=host'
      end
      ['--driver-opt', r.join(',')]
    end

  end
end

Kamal::Commands::Builder::Base.prepend KamalOverride::Commands::BuilderBase
