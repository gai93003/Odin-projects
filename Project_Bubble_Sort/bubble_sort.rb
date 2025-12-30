=begin
Build a method #bubble_sort that takes an array and returns a sorted array. It must use the bubble sort methodology (using #sort would be pretty pointless, wouldn’t it?).
> bubble_sort([4,3,78,2,0,2])
=> [0,2,2,3,4,78]

=end

def bubble_sort(arr)

  loop do
    swapped_pos = false

    (0...arr.length - 1).each do |item|
      if arr[item] > arr[item + 1]
        arr[item], arr[item + 1] = arr[item + 1], arr[item]
        swapped_pos = true
      end
    end

    break unless swapped_pos
  end

  arr
end

arr = [4, 3, 78, 2, 0, 2]
puts bubble_sort(arr)