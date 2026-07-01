def second_largest(arr) 
  return arr.sort.uniq[-2]
end

def second_largest(arr) 
  large = -Float::INFINITY
  second = -Float::INFINITY

  arr.each do |i|
    if(i > large)
      second = large 
      large = i
    elsif (i > second && i != large)
      second = i
    end
  end
  return second
end

test_cases = [
  { arr: [10, 20, 30, 40, 50], expected: 40 },
  { arr: [12, 45, 7, 89, 23], expected: 45 },
  { arr: [100, 90, 80, 70, 60], expected: 90 },
  { arr: [10, 50, 50, 30, 20], expected: 30 },
  { arr: [25, 25, 25, 25], expected: nil },
  { arr: [10], expected: nil },
  { arr: [5, 10], expected: 5 },
  { arr: [-10, -20, -5, -15], expected: -10 },
  { arr: [-5, 0, 15, 8, -2], expected: 8 },
  { arr: [2147483647, 100, 2147483646, 0], expected: 2147483646 }
]

test_cases.each_with_index do |test, index|
  actual = second_largest(test[:arr])

  puts "Test Case #{index + 1}"
  puts "Array: #{test[:arr]}"
  puts "Expected: #{test[:expected].inspect}"
  puts "Actual: #{actual.inspect}"

  if actual == test[:expected]
    puts "Result: ✅ PASS"
  else
    puts "Result: ❌ FAIL"
  end

  puts "-" * 40
end