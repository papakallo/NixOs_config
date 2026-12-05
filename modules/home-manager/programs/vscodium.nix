{ self, inputs, ...}: {
    flake.homeModules.vscodium = { pkgs, lib, ... }:
    {
        programs.vscodium = {
            #TODO: fhs environment, I don't know if it works
            package = pkgs.vscodium.fhs;
            enable = true;
            #TODO: makes extension directory mutable
            #TODO: cpptools do not work with
            mutableExtensionsDir = true;
            profiles.default.extensions = with pkgs.vscode-extensions; [
                yzhang.markdown-all-in-one
                zainchen.json
                ms-python.python
                ms-python.debugpy
                ms-vscode.cpptools
                ms-vscode.cmake-tools
                ms-vscode-remote.remote-ssh
                ms-azuretools.vscode-containers
                ms-azuretools.vscode-docker
                docker.docker
                james-yu.latex-workshop
                platformio.platformio-vscode-ide
            ];
        };
    };
}
