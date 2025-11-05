require 'json'

##
## QWASAR.IO -- my_data_process
##

## @param {String[]} param_1
## @return {string}
##
def my_data_process(param_1)
  header = param_1[0].split(",")
  data_lines = param_1[1..-1]

  
  ignore_columns = ["FirstName", "LastName", "UserName", "Coffee Quantity"]

  
  result = {}

  
  header.each_with_index do |col, index|
    next if ignore_columns.include?(col)
    result[col] = {}
  end

  
  data_lines.each do |line|
    values = line.split(",")

    header.each_with_index do |col, index|
      next if ignore_columns.include?(col)
      val = values[index]
      
      result[col][val] = (result[col][val] || 0) + 1
    end
  end

  # Convert to JSON string
  return result.to_json
end
