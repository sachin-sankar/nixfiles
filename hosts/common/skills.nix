{
  inputs,
  lib,
  ...
}: let
  # ---- "options" ----
  skills = {
    targetDirs = [".agents/skills"];

    globalSkills = [
      {
        src = inputs.ponytail-skills;
        subpath = "skills";
        each = true;
      }
      {
        src = inputs.obsidian-skills;
        subpath = "plugins/obsidian/skills";
        each = true;
      }
    ];
  };

  # ---- generator ----
  normalize = s:
    if builtins.isAttrs s && s ? src
    then s
    else {src = s;};

  resolve = s: let
    n = normalize s;
    base =
      if n ? subpath
      then "${n.src}/${n.subpath}"
      else "${n.src}";
  in
    if n.each or false
    then
      # one entry per subdirectory
      lib.mapAttrsToList (name: _: {
        inherit name;
        path = "${base}/${name}";
      }) (lib.filterAttrs (_: type: type == "directory") (builtins.readDir base))
    else [
      {
        name = n.name or (baseNameOf (toString (n.subpath or n.src)));
        path = base;
      }
    ];

  resolved = lib.concatMap resolve skills.globalSkills;
  names = map (s: s.name) resolved;
in {
  assertions = [
    {
      assertion = names == lib.unique names;
      message = "duplicate skill names: ${toString names}";
    }
  ];

  home-manager.users.sachin.home.file = lib.listToAttrs (
    lib.concatMap (
      dir: map (s: lib.nameValuePair "${dir}/${s.name}" {source = s.path;}) resolved
    )
    skills.targetDirs
  );
}
