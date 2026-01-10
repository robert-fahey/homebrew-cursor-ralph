class CursorRalph < Formula
  desc "Autonomous AI agent loop for Cursor IDE"
  homepage "https://github.com/robert-fahey/wiggum"
  url "https://github.com/robert-fahey/wiggum/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "c8af0297629fc344b93b488ed79553ddd0f3c4aeb5ff7b5d0596398ff90a89c8"
  license "MIT"

  depends_on "jq"

  def install
    # Install main executable
    bin.install "ralph.sh" => "cursor-ralph"

    # Install supporting scripts
    (share/"cursor-ralph").install "plan.sh"
    (share/"cursor-ralph").install "execute.sh"
    (share/"cursor-ralph").install "container.sh"

    # Install templates
    (share/"cursor-ralph").install "prompt.md"
    (share/"cursor-ralph").install "plan-prompt.md"
    (share/"cursor-ralph").install "review-prompt.md"

    # Install Docker files
    (share/"cursor-ralph").install "Dockerfile"
    (share/"cursor-ralph").install "docker-compose.yml"

    # Install examples
    (share/"cursor-ralph").install "PRD.md.example"
    (share/"cursor-ralph").install "prd.json.example"
  end

  def caveats
    <<~EOS
      To use cursor-ralph:
        1. Navigate to your project directory
        2. Create a PRD.md file describing your feature
        3. Run: cursor-ralph --plan
        4. Run: cursor-ralph --execute

      For Context7 integration (library documentation):
        mkdir -p ~/.config/cursor-ralph
        echo 'CONTEXT7_API_KEY=your-key-here' > ~/.config/cursor-ralph/env

        Or create a .env file in your project directory.

      For autonomous execution, install cursor-agent:
        curl https://cursor.com/install -fsS | bash

      For container mode (sandboxed execution):
        brew install --cask docker

      Documentation: https://github.com/robert-fahey/wiggum
    EOS
  end

  test do
    assert_match "Ralph for Cursor", shell_output("#{bin}/cursor-ralph --help")
  end
end
