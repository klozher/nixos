{pkgs, ...}:
{
    klozher.persist = {
        homeDirs = [".config/fcitx5"];
    };
    fonts.packages = [ pkgs.nerd-fonts.symbols-only ];
    networking.networkmanager.enable = true;
    environment.systemPackages = with pkgs; [
        wl-clipboard
        xclip
    ];
    i18n = {
        extraLocales = [
            "zh_CN.UTF-8/UTF-8"
            "zh_CN.GB18030/GB18030"
            "zh_CN.GBK/GBK"
            "ja_JP.UTF-8/UTF-8"
            "ja_JP.EUC-JP/EUC-JP"
        ];
        inputMethod = {
            enable = true;
            enableGtk3 = true;
            type = "fcitx5";
            fcitx5 = {
                waylandFrontend = true;
                addons = with pkgs; [
                    qt6Packages.fcitx5-chinese-addons
                    fcitx5-mozc-ut
                    fcitx5-pinyin-zhwiki
                    fcitx5-pinyin-moegirl
                ];
                settings.inputMethod = {
                    "GroupOrder"."0" = "Default";
                    "Groups/0" = {
                        "Name" = "Default";
                        "Default Layout" = "us";
                        "DefaultIM" = "shuangpin";
                    };
                    "Groups/0/Items/0"."Name" = "keyboard-us";
                    "Groups/0/Items/1"."Name" = "shuangpin";
                    "Groups/0/Items/2"."Name" = "mozc";
                };
                settings.addons.pinyin.globalSection = {
                    ShuangpinProfile = "Xiaohe";
                };
            };
        };
    };
    networking.firewall = {
        # kde connect discovering on 1716/udp and transfering on 1716-1764/tcp
        allowedUDPPorts = [ 1716 ];
        allowedTCPPortRanges = [{
            from = 1716;
            to = 1730;
        }];
    };
}
