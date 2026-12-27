# Command-line demo for ARA 5246 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5246"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5246.summary(lang)
puts Ara5246.privacy_note(lang)
puts
puts "== Ideas =="
Ara5246::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5246.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5246.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5246.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5246::Task.new("venue", true), Ara5246::Task.new("cake")]
guests = [Ara5246::Guest.new("Ana", 1, true), Ara5246::Guest.new("Bob", 1)]
moments = [Ara5246::Moment.new("19:00", "arrival"), Ara5246::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5246.tasks_done(tasks)}/#{tasks.size} (#{Ara5246.progress(Ara5246.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5246.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5246.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5246.budget_share(195.5, guests.size)}"
puts Ara5246.retrospective(moments, lang)
puts Ara5246.welcome("Allyson", lang)
