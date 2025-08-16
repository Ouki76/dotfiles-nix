{ ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      editor = {
        lsp.display-messages = true;
      };
    };
    languages = {
      language = [{
        name = "rust";
        auto-format = true;
      }];
    };
  };
}
