#!/usr/bin/env ruby
# frozen_string_literal: true

require "optparse"
require_relative "../lib/friday"

paths = []; out = nil
theta = (ENV["FRIDAY_PASS_AT_1_THRESHOLD"] || FRIDAY::MultiTrialReport::DEFAULTS[:theta]).to_f
theta_k = (ENV["FRIDAY_PASS_AT_K_THRESHOLD"] || FRIDAY::MultiTrialReport::DEFAULTS[:theta_k]).to_f
k = (ENV["FRIDAY_TRIALS"] || FRIDAY::MultiTrialReport::DEFAULTS[:k]).to_i
OptionParser.new do |o|
  o.on("--from PATH") { |v| paths << v }; o.on("--out PATH") { |v| out = v }
  o.on("--theta F", Float) { |v| theta = v }; o.on("--theta-k F", Float) { |v| theta_k = v }
  o.on("--k N", Integer) { |v| k = v }
end.parse!
paths.concat(ARGV)
abort "Error: --from DIR or summary.json required" if paths.empty?
md = FRIDAY::MultiTrialReport.render_markdown(
  FRIDAY::MultiTrialReport.build(FRIDAY::MultiTrialReport.load_summaries(paths), theta: theta, theta_k: theta_k, k: k)
)
out ? (FileUtils.mkdir_p(File.dirname(out)); File.write(out, md); puts "✓ Wrote #{out}") : puts(md)
