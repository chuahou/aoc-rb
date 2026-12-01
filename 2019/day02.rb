mem = File.open("input.txt", "r").readline.split(",").map(&:to_i)
mem[1] = 12
mem[2] = 2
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
puts mem[0]
