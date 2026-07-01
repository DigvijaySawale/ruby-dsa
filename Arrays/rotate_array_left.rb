def rotate_left(arr, k)
  n = arr.length
  return arr if n == 0

  k = k%n
  left = arr[0...k]
  right = arr[k..]
  return right+left
end


def reverse(arr, left, right)
  while left < right 
    arr[left], arr[right] = arr[right], arr[left]
    left += 1 
    right -= 1
  end
  arr
end

def rotate_left(arr, k) 
  n = arr.length 
  return arr if n == 0
  k = k%n 
  reverse(arr, 0, k-1)
  reverse(arr, k, n-1)
  reverse(arr, 0, n-1)
  arr
end

test_cases = [
  # 1. Normal rotation
  { arr: [1, 2, 3, 4, 5], k: 2, expected: [3, 4, 5, 1, 2] },

  # 2. Rotate by 1
  { arr: [1, 2, 3, 4, 5], k: 1, expected: [2, 3, 4, 5, 1] },

  # 3. Rotate by 0
  { arr: [1, 2, 3, 4, 5], k: 0, expected: [1, 2, 3, 4, 5] },

  # 4. Rotate by array length
  { arr: [1, 2, 3, 4, 5], k: 5, expected: [1, 2, 3, 4, 5] },

  # 5. Rotate by more than array length
  { arr: [1, 2, 3, 4, 5], k: 7, expected: [3, 4, 5, 1, 2] },

  # 6. Single element array
  { arr: [10], k: 3, expected: [10] },

  # 7. Empty array
  { arr: [], k: 2, expected: [] },

  # 8. Two element array
  { arr: [1, 2], k: 1, expected: [2, 1] },

  # 9. Array with duplicate values
  { arr: [1, 2, 2, 3, 3], k: 2, expected: [2, 3, 3, 1, 2] },

  # 10. Negative numbers
  { arr: [-1, -2, -3, -4], k: 3, expected: [-4, -1, -2, -3] },

  # 11. Mixed positive and negative
  { arr: [-1, 2, -3, 4, 5], k: 2, expected: [-3, 4, 5, -1, 2] },

  # 12. Large k (multiple wraps)
  { arr: [1, 2, 3, 4], k: 10, expected: [3, 4, 1, 2] }
]


test_cases.each_with_index do |test, index|
  actual = rotate_left(test[:arr], test[:k])

  puts "Test Case #{index + 1}"
  puts "Array: #{test[:arr]}"
  puts "k: #{test[:k]}"
  puts "Expected: #{test[:expected]}"
  puts "Actual: #{actual}"

  if actual == test[:expected]
    puts "Result: ✅ PASS"
  else
    puts "Result: ❌ FAIL"
  end

  puts "-" * 40
end