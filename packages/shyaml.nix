{
  fetchurl,
  buildPythonPackage,
  pyyaml,
}:
buildPythonPackage {
  pname = "shyaml";
  version = "0.6.2";
  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/2a/5c/139cda90758d6bc18a16876a2c291264cf06fd736ca54606862a43931877/shyaml-0.6.2-py2.py3-none-any.whl";
    sha256 = "1vvkv8wfd1812yrnw0kb0b3zkpb7m339nlsjv6k2vshd5059z16l";
  };
  format = "wheel";
  doCheck = false;
  propagatedBuildInputs = [
    pyyaml
  ];
}
