map = "roygbv".chars.lazy.cycle.with_index
File.open("input.txt").readline.chomp.chars.each do |next_waypoint|
  map = map.drop(1).drop_while { it[0] != next_waypoint }
end
p map.take(1).force[0][1]