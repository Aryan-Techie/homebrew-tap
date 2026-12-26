class Dekko < Formula
  desc "Turns an old phone into a touch panel for your computer, with PhoneBox"
  homepage "https://dekko.aroice.in"
  url "https://github.com/Aryan-Techie/phonebox-dekko/archive/refs/tags/v1.12.0.tar.gz"
  sha256 "d4c5d6ee0f2e529f39bce771bb81ffc4e74ada0a2cad0e3f81869abf1be81f36"
  license "MIT"
  head "https://github.com/Aryan-Techie/phonebox-dekko.git", branch: "main"

  uses_from_macos "python", since: :catalina

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"dekko"
  end

  def caveats
    <<~EOS
      Dekko needs PhoneBox on this computer. Take it from GitHub only:
        https://github.com/ersinkoc/phonebox/releases
      Then pick your apps and websites:
        dekko settings
      Or look at it without a phone:
        dekko demo

      After a `brew upgrade`, `dekko update` brings the new version to the phone.
      Before `brew uninstall dekko`, run `dekko uninstall`: it puts PhoneBox back as it was.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dekko --version")
    system bin/"dekko", "demo", "--build-only", "--out", testpath/"demo.html"
    assert_match "Dekko", (testpath/"demo.html").read
  end
end
