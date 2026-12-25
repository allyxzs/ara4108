# Command-line demo for ARA 4108 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4108"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4108.summary(lang)
puts Ara4108.privacy_note(lang)
puts
puts "== Ideas =="
Ara4108::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4108.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4108.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4108.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4108::Task.new("venue", true), Ara4108::Task.new("cake")]
guests = [Ara4108::Guest.new("Ana", 1, true), Ara4108::Guest.new("Bob", 1)]
moments = [Ara4108::Moment.new("19:00", "arrival"), Ara4108::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4108.tasks_done(tasks)}/#{tasks.size} (#{Ara4108.progress(Ara4108.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4108.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4108.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4108.budget_share(195.5, guests.size)}"
puts Ara4108.retrospective(moments, lang)
puts Ara4108.welcome("Allyson", lang)
