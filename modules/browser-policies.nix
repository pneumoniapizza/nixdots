{...}: {
  # Managed policy read by Brave (Chromium-based): dark UI and dark web content
  # preference. The exact Gotham colors come from the unpacked theme, see
  # home/desktop/browsers/default.nix.
  environment.etc."brave/policies/managed/gotham.json".text = builtins.toJSON {
    BrowserColorScheme = "dark";
  };
}
