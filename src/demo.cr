# Command-line demo for ARA 5536 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5536"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5536.summary(lang)
puts Ara5536.privacy_note(lang)
puts
puts "== Ideas =="
Ara5536::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5536.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5536.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5536.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5536::Task.new("venue", true), Ara5536::Task.new("cake")]
guests = [Ara5536::Guest.new("Ana", 1, true), Ara5536::Guest.new("Bob", 1)]
moments = [Ara5536::Moment.new("19:00", "arrival"), Ara5536::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5536.tasks_done(tasks)}/#{tasks.size} (#{Ara5536.progress(Ara5536.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5536.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5536.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5536.budget_share(195.5, guests.size)}"
puts Ara5536.retrospective(moments, lang)
puts Ara5536.welcome("Allyson", lang)
