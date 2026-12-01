freqs = Hash.new
File.open("input.txt", "r").each_line do
  id = it.to_i
  freqs[id] = freqs.fetch(id, 0) + 1
end
puts freqs.sort_by{-_2}[...3].map{it[0]}.inject(:*)
