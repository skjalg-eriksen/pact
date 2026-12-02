class Pim < Formula
  desc "Activate Azure Privileged Identity Management (PIM) roles from the terminal"
  homepage "https://github.com/bjorngoa/pact"
  url "https://github.com/bjorngoa/pact/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "19eda5d82ee0136cdb2d796701f5e8654a5f97010c872034b067d0b4dbdb2be0"
  license "MIT"

  depends_on "zig@0.16" => :build

  resource "vaxis" do
    url "https://github.com/rockorager/libvaxis/archive/173a890d1394946b5d7623c66cd34bcd36d8eeb8.tar.gz"
    sha256 "c94be1a504f94f65bce299de8146cf09d1d8a29f53c9aa21ab2dd554824e08e0"
  end

  resource "zigimg" do
    url "https://github.com/zigimg/zigimg/archive/d695acd97c02e57bb151e8f659d1280f5cd6ca70.tar.gz"
    sha256 "487794b6f28a8380d17a4960d3c53ef2f466d3075b92e8ebf3f84ec6b568545d"
  end

  resource "uucode" do
    url "https://github.com/jacobsandlund/uucode/archive/2826a37a4562284fdacd8fa029d49509cc9bffcd.tar.gz"
    sha256 "7e76fc7fab1e7ac728c52b35bbb3e5b8c639841abfc7fe1a4bcb13050594bc9e"
  end

  def install
    zig = formula_opt_bin("zig@0.16")/"zig"
    cache = buildpath/"zig-cache"

    resources.each do |resource|
      system zig, "fetch", "--global-cache-dir", cache, resource.cached_download
    end

    system zig, "build", "--global-cache-dir", cache, "--system", buildpath/"zig-pkg",
                "-Doptimize=ReleaseSafe", "-Dstrip=true", "--prefix", prefix
  end

  def caveats
    <<~EOS
      pim requires the Azure CLI (az) on your PATH. On macOS, if it is missing:
        brew install --cask azure-cli

      Then sign in with:
        az login
    EOS
  end

  test do
    assert_equal "pim #{version}", shell_output("#{bin}/pim version").strip
  end
end
