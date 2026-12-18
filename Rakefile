desc "Create a dated post in _posts: rake \"post[Chess RPG]\""
task :post do |_task, args|
  title = args.to_a.join(", ")
  abort 'Usage: rake "post[Post title]"' if title.strip.empty?
  sh "bash", File.join(__dir__, "utilities", "post.sh"), title
end
