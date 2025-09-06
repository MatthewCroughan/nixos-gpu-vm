{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  outputs = { nixpkgs, self, ... }: {
    packages.x86_64-linux.vmScript = self.nixosConfigurations.myVm.config.system.build.vm;
    nixosConfigurations.myVm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
      ];
    };
  };
}
