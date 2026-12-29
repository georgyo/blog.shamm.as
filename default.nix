{
  stdenv,
  hugo,
  dart-sass,
  blog_src ? builtins.fetchGit ./.,
}:

stdenv.mkDerivation {
  # Content addressed, so a rebuild that produces the same site keeps the same
  # store path. The name is part of that path, so keep the revision out of it.
  name = "blog.shamm.as";
  __contentAddressed = true;
  outputHashMode = "recursive";
  outputHashAlgo = "sha256";

  src = blog_src;

  nativeBuildInputs = [
    hugo
    dart-sass
  ];

  buildPhase = ''
    hugo
  '';

  installPhase = ''
    mv public $out
  '';
}
