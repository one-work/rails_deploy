module KamalOverride::Commands
  module Docker

    private
    def get_docker
      shell \
        any \
          [ :curl, '-fsSL', 'https://one.work/docker' ],
          [ :wget, '-O -', 'https://one.work/docker' ],
          [ :echo, "\"exit 1\"" ]
    end

  end
end

Kamal::Commands::Docker.prepend KamalOverride::Commands::Docker
