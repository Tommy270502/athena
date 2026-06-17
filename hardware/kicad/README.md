# KiCad Workspace

Use this layout:

- `projects/` for KiCad project folders
- `libraries/symbols/` for shared symbol libraries
- `libraries/footprints/` for shared footprint libraries
- `libraries/3dmodels/` for shared 3D assets
- `outputs/` for generated plots, drill files, Gerbers, pick-and-place, and exports

To create a new project folder scaffold:

```powershell
.\scripts\new-kicad-project.ps1 <project-name>
```

Then create the actual KiCad project from the KiCad UI inside `projects/<project-name>/`.
