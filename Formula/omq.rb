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
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.2/omq_0.60.2_darwin_arm64"
      sha256 "487a8ad2f8e338b53ad5d5b2f18bcce23a4f985f3b0b7a99bf3a8d0b73ae94d5"
    end
    on_intel do
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.2/omq_0.60.2_darwin_amd64"
      sha256 "9d77e9451cc0bf6797a58f64f2f54855b7621c708c7153f499fc9f6910e038b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.2/omq_0.60.2_linux_arm64"
      sha256 "adc645c276163cb5ea35d2bdc4a76cc6af58c25afc1e7f0a09fdc2ea72c5dc45"
    end
    on_intel do
      url "https://github.com/rabbitmq/omq/releases/download/v0.60.2/omq_0.60.2_linux_amd64"
      sha256 "f1dd0e9b688afd255af66182dc86c4469eecb61c8f9aa3a2e06c793907cabd00"
    end
  end

  def install
    bin.install Dir["omq_*"].first => "omq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omq version")
  end
end
