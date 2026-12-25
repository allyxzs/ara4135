# Command-line demo for ARA 4135 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4135"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4135.summary(lang)
puts Ara4135.privacy_note(lang)
puts
puts "== Ideas =="
Ara4135::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4135.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4135.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4135.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4135::Task.new("venue", true), Ara4135::Task.new("cake")]
guests = [Ara4135::Guest.new("Ana", 1, true), Ara4135::Guest.new("Bob", 1)]
moments = [Ara4135::Moment.new("19:00", "arrival"), Ara4135::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4135.tasks_done(tasks)}/#{tasks.size} (#{Ara4135.progress(Ara4135.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4135.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4135.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4135.budget_share(195.5, guests.size)}"
puts Ara4135.retrospective(moments, lang)
puts Ara4135.welcome("Allyson", lang)
