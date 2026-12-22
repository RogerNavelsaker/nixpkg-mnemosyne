{ lib, python313Packages, fetchurl }:

python313Packages.buildPythonApplication {
  pname = "mnemosyne-memory";
  version = "4.2.5";
  pyproject = true;

  # PyPI's 3.15.1 sdist uses a hash-scoped URL; fetchPypi's legacy URL returns 404.
  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/90/e7/d9e2d24df3b43f14560b0c09ab448381d33a9264edb86acc57824a37916c/mnemosyne_memory-4.2.5.tar.gz";
    name = "mnemosyne_memory-4.2.5.tar.gz";
    hash = "sha256-CHc4su8z4FBtOIBRrlsHR0KPBMOf/fmwSvCr9ibOPeU=";
  };

  nativeBuildInputs = with python313Packages; [
    setuptools
    wheel
  ];

  dependencies = with python313Packages; [
    pyyaml
    fastembed
    onnxruntime
    sqlite-vec
  ];

  meta = {
    description = "Local-first SQLite-backed AI memory CLI";
    homepage = "https://github.com/mnemosyne-oss/mnemosyne";
    license = lib.licenses.mit;
    mainProgram = "mnemosyne";
    platforms = lib.platforms.linux;
  };
}
