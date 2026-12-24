# Command-line demo for ARA 4021 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4021"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4021.summary(lang)
puts Ara4021.privacy_note(lang)
puts
puts "== Ideas =="
Ara4021::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4021.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4021.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4021.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4021::Task.new("venue", true), Ara4021::Task.new("cake")]
guests = [Ara4021::Guest.new("Ana", 1, true), Ara4021::Guest.new("Bob", 1)]
moments = [Ara4021::Moment.new("19:00", "arrival"), Ara4021::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4021.tasks_done(tasks)}/#{tasks.size} (#{Ara4021.progress(Ara4021.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4021.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4021.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4021.budget_share(195.5, guests.size)}"
puts Ara4021.retrospective(moments, lang)
puts Ara4021.welcome("Allyson", lang)
