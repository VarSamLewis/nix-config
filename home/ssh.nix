{ ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "llm" = {
        hostname = "ubuntuserver";
        user = "sam";
        identityFile = "~/.ssh/id_ed25519";
        identitiesOnly = true;
	ServerAliveInterval = 30;
	ServerAliveCountMax = 3;
      };

      "llm-lan" = {
        HostName =  "ubuntuserver";
        user = "sam";
        identityFile = "~/.ssh/id_ed25519";
        identitiesOnly = true;
      };
    };
  };
}
