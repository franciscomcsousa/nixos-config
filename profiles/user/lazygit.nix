{ ... }:
{
  programs.lazygit = {
    enable = true;

    settings.git.diffRenderers = [
      {
        colorArg = "always";
        command = "delta --dark --paging=never --side-by-side";
      }
      {
        colorArg = "always";
        command = "delta --dark --paging=never";
      }
    ];
  };
}
