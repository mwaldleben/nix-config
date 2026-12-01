{ ... }:
{
  # karabiner-elements is installed with homebrew
  xdg.configFile."karabiner/assets/complex_modifications/caps-lock.json".text = builtins.toJSON {
    title = "Caps Lock";
    rules = [
      {
        description = "Caps Lock: tap for Escape, hold for Control";
        manipulators = [
          {
            type = "basic";
            from = {
              key_code = "caps_lock";
              modifiers.optional = [ "any" ];
            };
            to = [
              {
                key_code = "left_control";
                lazy = true;
              }
            ];
            to_if_alone = [ { key_code = "escape"; } ];
          }
        ];
      }
    ];
  };
}
