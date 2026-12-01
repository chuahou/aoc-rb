File.open("input.txt", "r").readlines
  .map(&:to_i)
  .tally
  .sort_by { _2 }
  .map { it[0] }
  .then { [it[-3...], it[...3]] }
  .each { puts it.inject(:*) }
