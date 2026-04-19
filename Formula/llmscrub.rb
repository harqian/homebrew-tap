class Llmscrub < Formula
  include Language::Python::Virtualenv

  desc "Sweep LLM agent logs (Claude Code, Codex) for leaked secrets and redact them"
  homepage "https://github.com/harqian/llmscrub"
  url "https://github.com/harqian/llmscrub/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c6752651a9a3e2524d8005b9af510a4266c8f85f19a1a9bc556f5a2d7453a996"
  license "MIT"

  depends_on "python@3.12"
  depends_on "trufflehog"
  depends_on "gitleaks"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "llmscrub 0.1.0", shell_output("#{bin}/llmscrub --version")
    # scan an empty directory — should report zero findings cleanly
    (testpath/"empty").mkpath
    output = shell_output("#{bin}/llmscrub scan #{testpath}/empty")
    assert_match "unique findings: 0", output
  end
end
