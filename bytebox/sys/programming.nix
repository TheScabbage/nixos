{ config, pkgs, ... }:
{
  # Dotnet 6 is EOL
  nixpkgs.config.permittedInsecurePackages = [
    "dotnet-sdk-6.0.428"
    "dotnet-runtime-6.0.36"
    "olm-3.2.16"
  ];

  environment.systemPackages = with pkgs; [
    # Zig
    #zig
    (writeShellScriptBin "zig" ''exec ${zig_0_17}/bin/zig "$@"'')
    (writeShellScriptBin "zig15" ''exec ${zig_0_15}/bin/zig "$@"'')
    #zls

    # Rust
    cargo
    rustup
    cargo-cross
    rust-analyzer
    libunwind
    libclang

    # LLVM
    lldb

    # Go
    go
    gopls

    # Lua
    lua
    lua54Packages.luarocks

    # Nix
    nil

    # CSharp
    roslyn
    roslyn-ls
    dotnet-sdk_10
    #omnisharp-roslyn
    #dotnet-runtime_8
    #dotnet-runtime
    #dotnetPackages.Nuget
    icu
    powershell
    vimPlugins.omnisharp-extended-lsp-nvim
    asciidoc
    mono

    # Arduino
    arduino
    arduino-mk
    arduino-cli
    arduino-language-server

    # ESP32
    esptool

    # Python
    (python3.withPackages (p: with p; [
      pillow
      pyserial
      faster-whisper
    ]))
    #(python311.withPackages (p: with p; [
    #    numpy
    #    matplotlib
    #    #pip
    #    #openai
    #]))

    claude-code
  ];
}
