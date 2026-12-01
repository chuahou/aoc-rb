freqs = Hash.new
File.open("input.txt", "r").each_line do
  id = it.to_i
  freqs[id] = freqs.fetch(id, 0) + 1
end
freqs
  .sort_by { _2 }
  .map { it[0] }
  .yield_self { [it[-3...], it[...3]] }
  .map { puts it.inject(:*) }
