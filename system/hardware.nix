{ pkgs, ... }: {
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.bluetooth = {
    enable = true;
    settings.General = {
      Name = "Hello";
      ControllerMode = "dual";
      FastConnectable = "true";
      Experimental = "true";
    };
    settings.Policy.AutoEnable = "true";
  };

  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModulePackages = with pkgs.linuxKernel.packages; [ linux_6_18.v4l2loopback ];

  # fingerprint unlocking
  services.fprintd.enable = true;
  services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix;

  # keymap
  services.keyd.enable = true;
  services.keyd.keyboards.default = {
    ids = [ "*" ];
    settings = {
      main = {
        capslock = "layer(control)";
        leftcontrol = "layer(meta)";
        leftmeta = "capslock";

        # Alt+H/J/K/L -> arrow keys (left/down/up/right)
        "leftalt+h" = "left";
        "leftalt+j" = "down";
        "leftalt+k" = "up";
        "leftalt+l" = "right";
      };
    };
  };

  # touchpad
  services.libinput = {
    enable = true;
    touchpad.accelProfile = "flat";
  };
}
