_:

{
  programs.google-chrome = {
    enable = true;
    commandLineArgs = [
      "--ozone-platform-hint=auto"
      "--enable-features=VaapiVideoDecoder,VaapiIgnoreDriverChecks"
      "--ignore-gpu-blocklist"
      "--use-gl=angle"
      "--use-angle=gl-egl"
    ];
  };
}
