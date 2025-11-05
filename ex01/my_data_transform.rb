require 'date'
require 'csv'

##
## QWASAR.IO -- my_data_transform
##

## @param {String} param_1
## @return {string[]}
##
def my_data_transform(param_1)
  lines = param_1.split("\n")
  header = lines.first
  rows = lines[1..-1]

  result = [header]  

  rows.each do |line|
    cols = line.split(",")
    
    
    email = cols[4]
    provider = email.split("@")[1]  
    cols[4] = provider

    
    age = cols[5].to_i
    age_group =
      if age >= 1 && age <= 20
        "1->20"
      elsif age >= 21 && age <= 40
        "21->40"
      elsif age >= 41 && age <= 65
        "41->65"
      else
        "66->99"
      end
    cols[5] = age_group

    
    order_at = cols[9]
    dt = DateTime.parse(order_at)

    hour = dt.hour
    period =
      if hour >= 6 && hour < 12
        "morning"
      elsif hour >= 12 && hour < 18
        "afternoon"
      else
        "evening"
      end
    cols[9] = period

    
    result << cols.join(",")
  end

  return result
end
