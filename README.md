# Sanar Ejen

## About

Polkit authentication agent for SanarDE.

The application id is `org.nuros.sanar.ejen`.

## Dependencies

- Qt 6.8 or newer (Core, Gui, Quick)
- polkit-qt6 (Core, Agent)
- CMake 3.21 or newer
- A C++20 compiler

## Build

```
cmake -S . -B build -G Ninja
cmake --build build
./build/src/sanar-ejen
```

To install, run `cmake --install build --prefix <prefix>`.

## Acknowledgments

- [Roboto Flex](https://github.com/TypeNetwork/Roboto-Flex), SIL Open Font License 1.1
- [Material Symbols](https://github.com/google/material-design-icons), Apache License 2.0

Font files and license texts are in `resources/fonts`. The icon font is a subset; to change the icon set, edit `tools/icon-names.txt` and run `tools/subset-icons.sh` with the full font and codepoints file.

## Links

- [CONTRIBUTING.md](CONTRIBUTING.md)

## License

GNU General Public License v3.0. See [LICENSE](LICENSE).
