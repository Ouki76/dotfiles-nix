{ config, ... }:
{ 
  programs.ironbar = {
    enable = true;
    systemd = true;
    config = {
      height = 0;
      position = "top";
      start = [
        {
          type = "workspaces";
        }
      ];
      end = [
        {
          type = "clock";
        }
        {
          type = "tray";
          icon_size = config.stylix.fonts.sizes.applications;
        }
      ];
    };
    style = with config.stylix; ''
      @define-color base00 ${base16Scheme.base00};
      @define-color base01 ${base16Scheme.base01};
      @define-color base02 ${base16Scheme.base02};
      @define-color base03 ${base16Scheme.base03};
      @define-color base04 ${base16Scheme.base04};
      @define-color base05 ${base16Scheme.base05};
      @define-color base06 ${base16Scheme.base06};
      @define-color base07 ${base16Scheme.base07};
      @define-color base08 ${base16Scheme.base08};
      @define-color base09 ${base16Scheme.base09};
      @define-color base0A ${base16Scheme.base0A};
      @define-color base0B ${base16Scheme.base0B};
      @define-color base0C ${base16Scheme.base0C};
      @define-color base0D ${base16Scheme.base0D};
      @define-color base0E ${base16Scheme.base0E};
      @define-color base0F ${base16Scheme.base0F};
          
      * {
        font-family: "${fonts.monospace.name}";
        font-size: ${toString fonts.sizes.applications}px;

        padding: 0;
        margin: 0;

        border: none;
        border-radius: 0;
      }
    '';
  };
}
