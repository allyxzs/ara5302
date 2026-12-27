# Command-line demo for ARA 5302 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5302"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5302.summary(lang)
puts Ara5302.privacy_note(lang)
puts
puts "== Ideas =="
Ara5302::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5302.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5302.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5302.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5302::Task.new("venue", true), Ara5302::Task.new("cake")]
guests = [Ara5302::Guest.new("Ana", 1, true), Ara5302::Guest.new("Bob", 1)]
moments = [Ara5302::Moment.new("19:00", "arrival"), Ara5302::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5302.tasks_done(tasks)}/#{tasks.size} (#{Ara5302.progress(Ara5302.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5302.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5302.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5302.budget_share(195.5, guests.size)}"
puts Ara5302.retrospective(moments, lang)
puts Ara5302.welcome("Allyson", lang)
