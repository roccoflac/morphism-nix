{
  lib,
  pkgs,
  wineJucePatches,
}:

let
  version = "11.20";

  # Wine 11.20 is the version Berny23's JUCE 8 plugin fixes were written and
  # tested against. nixpkgs unstable currently ships 11.23, so pin both the
  # Wine source and the matching Wine-Staging patchset here.
  wineSrc = pkgs.fetchurl {
    url = "https://dl.winehq.org/wine/source/11.x/wine-${version}.tar.xz";
    hash = "sha256-6sjKRI+cAIf5YwJrTcJ20eK3+7ZAVu3Ak+Wbu35W/ig=";
  };

  wineStaging = pkgs.fetchFromGitLab {
    domain = "gitlab.winehq.org";
    owner = "wine";
    repo = "wine-staging";
    rev = "v${version}";
    hash = "sha256-AiR8Z5Yz0dN1tZYFDM5P2KGeTj2QEkwZoNG/J1HuY+M=";
  };

  jucePatchDir = "${wineJucePatches}/patches";
in
pkgs.wineWow64Packages.stagingFull.overrideAttrs (old: {
  pname = "wine-juce8";
  inherit version;
  src = wineSrc;

  # base.nix applies Wine-Staging in prePatch. Mirror that here against the
  # 11.20 staging tree instead of the src.staging captured when nixpkgs
  # evaluated its 11.23 derivation.
  prePatch = ''
    patchShebangs tools
    cp -r ${wineStaging}/patches ${wineStaging}/staging .
    chmod +w patches
    patchShebangs ./patches/gitapply.sh
    python3 ./staging/patchinstall.py DESTDIR="$PWD" --all
  '';

  # Run after prePatch (Wine-Staging) and the regular patches list
  # (nixpkgs' cert-path.patch). Patch 0003 touches dcomp files introduced by
  # Wine-Staging's dcomp-DCompositionCreateDevice2 patchset, so it must come
  # after Staging has been applied.
  postPatch = (old.postPatch or "") + ''
    LC_ALL=C
    echo "Applying Berny23's JUCE 8 plugin fixes..."
    for patchFile in ${jucePatchDir}/*.patch; do
      echo "  applying $(basename "$patchFile")"
      patch -p1 --batch < "$patchFile"
    done
  '';

  meta = (old.meta or { }) // {
    inherit version;
    description = "${old.meta.description or "Wine"} with Berny23's JUCE 8 plugin fixes";
  };
})
