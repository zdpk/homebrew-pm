class Pm < Formula
  desc "Portable project manager for deterministic Git workspaces"
  homepage "https://github.com/zdpk/pm"
  url "https://github.com/zdpk/pm.git",
      tag:      "v0.5.0",
      revision: "1329da5497053f418ac8e1807c12bd13aa108d09"
  license all_of: ["MIT", "CC0-1.0"]
  head "https://github.com/zdpk/pm.git", branch: "main"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "openssl@3"

  def install
    ENV["OPENSSL_DIR"] = formula_opt_prefix("openssl@3")

    system "git", "submodule", "update", "--init", "--recursive"
    system "cargo", "install", *std_cargo_args(path: "."), "--bin", "pm"
  end

  test do
    assert_match "pm #{version}", shell_output("#{bin}/pm --version")

    ENV["PM_CONFIG_DIR"] = testpath/"config"
    system bin/"pm", "init"
    assert_path_exists testpath/"config/config.json"
    assert_path_exists testpath/"config/manifest.json"
  end
end
