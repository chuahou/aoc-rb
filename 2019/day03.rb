require 'matrix'

def walk_path(path)
  curr_pos = Vector[0, 0]
  num_steps = 0
  path.split(",").each do |step|
    dirn = case step[0]
      when 'U' then Vector[0, 1]
      when 'D' then Vector[0, -1]
      when 'L' then Vector[-1, 0]
      when 'R' then Vector[1, 0]
      else raise "Invalid direction #{step[0]}"
    end
    (1..step[1..].to_i).each do
      curr_pos += dirn
      num_steps += 1
      yield [curr_pos, num_steps]
    end
  end
end

case File.open("input.txt", "r").readlines
in [path1, path2]
  closest_dist = Float::INFINITY
  fewest_steps = Float::INFINITY
  wire1_coords = {}
  walk_path(path1) do |pos, num_steps|
    wire1_coords.include?(pos) || (wire1_coords[pos] = num_steps)
  end
  wire1_coords.delete(Vector[0, 0])
  walk_path(path2) do |pos, num_steps|
    if wire1_coords.include?(pos)
      closest_dist = [closest_dist, pos[0].abs + pos[1].abs].min
      fewest_steps = [fewest_steps, wire1_coords[pos] + num_steps].min
    end
  end
  puts closest_dist, fewest_steps
else
  raise "Wrong number of lines"
end
