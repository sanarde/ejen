# Sanar Ejen

> [!NOTE]
> **Repository Mirrors**
>
> - **git.nuros.org** ([sanarde/ejen](https://git.nuros.org/sanarde/ejen)): primary, self-hosted Forgejo instance, accounts restricted to the core team.
> - **GitHub** ([sanarde/ejen](https://github.com/sanarde/ejen)): mirror for external contributors. Issues and Pull Requests opened here are welcome and are reviewed and processed by the core team.

## About

Polkit authentication agent for SanarDE.

The application id is `org.nuros.sanar.ejen`.

## Dependencies

- Qt 6.8 or newer (Core, Gui, Quick, DBus)
- polkit-qt6 (Core, Agent)
- CMake 3.21 or newer
- A C++20 compiler

Optional at run time:

- Sanar Seurat (`seuratd`), for system colors

## Build

```
cmake -S . -B build -G Ninja
cmake --build build
./build/src/sanar-ejen
```

To install, configure with `-DCMAKE_INSTALL_PREFIX=<prefix>` and run `cmake --install build`. This installs the executable, the icons, the desktop file, the autostart entry, the message catalogs and the AppStream metadata. The autostart entry goes to `<sysconfdir>/xdg/autostart`, which is `/etc/xdg/autostart` for the `/usr` prefix.

## Usage

Sanar Ejen registers as the Polkit authentication agent of the current login session and shows a dialog when a program requests authorization. Only one agent can be registered per session. If another agent is already running (for example the one built into GNOME Shell), Sanar Ejen prints a message and exits with status 1.

## Colors

When `seuratd` is running on the session bus (`org.nuros.sanar.seurat`), Sanar Ejen uses its color scheme and follows changes without a restart. Without the daemon the built-in teal palette is used, in the light or dark variant that matches the system.

## Acknowledgments

- [Roboto Flex](https://github.com/TypeNetwork/Roboto-Flex), SIL Open Font License 1.1
- [Material Symbols](https://github.com/google/material-design-icons), Apache License 2.0

Font files and license texts are in `resources/fonts`. The icon font is a subset; to change the icon set, edit `tools/icon-names.txt` and run `tools/subset-icons.sh` with the full font and codepoints file.

## Links

- [CONTRIBUTING.md](CONTRIBUTING.md)

## License

GNU General Public License v3.0. See [LICENSE](LICENSE).
