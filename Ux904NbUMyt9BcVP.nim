# Template to generate repetitive code in Nim
import random, strutils

# Template to generate repetitive function definitions
template generateRepeatedFunctions(funcNamePrefix: string, count: int, returnType: typedesc) =
  ## Generates 'count' number of functions with prefix 'funcNamePrefix' returning 'returnType'
  var i = 0
  while i < count:
    let funcName = ident(funcNamePrefix & $i)
    quote do:
      proc `funcName`() : `returnType` =
        result = default(type(result))
    inc(i)

# Example usage of the template
generateRepeatedFunctions("myFunc", 5, int)

# Template to generate repetitive variable declarations
template generateRepeatedVars(varPrefix: string, count: int, varType: typedesc) =
  ## Generates 'count' number of variables with prefix 'varPrefix' of type 'varType'
  var i = 0
  while i < count:
    let varName = ident(varPrefix & $i)
    quote do:
      var `varName`: `varType`
    inc(i)

# Example usage of variable template
generateRepeatedVars("temp", 3, string)

# Template to generate repetitive for loops
template generateRepeatedLoops(count: int, loopVar: string) =
  ## Generates 'count' number of for loops
  var i = 0
  while i < count:
    let loopName = ident("loop" & $i)
    quote do:
      for `loopVar` in 0..10:
        echo "Loop ", `loopName`, ": ", `loopVar`
    inc(i)

# Template to generate repetitive if statements
template generateRepeatedIfs(count: int) =
  ## Generates 'count' number of if statements
  var i = 0
  while i < count:
    let conditionVar = ident("condition" & $i)
    quote do:
      let `conditionVar` = rand(1) == 1
      if `conditionVar`:
        echo "Condition ", `conditionVar`, " is true"
      else:
        echo "Condition ", `conditionVar`, " is false"
    inc(i)

# Demonstration
proc main() =
  echo "Generated functions:"
  echo myFunc0()  # Should return 0 (default int)
  echo myFunc1()  # Should return 0 (default int)
  
  echo "\nGenerated variables:"
  temp0 = "Hello"
  temp1 = "World"
  temp2 = "Nim"
  echo temp0, " ", temp1, " ", temp2
  
  echo "\nGenerated if statements:"
  generateRepeatedIfs(3)

main()