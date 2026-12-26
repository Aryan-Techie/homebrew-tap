class Dekko < Formula
  desc "Turns an old phone into a touch panel for your computer, with PhoneBox"
  homepage "https://dekko.aroice.in"
  url "https://github.com/Aryan-Techie/phonebox-dekko/archive/refs/tags/v1.11.2.tar.gz"
  sha256 "d127b95472e5ee194c0e9a70af675d22479bf3f3ce56748863fcf8dad8c6cfab"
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
