{
  lib,
  stdenv,
  nodejs,
  pnpm,
  fetchPnpmDeps,
  pnpmConfigHook,
}:
let
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [
      ../package.json
      ../pnpm-lock.yaml
      ../pnpm-workspace.yaml
      ../tsconfig.json
      ../vite.config.ts
      ../playwright.config.ts
      ../index.html
      ../src
      ../scripts
      ../tests
    ];
  };

  pnpmDeps = fetchPnpmDeps {
    pname = "varodd-prototype";
    inherit src pnpm;
    fetcherVersion = 5;
    hash = "sha256-NjLCu7pxhdeWPCnYBGP3mR/UkjRLyFao83wgGTEwTp0=";
    # Keeps the hash identical on x86_64 and aarch64 even if the fetcher stops using --force
    prePnpmInstall = ''
      yq -y -i '.supportedArchitectures = { os: ["linux"], cpu: ["x64", "arm64"], libc: ["glibc"] }' pnpm-workspace.yaml
    '';
  };

  common = {
    version = "0.0.0";
    inherit src pnpmDeps;
    nativeBuildInputs = [
      nodejs
      pnpm
      pnpmConfigHook
    ];
  };
in
{
  inherit pnpmDeps;

  package = stdenv.mkDerivation (
    common
    // {
      pname = "varodd-prototype";

      buildPhase = ''
        runHook preBuild
        pnpm build
        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        mkdir -p $out
        cp -r dist/. $out/
        runHook postInstall
      '';
    }
  );

  tests = stdenv.mkDerivation (
    common
    // {
      pname = "varodd-prototype-tests";

      buildPhase = ''
        runHook preBuild
        pnpm test
        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        touch $out
        runHook postInstall
      '';
    }
  );
}
