{ self, inputs, ...}: {
    flake.homeModules.discord = { pkgs, lib, ... }:
    {
        home.packages = [
            #TODO: silly workaround
            (pkgs.discord-ptb.override {
              unwrappedDiscord = pkgs.discord-ptb.unwrappedDiscord.overrideAttrs (old: {
                nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkgs.jq ];
                postInstall = (old.postInstall or "") + ''
                  for app in $out/opt/*/; do
                    jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
                      "$app/resources/build_info.json" > build_info.json
                    install -m444 build_info.json "$app/resources/build_info.json"
                  done
                '';
              });
            })
        ];
    };
}
