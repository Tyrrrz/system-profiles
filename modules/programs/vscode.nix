{
  config,
  lib,
  pkgs,
  ...
}:
{
  home-manager.users.${config.host.primaryUser} = {
    programs.vscode = {
      enable = true;

      argvSettings = {
        # Explicitly use GNOME Keyring, even on non-GNOME environments
        password-store = "gnome-libsecret";
      };

      # Copilot's native module loads OpenSSL at runtime, which isn't on the default library path on NixOS
      package = pkgs.vscode.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.makeWrapper ];
        postFixup = (old.postFixup or "") + ''
          wrapProgram $out/bin/code \
            --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pkgs.openssl ]}
        '';
      });

      mutableExtensionsDir = false;

      profiles.default = {
        extensions = with pkgs.vscode-extensions; [
          ms-vscode-remote.remote-containers
          github.codespaces
          github.github-vscode-theme
          jnoortheen.nix-ide
          streetsidesoftware.code-spell-checker
          vscode-icons-team.vscode-icons
        ];

        userSettings = {
          "dev.containers.defaultExtensions" = [
            "streetsidesoftware.code-spell-checker"
          ];
          "diffEditor.ignoreTrimWhitespace" = false;
          "editor.cursorBlinking" = "smooth";
          "editor.cursorStyle" = "line";
          "editor.cursorSmoothCaretAnimation" = "on";
          "editor.fontLigatures" = true;
          "editor.formatOnSave" = true;
          "editor.linkedEditing" = true;
          "editor.renderWhitespace" = "boundary";
          "editor.smoothScrolling" = true;
          "extensions.ignoreRecommendations" = true;
          "files.insertFinalNewline" = true;
          "files.trimFinalNewlines" = true;
          "files.trimTrailingWhitespace" = true;
          "git.autoStash" = true;
          "git.confirmSync" = false;
          "git.enableSmartCommit" = true;
          "github.copilot.enable" = {
            "*" = true;
            "plaintext" = true;
            "markdown" = true;
            "scminput" = false;
          };
          "github.copilot.nextEditSuggestions.enabled" = true;
          "terminal.integrated.cursorStyle" = "line";
          "terminal.integrated.smoothScrolling" = true;
          "terminal.integrated.fontLigatures.enabled" = true;
          "workbench.colorTheme" = "GitHub Dark";
          "workbench.iconTheme" = "vscode-icons";
          "workbench.editor.highlightModifiedTabs" = true;
          "workbench.list.smoothScrolling" = true;
          "workbench.startupEditor" = "none";
          "window.restoreWindows" = "none";
          "vsicons.dontShowNewVersionMessage" = true;
        };

        keybindings = [
          # Ctrl+C copies only when there's a selection, otherwise it interrupts as usual
          {
            key = "ctrl+c";
            command = "workbench.action.terminal.copySelection";
            when = "terminalFocus && terminalTextSelectedInFocused";
          }
          {
            key = "ctrl+v";
            command = "workbench.action.terminal.paste";
            when = "terminalFocus";
          }
        ];
      };
    };
  };
}
