{
  pkgs ? import <nixpkgs> {},
  fetchFromGitHub,
}:
pkgs.buildGoLatestModule rec {
  pname = "kharon";
  version = "2.1.0";
  owner = "vshn";

  src = fetchFromGitHub {
    owner = owner;
    repo = pname;
    rev = "v${version}";
    hash = "sha256-Ocd5Zdx+C+VLjSkyb/CuP84ImEcAXwlQfdVf2/Y4Wsk=";
  };

  proxyVendor = true;
  vendorHash = "sha256-yboYRkzORyWegoOXNEBUt4QAk2U4LScgLgLrCOlECvY=";

  subPackages = ["."];

  preBuild = ''
    go generate ./...
  '';

  passthru.updateScript = pkgs.nix-update-script {};

  meta = with pkgs.lib; {
    description = "Ferries your connections safely across SSH jumphosts into private networks";
    homepage = "https://github.com/vshn/kharon";
    license = licenses.bsd3;
    mainProgram = "kharon";
  };
}
