{ pkgs, ... }:
let
  everforestSignalCss = pkgs.writeText "everforest-signal.css" ''
    /* Everforest Dark Medium for Signal Desktop */
    .dark-theme {
      --color-gray-95: #232a2e !important; /* bg_dim */
      --color-gray-90: #2d353b !important; /* bg0 */
      --color-gray-80: #343f44 !important; /* bg1 */
      --color-gray-75: #3d484d !important; /* bg2 */
      --color-gray-70: #475258 !important; /* bg3 */
      --color-gray-60: #56635f !important; /* bg5 */
      --color-gray-25: #9da9a0 !important; /* grey2 */
      --color-gray-15: #d3c6aa !important; /* fg */
      --color-gray-05: #d3c6aa !important; /* fg */
      --color-core-ultramarine: #425047 !important; /* bg_green */
      --color-core-ultramarine-light: #a7c080 !important; /* green */
    }

    .dark-theme .module-conversation-header,
    .dark-theme .module-left-pane {
      background-color: #232a2e !important;
    }

    .dark-theme .module-message__container--outgoing {
      background-color: #425047 !important;
      color: #d3c6aa !important;
    }

    .dark-theme .module-message__container--incoming {
      background-color: #343f44 !important;
      color: #d3c6aa !important;
    }
  '';

  signal-desktop-everforest = pkgs.signal-desktop.overrideAttrs (oldAttrs: {
    nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ pkgs.asar ];

    postInstall = (oldAttrs.postInstall or "") + ''
      ASAR_PATH=$(find "$out" -name "app.asar" | head -n 1)
      asar extract "$ASAR_PATH" "$TMPDIR/app-unpacked"
      cat ${everforestSignalCss} >> "$TMPDIR/app-unpacked/stylesheets/manifest.css"
      asar pack "$TMPDIR/app-unpacked" "$ASAR_PATH"
    '';
  });
in
{

  # Or in Home Manager (home.nix):
  home.packages = [ signal-desktop-everforest ];
}
