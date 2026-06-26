class Pm < Formula
  desc "Portable project manager for deterministic Git workspaces"
  homepage "https://github.com/zdpk/pm"
  license all_of: ["MIT", "CC0-1.0"]

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/zdpk/pm/releases/download/v0.5.0/pm-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "ef213c408075f52112cc24e670462f25a94591b9e2400bd149bb80ee938e9671"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zdpk/pm/releases/download/v0.5.0/pm-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6126e8d32c37dcddec3b2c6516077a17501431ad8ab39c2e4d88320260424305"
    end

    on_intel do
      url "https://github.com/zdpk/pm/releases/download/v0.5.0/pm-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c980eaa4bc1fe136f77beb322ba30f8cce01564f4091eb4a3924e5af3e9ca90"
    end
  end

  def install
    bin.install "pm"
  end

  test do
    assert_match "pm #{version}", shell_output("#{bin}/pm --version")

    ENV["PM_CONFIG_DIR"] = testpath/"config"
    system bin/"pm", "init"
    assert_path_exists testpath/"config/config.json"
    assert_path_exists testpath/"config/manifest.json"
  end
end
