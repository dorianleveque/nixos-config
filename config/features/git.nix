{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.features.git.enable = lib.mkEnableOption "Git";

  config = lib.mkIf config.features.git.enable {
    environment.systemPackages = [ pkgs.delta ];

    programs.git = {
      enable = true;
      lfs.enable = true;

      config = {
        init.defaultBranch = "main";

        alias = {
          st = "status -sb";
          lg = "log --oneline --graph --decorate";
          co = "checkout";
          sw = "switch";
          unstage = "reset HEAD --";
        };

        # signature
        commit.gpgsign = true;
        gpg.format = "ssh";

        # Exclusion list
        core.excludesfile = builtins.toFile "gitignore" ''
          node_modules
          build
          dist
          .DS_Store
        '';

        # Rebase / merge
        pull.rebase = true;
        rebase.autoStash = true; # auto-stash before a rebase
        rebase.autoSquash = true; # apply the commit fixup!/squash!
        merge.conflictStyle = "zdiff3"; # display also the common ancestor (Git ≥ 2.35)
        rerere.enabled = true; # memorizes the resolution of recurring conflicts

        # Push / fetch
        push.autoSetupRemote = true; # no need to add --set-upstream
        push.followTags = true;
        fetch.prune = true; # cleans up deleted remote branches
        fetch.pruneTags = true;

        # Readability
        diff.algorithm = "histogram"; # diffs that are cleaner than the default algorithm
        diff.colorMoved = "default"; # highlights the moved code
        commit.verbose = true; # displays the diff in the commit editor
        branch.sort = "-committerdate"; # recent branches first
        tag.sort = "version:refname"; # v1.10 after v1.9
        column.ui = "auto"; # list of branches in columns
        help.autocorrect = "prompt"; # offers to correct typos

        # Security / Integrity
        transfer.fsckObjects = true;
        fetch.fsckObjects = true;
        receive.fsckObjects = true;

        # Improved pager with delta (colored diffs, side by side):
        core.pager = "delta";
        interactive.diffFilter = "delta --color-only";
        delta = {
          navigate = true;
          side-by-side = true;
          line-numbers = true;
        };

        # Force SSH instead of HTTPS
        url."git@github.com:".insteadOf = "https://github.com/";
        url."git@gitlab.com:".insteadOf = "https://gitlab.com/";
        url."git@bitbucket.org:".insteadOf = "https://bitbucket.org/";
      };
    };
  };
}
