import 'dart:ffi';

class CoreBridge {
  CoreBridge._(this._version);

  final int Function() _version;

  factory CoreBridge.open() {
    final library = DynamicLibrary.open('librimlauncher_core.so');
    final version = library.lookupFunction<Uint32 Function(), int Function()>(
      'rimlauncher_core_version',
    );
    return CoreBridge._(version);
  }

  int get version => _version();
}
