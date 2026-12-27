# Command-line demo for ARA 5323 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5323"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5323.summary(lang)
puts Ara5323.privacy_note(lang)
puts
puts "== Ideas =="
Ara5323::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5323.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5323.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5323.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5323::Task.new("venue", true), Ara5323::Task.new("cake")]
guests = [Ara5323::Guest.new("Ana", 1, true), Ara5323::Guest.new("Bob", 1)]
moments = [Ara5323::Moment.new("19:00", "arrival"), Ara5323::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5323.tasks_done(tasks)}/#{tasks.size} (#{Ara5323.progress(Ara5323.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5323.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5323.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5323.budget_share(195.5, guests.size)}"
puts Ara5323.retrospective(moments, lang)
puts Ara5323.welcome("Allyson", lang)
