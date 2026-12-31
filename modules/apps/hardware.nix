{self, inputs, config, pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
        lm_sensors
        pciutils
        usbutils
        atop
        android-tools
        tio
    ];
}
