{ self, inputs, ... }: {
    flake.nixosModules.desktopManager = { pkgs, lib, ... }: {
        services.desktopManager = {
            plasma6 = {
                enable = true;
            };
        };
        environment.plasma6 = {
            excludePackages = with pkgs.kdePackages; [
                elisa
                kate
                khelpcenter
            ];
        };
    };
}
