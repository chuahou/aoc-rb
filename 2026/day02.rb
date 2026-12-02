map = "roygbv".chars.lazy.cycle.with_index
prog = File.open("input.txt", "r").readline.chomp
prog.chars.each do |next_waypoint|
  map = map.drop(1).drop_while { it[0] != next_waypoint }
end
puts map.take(1).force[0][1]
puts prog.length * 6 - 5
