final: prev: {
  _3dt                        = prev.callPackage ./3dt { };
  applewin                    = prev.callPackage ./applewin { };
  # ambermoon-net         = prev.callPackage ./ambermoon-net { }; # TODO: move to .NET 8
  aws-emulator                = prev.callPackage ./aws-emulator {
    rustPlatform = final.unstable.rustPlatform; # Needs rustc >= 1.96
  };
  awscli-local                = prev.callPackage ./awscli-local { };
  binaryobjectscanner         = prev.callPackage ./binaryobjectscanner { };
  dosbox-staging-next         = final.callPackage ./dosbox-staging-next { };
  fsuae-launcher-ng           = prev.callPackage ./fsuae-launcher-ng { };
  helidon-cli                 = prev.callPackage ./helidon-cli { };
  luxtorpeda                  = prev.callPackage ./luxtorpeda { };
  nuked-sc55                  = prev.callPackage ./nuked-sc55 { };
  nuked-sc55-clap             = prev.callPackage ./nuked-sc55-clap { };
  nxdumpclient                = prev.callPackage ./nxdumpclient { };
  pcsx2-pgs                   = prev.callPackage ./pcsx2-pgs { };
  redumper                    = prev.callPackage ./redumper { };
  savewatcher                 = prev.callPackage ./savewatcher { };
  steam-cleaner               = prev.callPackage ./steam-cleaner { };
  steam-metadata-editor       = prev.callPackage ./steam-metadata-editor { };
  universal-dreamcast-patcher = prev.callPackage ./universal-dreamcast-patcher { };
  waybackpack                 = prev.callPackage ./waybackpack { };
  wurm-explorer               = prev.callPackage ./wurm-explorer { };
  xdvdfs-cli                  = prev.callPackage ./xdvdfs-cli { };
  xu4                         = prev.callPackage ./xu4 { };
  yuzu                        = prev.callPackage ./yuzu { };
  
  # Pre-packaged DOSBOX games
  dosbox-azrael         = prev.callPackage ./dosbox-azrael { };
  dosbox-bak            = prev.callPackage ./dosbox-bak { };
  dosbox-mmwox          = prev.callPackage ./dosbox-mmwox { };

  # Packages broken since 24.05, relies on 23.11 for now
  mpf-check            = prev.callPackage ./mpf-check { 
    lib                = final.old.lib;
    buildDotnetModule  = final.old.buildDotnetModule;
    dotnetCorePackages = final.old.dotnetCorePackages;
    fetchFromGitHub    = final.old.fetchFromGitHub;
    openssl            = final.old.openssl;
    zlib               = final.old.zlib;
  };
  ps3-disc-dumper     = prev.callPackage ./ps3-disc-dumper {
    lib               = final.old.lib;
    buildDotnetModule = final.old.buildDotnetModule;
    dotnet-sdk_8      = final.old.dotnet-sdk_8;
    fetchFromGitHub   = final.old.fetchFromGitHub;
    openssl           = final.old.openssl;
    zlib              = final.old.zlib;
  };
}