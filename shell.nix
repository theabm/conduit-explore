let
  pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/005433b926e16227259a1843015b5b2b7f7d1fc3.tar.gz") {};

  myPython = pkgs.python312.withPackages (pp: [
    pp.dask
    pp.distributed
    pp.ray
    pp.jax
    pp.numpy
    pp.numba
    pp.conduit
    pp.ipython
    pp.jupyter
  ]);

  conduitWithPython = pkgs.conduit.overrideAttrs (final: prev: {
    cmakeFlags =
      (prev.cmakeFlags or [])
      ++ [
        (pkgs.lib.cmakeBool "ENABLE_PYTHON" true)
        "PYTHON_EXECUTABLE=${myPython}/bin/python3"
      ];

    buildInputs =
      (prev.buildInputs or [])
      ++ [
        myPython
        pkgs.python312Packages.setuptools
        pkgs.python312Packages.wheel
      ];
  });
in
  pkgs.mkShell {
    packages = with pkgs; [
      cmake
      gcc
      gfortran
      myPython
      conduitWithPython
    ];
    shellHook = ''
      export PYTHONHOME=${myPython}
      export PYTHONPATH=${myPython}/lib/python3.12/site-packages:${conduitWithPython}/python-modules:$PYTHONPATH
      export CONDUIT_DIR=${conduitWithPython}
    '';
  }
