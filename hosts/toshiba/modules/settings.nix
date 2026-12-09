_:

{

  nix.settings = {
    # Substituters & Cache
    substituters = [
      "https://cache.nixos.org"
      "https://cache.lantian.pub/lantian"
    ];

    # Flakes
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Trusted Public Keys
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
      "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
    ];
  };

  # Allow Unfree for installing Proprietary Software
  nixpkgs.config.allowUnfree = true;

  # System Version
  system.stateVersion = "26.11";

  # Environment
  environment = {
    enableAllTerminfo = true;
    localBinInPath = true;

  };

  # Binary

  # Checkov
  # nixpkgs.config.permittedInsecurePackages = [
  #   "python3.14-ecdsa-0.19.2"
  # ];
}
