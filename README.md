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

## Links

- [CONTRIBUTING.md](CONTRIBUTING.md)

## License

GNU General Public License v3.0. See [LICENSE](LICENSE).
