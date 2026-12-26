# Command-line demo for ARA 4373 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4373"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4373.summary(lang)
puts Ara4373.privacy_note(lang)
puts
puts "== Ideas =="
Ara4373::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4373.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4373.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4373.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4373::Task.new("venue", true), Ara4373::Task.new("cake")]
guests = [Ara4373::Guest.new("Ana", 1, true), Ara4373::Guest.new("Bob", 1)]
moments = [Ara4373::Moment.new("19:00", "arrival"), Ara4373::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4373.tasks_done(tasks)}/#{tasks.size} (#{Ara4373.progress(Ara4373.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4373.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4373.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4373.budget_share(195.5, guests.size)}"
puts Ara4373.retrospective(moments, lang)
puts Ara4373.welcome("Allyson", lang)
