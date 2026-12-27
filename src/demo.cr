# Command-line demo for ARA 5410 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5410"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5410.summary(lang)
puts Ara5410.privacy_note(lang)
puts
puts "== Ideas =="
Ara5410::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5410.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5410.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5410.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5410::Task.new("venue", true), Ara5410::Task.new("cake")]
guests = [Ara5410::Guest.new("Ana", 1, true), Ara5410::Guest.new("Bob", 1)]
moments = [Ara5410::Moment.new("19:00", "arrival"), Ara5410::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5410.tasks_done(tasks)}/#{tasks.size} (#{Ara5410.progress(Ara5410.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5410.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5410.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5410.budget_share(195.5, guests.size)}"
puts Ara5410.retrospective(moments, lang)
puts Ara5410.welcome("Allyson", lang)
