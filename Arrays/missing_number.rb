#find missing number from n length array which contains values from 1 to n

def missing_number(arr)
  n = arr.length + 1
  sum = (n * (n+1))/2
  arr_sum  = arr.sum
  
  return sum - arr_sum
end

def missing_number(arr) 
  n = arr.length + 1 

  seen = Array.new(n, false)
  (1..n).each do |i|
    seen << -1 
  end
  arr.each {|i| seen[i-1] = true}

  seen.each_with_index do |i, index|
    return index+1 unless i 
  end

end


test_cases = [
  { arr: [1, 2, 4, 5, 6], expected: 3 },
  { arr: [2, 3, 1, 5], expected: 4 },
  { arr: [1], expected: 2 },
  { arr: [2], expected: 1 },
  { arr: [1, 2, 3, 4, 6, 7, 8], expected: 5 },
  { arr: [5, 4, 2, 1], expected: 3 },
  { arr: [1, 3], expected: 2 },
  { arr: [2, 1], expected: 3 }
]

test_cases.each_with_index do |test, index|
  actual = missing_number(test[:arr])

  puts "Test Case #{index + 1}"
  puts "Array: #{test[:arr]}"
  puts "Expected: #{test[:expected]}"
  puts "Actual: #{actual}"

  if actual == test[:expected]
    puts "Result: ✅ PASS"
  else
    puts "Result: ❌ FAIL"
  end

  puts "-" * 40
end