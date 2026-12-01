puts File.open("input.txt", "r").each_line.map { (it.to_i.div 3) - 2 }.sum
