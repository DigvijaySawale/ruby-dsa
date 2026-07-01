# def remove_duplicates(arr) 
#   return arr.uniq
# end

def remove_duplicates(arr)
  set = Set.new
  result = []
  arr.each do |i|
    unless set.include?(i)
      result << i
      set.add(i)
    end
  end

  result

end

test_cases = [
  { arr: [1, 2, 2, 3, 4, 4, 5], expected: [1, 2, 3, 4, 5] },
  { arr: [1, 2, 3, 4, 5], expected: [1, 2, 3, 4, 5] },
  { arr: [7, 7, 7, 7], expected: [7] },
  { arr: [], expected: [] },
  { arr: [10], expected: [10] },
  { arr: [1, 2, 1, 2, 1, 2], expected: [1, 2] },
  { arr: [5, 1, 3, 2, 4], expected: [5, 1, 3, 2, 4] },
  { arr: [-1, -2, -2, -3, -1], expected: [-1, -2, -3] },
  { arr: [0, 1, 0, -1, 1, 2], expected: [0, 1, -1, 2] },
  { arr: [1000000, 999999, 1000000, 999999], expected: [1000000, 999999] }
]

test_cases.each_with_index do |test, index|
  actual = remove_duplicates(test[:arr])

  puts "Test Case #{index + 1}"
  puts "Array: #{test[:arr].inspect}"
  puts "Expected: #{test[:expected].inspect}"
  puts "Actual: #{actual.inspect}"

  if actual == test[:expected]
    puts "Result: ✅ PASS"
  else
    puts "Result: ❌ FAIL"
  end

  puts "-" * 40
end