require 'matrix'

prev_coords = Set::new
closest_dist = Float::INFINITY
File.open("input.txt", "r").each_line do |wire_path|
  curr_pos = Vector[0, 0]
  own_coords = Set::new
  wire_path.split(",") do |step|
    dirn = case step[0]
      when 'U' then Vector[0, 1]
      when 'D' then Vector[0, -1]
      when 'L' then Vector[-1, 0]
      when 'R' then Vector[1, 0]
      else raise "Invalid direction #{step[0]}"
    end
    (1..step[1..].to_i).each do
      curr_pos += dirn
      own_coords << curr_pos
      if prev_coords.include?(curr_pos)
        closest_dist = [closest_dist, curr_pos[0].abs + curr_pos[1].abs].min
      end
    end
  end
  prev_coords.merge(own_coords)
end

puts closest_dist
