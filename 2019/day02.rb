class MemoizedProgram
  def self.prog
    @prog ||= File.open("input.txt", "r").readline.split(",").map(&:to_i)
  end
end

def run(noun, verb)
  mem = MemoizedProgram.prog.dup
  mem[1] = noun
  mem[2] = verb
  ptr = 0
  loop do
    case opcode = mem[ptr]
    in 1..2 => op_idx
      op = [:+, :*][op_idx - 1].to_proc
      mem[mem[ptr+3]] = op.call(mem[mem[ptr+1]], mem[mem[ptr+2]])
      ptr += 4
    in 99
      break
    else
      raise "Invalid opcode #{opcode} at address #{ptr}"
    end
  end
  mem[0]
end

puts run(12, 2)

(0..).each do |x|
  (0..x).each do |y|
    try = ->(x, y) do
      if run(x, y) == 19690720
        puts x * 100 + y
        exit(0)
      end
    end
    try.call(x, y)
    try.call(y, x) if x != y
  end
end
