# Command-line demo for ARA 4462 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4462"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4462.summary(lang)
puts Ara4462.privacy_note(lang)
puts
puts "== Ideas =="
Ara4462::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4462.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4462.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4462.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4462::Task.new("venue", true), Ara4462::Task.new("cake")]
guests = [Ara4462::Guest.new("Ana", 1, true), Ara4462::Guest.new("Bob", 1)]
moments = [Ara4462::Moment.new("19:00", "arrival"), Ara4462::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4462.tasks_done(tasks)}/#{tasks.size} (#{Ara4462.progress(Ara4462.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4462.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4462.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4462.budget_share(195.5, guests.size)}"
puts Ara4462.retrospective(moments, lang)
puts Ara4462.welcome("Allyson", lang)
