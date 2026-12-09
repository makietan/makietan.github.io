require 'rake'
require 'tempfile'

load File.expand_path('../lib/tasks/embed.rake', __dir__)

def get_meta(url)
  { url: url, host: 'example.com', title: '取得したタイトル', image: '', description: '' }
end

def apply_embed(source)
  Tempfile.create('embed') do |file|
    file.write(source)
    file.flush
    original_argv = ARGV.dup
    ARGV.replace(['-f', 'lib/tasks/embed.rake', 'embed:apply', file.path])
    Rake::Task['embed:apply'].reenable
    Rake::Task['embed:apply'].invoke
    File.read(file.path, encoding: 'UTF-8')
  ensure
    ARGV.replace(original_argv) if original_argv
  end
end

def assert_includes(result, expected)
  raise "Expected output to include #{expected.inspect}" unless result.include?(expected)
end

result = apply_embed('[embed:https://example.com/one] [embed:https://example.com/two | 自分の & <タイトル> | 続き]')
assert_includes result, '<a href="https://example.com/one">'
assert_includes result, '<p>取得したタイトル</p>'
assert_includes result, '<a href="https://example.com/two">'
assert_includes result, '<p>自分の &amp; &lt;タイトル&gt; | 続き</p>'

result = apply_embed('[embed:https://example.com/ | ]')
assert_includes result, '<p>取得したタイトル</p>'

result = apply_embed('[embed:https://example.com/ | \[タイトル\] & 続き]')
assert_includes result, '<p>[タイトル] &amp; 続き</p>'

result = apply_embed('[embed:https://example.com/one][embed:https://example.com/two]')
assert_includes result, '<a href="https://example.com/one">'
assert_includes result, '<a href="https://example.com/two">'

puts 'Embed tests passed'