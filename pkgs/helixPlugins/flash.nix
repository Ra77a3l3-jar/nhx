{
  buildHelixPlugin,
  fetchFromGitHub,
  lib,
}:
buildHelixPlugin (finalAttrs: {
  pname = "flash.hx";
  version = "0-unstable-2026-11-26";
  cogName = "flash";
  updateVersion = "branch";

  src = fetchFromGitHub {
    owner = "shybovycha";
    repo = finalAttrs.pname;
    rev = "6e4e6e1ffdb7d1f7312b9c6d0ac335cbaccfdc60";
    hash = "sha256-Z5YvcnQYkeHYYL0JVoQFsQMhBThmcxaWLKqYbUk3ATs=";
  };

  meta = {
    description = "Helix plugin to jump around like with flash.nvim";
    homepage = "https://github.com/shybovycha/flash.hx";
    license = lib.licenses.unfree;
    # maintainers = with lib.maintainers; [ ];
  };
})
