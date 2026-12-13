{ lib
, stdenvNoCC
, callPackage
, makeDesktopItem
, dosbox-staging-next
, fetchzip
, imagemagick
, innoextract
, nuked-sc55
, requireFile
, writeShellScript
}:
let
  installerName = "setup_azraels_tear_1.0_82928.exe";
  installer = requireFile {
    name = installerName;
    message = ''
      This nix expression requires that the GOG Azrael's Tear installer 
      "setup_azraels_tear_1.0_82928.exe" is already part of the nix store.
      To get this file, download it from GOG's website and add it to the nix store 
      with "nix-store --add-fixed sha256 <FILE>".
    '';
    sha256 = "749a3ceece8e85f9d51b3956a24a8e5d05543c02cd30cb4dc4143028fe9fb5be";
  };
  patcher = callPackage ./patcher.nix { };
  launcher = writeShellScript "launch-dosbox-azrael" ''
    # Make sure the save directory is created
    mkdir -p ~/.local/share/dosbox-saves/azrael

    # Run Nuked-SC55 for MIDI music
    ${nuked-sc55}/bin/nuked-sc55 -p0:128 -gs & pid_nuked=$!
    sleep 2

    ${dosbox-staging-next}/bin/dosbox-staging --working-dir @out@/share/azrael & pid_dosbox=$!

    # Cleaunup
    wait $pid_dosbox
    kill $pid_nuked
  '';
in stdenvNoCC.mkDerivation rec {
    pname = "dosbox-azrael";
    version = "1.0.0";

    src = installer;

    dontUnpack = true;

    nativeBuildInputs = [
      imagemagick
      innoextract
    ];
    
    desktopItem = makeDesktopItem {
      name = "dosbox-azrael";
      desktopName = "Azrael's Tear";
      icon = "dosbox-azrael";
      comment = "Azrael's Tear running in DOSBox Staging";
      categories = [ "Game" "AdventureGame" ];
      exec = "@out@/bin/${launcher.name}";
    };

    buildPhase = ''
      runHook preBuild

      innoextract $src

      # Keep icon file
      mv app/*.ico azrael.ico

      # Remove garbage files
      rm -Rf app/ commonappdata/ DOSBOX/ __redist/ tmp/ 
      rm *.conf *.hashdb *.info *.bat

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p $out/share/azrael/files/
      mkdir -p $out/share/azrael/cdrom/
      mkdir -p $out/share/applications/

      install -Dm755 ${launcher} $out/bin/${launcher.name}
      install -Dm644 ${desktopItem}/share/applications/* $out/share/applications

      # Replace the `@out@` placeholder with the actual value of the `$out` directory
      substituteInPlace $out/bin/${launcher.name} --subst-var out
      substituteInPlace $out/share/applications/dosbox-azrael.desktop --subst-var out

      install -Dm644 AZT.CUE      $out/share/azrael/cdrom/
      install -Dm644 AZT.BIN      $out/share/azrael/cdrom/

      cp -R GAME/.                $out/share/azrael/files/

      # Extract icon for different sizes
      for size in 16 24 32 48 64 128 256 ; do
        mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
        magick "azrael.ico[5]" -resize "$size"x"$size" \
          $out/share/icons/hicolor/"$size"x"$size"/apps/dosbox-azrael.png
      done;

      # DOSBox Staging configuration
      cat > $out/share/azrael/dosbox.conf <<EOF
      [sdl]
      fullscreen = true
      pause_when_inactive = true
      vsync = true

      [render]
      glshader = crt-auto

      [dosbox]
      automount = false      ; we're mounting things ourselves so we can add an overlay
      machine = svga_s3      ; default; good VESA support for the SVGA modes
      memsize = 16

      [cpu]
      core = dynamic         ; 'auto' would also pick dynamic in protected mode
      cputype = pentium
      cpu_cycles = 3000      ; real mode (installer, setup)
      cpu_cycles_protected = max
      ; Fallback if 'max' makes things erratic:
      ; cpu_cycles_protected = 250000
      ; cpu_throttle = on

      [midi]
      mididevice      = alsa
      midiconfig      = 128:0
      mpu401          = intelligent
      raw_midi_output = false

      [autoexec]
      mount c "$out/share/azrael/files"
      mount c "~/.local/share/dosbox-saves/azrael" -t overlay
      imgmount d ./cdrom/AZT.CUE -t cdrom
      c:
      cd AZRAEL
      ..\AZW.COM
      call AZRAEL.BAT
      EOF

      runHook postInstall
    '';

    postInstall = ''
      # Patch control quirks and remap keys
      ${patcher}/bin/azrael-patcher --controls $out/share/azrael/files/AZRAEL
      # Configure the game to use General MIDI playback
      ${patcher}/bin/azrael-patcher --midi $out/share/azrael/files/AZRAEL
    '';
}
