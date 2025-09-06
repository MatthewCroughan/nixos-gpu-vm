{ pkgs, modulesPath, ... }:

{
  imports = [
    "${modulesPath}/virtualisation/qemu-vm.nix"
  ];
  users.users.root.password = "root";
  environment.systemPackages = [ pkgs.openscad pkgs.firefox ];
  hardware.graphics.enable = true;
  virtualisation = {
    cores = 12;
    memorySize = 8192;
    qemu.options = [
      "-device virtio-gpu-gl-pci,hostmem=8G,blob=true,venus=true,xres=1600,yres=2560 -display sdl,gl=on -vga none"
#      "-device virtio-gpu-gl,hostmem=8G,blob=true,venus=true"
#      "-device virtio-vga-gl"
#      "-device virtio-gpu-rutabaga-pci,gfxstream-vulkan=on,cross-domain=on,hostmem=8G"
#      "-display sdl,gl=on"
    ];
    graphics = true;
  };

#  services.xserver = {
#    enable = true;
#    desktopManager = {
#      xterm.enable = false;
#      xfce.enable = true;
#    };
#  };
#  services.displayManager.defaultSession = "xfce";

  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
}
