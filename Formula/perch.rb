class Perch < Formula
  desc "Terminal dashboard for Git repositories, worktrees, and live diffs"
  homepage "https://github.com/abstractivemachines/perch"
  # Pin a source snapshot until Perch publishes versioned releases.
  url "https://github.com/abstractivemachines/perch/archive/1e242bea6d304f3761613efb277f02483a0a4401.tar.gz"
  version "0.0.0-20261203"
  sha256 "45ea0576357d5067b8de72a28c2f8cf6920d4442a556a13b452a459f8529743b"
  license "MIT"

  depends_on "go" => :build
  depends_on "git"

  def install
    system "go", "build", *std_go_args, "./cmd/perch"
  end

  test do
    ENV["XDG_CACHE_HOME"] = testpath/"cache"
    ENV["XDG_STATE_HOME"] = testpath/"state"
    system "git", "init", "-b", "main", testpath/"repo"
    (testpath/"repo/example.txt").write "Hello from Perch!\n"

    output = shell_output("#{bin}/perch status --offline --json --repo #{testpath}/repo")
    snapshot = JSON.parse(output)
    assert_equal true, snapshot.fetch("complete")
    repositories = snapshot.fetch("repositories")
    assert_equal 1, repositories.length
    worktrees = repositories.first.fetch("worktrees")
    assert_equal 1, worktrees.length
    assert_equal 1, worktrees.first.fetch("status").fetch("untracked")
  end
end
