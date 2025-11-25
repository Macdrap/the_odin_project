def bubble_sort(number_list)
  sorted_list = []
  (1..number_list.length).each do
    min_index = number_list.index(number_list.min)
    sorted_list << number_list.min
    number_list.delete_at(min_index)
  end
  sorted_list
end

