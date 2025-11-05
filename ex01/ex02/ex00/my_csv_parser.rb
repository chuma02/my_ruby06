##
## QWASAR.IO -- my_csv_parser
##

## @param {String} param_1
## @param {String} param_2
##
## @return {string[][]}
##

def my_csv_parser(param_1, param_2)
   
    lines = param_1.split("\n")
  
   
    result = lines.map { |line| line.split(param_2) }
  
    return result
  end
  