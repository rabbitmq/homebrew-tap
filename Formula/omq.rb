# MIT License
#
# Copyright (c) 2026 the RabbitMQ Core Team and Contributors
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

class Omq < Formula
  desc "Test client for AMQP 1.0, AMQP 0.9.1, MQTT and STOMP"
  homepage "https://github.com/rabbitmq/omq"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.3/omq_0.60.3_darwin_arm64"
      sha256 "2ca0edb2b93f1f97274fc8725ba00df6b91376a238e8aead0deacd5f3be8f9e2"
    end
    on_intel do
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.3/omq_0.60.3_darwin_amd64"
      sha256 "1eee67a369f594934e04443a2fd334b61cb2607544bab715e12f04b7a90a7688"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.3/omq_0.60.3_linux_arm64"
      sha256 "771b94cee0bbcbfe3703f6fba239ea82c2f26826c08e3dd14ee73700a8970389"
    end
    on_intel do
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.3/omq_0.60.3_linux_amd64"
      sha256 "25507365f385e83a27968d4120890fe3f9d0f2cc1bafef67de9ca3a5a0c56117"
    end
  end

  def install
    bin.install Dir["omq_*"].first => "omq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omq version")
  end
end
