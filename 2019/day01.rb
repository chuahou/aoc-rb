def fuel_req(mass)
  [(mass.div 3) - 2, 0].max
end

puts File.open("input.txt", "r").each_line.map(&:to_i).map(&method(:fuel_req)).sum

def fuel_req_rec(mass)
  return 0 if mass.zero?
  fuel_req(mass).then { it + fuel_req_rec(it) }
end

puts File.open("input.txt", "r").each_line.map(&:to_i).map(&method(:fuel_req_rec)).sum