# Command-line demo for ARA 5534 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5534"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5534.summary(lang)
puts Ara5534.privacy_note(lang)
puts
puts "== Ideas =="
Ara5534::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5534.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5534.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5534.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5534::Task.new("venue", true), Ara5534::Task.new("cake")]
guests = [Ara5534::Guest.new("Ana", 1, true), Ara5534::Guest.new("Bob", 1)]
moments = [Ara5534::Moment.new("19:00", "arrival"), Ara5534::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5534.tasks_done(tasks)}/#{tasks.size} (#{Ara5534.progress(Ara5534.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5534.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5534.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5534.budget_share(195.5, guests.size)}"
puts Ara5534.retrospective(moments, lang)
puts Ara5534.welcome("Allyson", lang)
