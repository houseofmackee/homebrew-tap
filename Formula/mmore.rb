class Mmore < Formula
  desc "Pager like more, with Markdown rendering and syntax highlighting"
  homepage "https://github.com/houseofmackee/mmore"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/houseofmackee/mmore/releases/download/v0.10.0/mmore-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "7616c571469c0ca36ba8e9d4649212be54d67497b478338a381dcf9cdd11eddb"
    end
    on_intel do
      url "https://github.com/houseofmackee/mmore/releases/download/v0.10.0/mmore-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "d00eaaedf363a0a84f50ad5474e26ada0b2e6f650cddda00d47fce94ac8cf78f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/houseofmackee/mmore/releases/download/v0.10.0/mmore-0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "84758e5877bd3e77a3608da7b013f9b6c5376726860626f18ffb71d7a8458be6"
    end
    on_intel do
      url "https://github.com/houseofmackee/mmore/releases/download/v0.10.0/mmore-0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "807ae7528364420309b80384dc79830c7e002ba88712a6bc2135483c521dac48"
    end
  end

  def install
    bin.install "mmore"
    generate_completions_from_executable(bin/"mmore", "--completions")
    (man1/"mmore.1").write Utils.safe_popen_read(bin/"mmore", "--man")
  end

  test do
    assert_match "mmore #{version}", shell_output("#{bin}/mmore --version")
    (testpath/"hello.md").write("# Hello\n")
    # Output that is not a terminal is passed through unchanged.
    assert_equal "# Hello\n", shell_output("#{bin}/mmore #{testpath}/hello.md")
  end
end
