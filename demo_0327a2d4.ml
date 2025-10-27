(* OCaml module usage demonstration *)
open Math_module

let () =
  (* Example calculations using the Math module *)
  Printf.printf "Addition: 5.0 + 3.0 = %f\n" (Math.add 5.0 3.0);
  Printf.printf "Subtraction: 5.0 - 3.0 = %f\n" (Math.subtract 5.0 3.0);
  Printf.printf "Multiplication: 5.0 * 3.0 = %f\n" (Math.multiply 5.0 3.0);
  Printf.printf "Division: 10.0 / 2.0 = %f\n" (Math.divide 10.0 2.0);
  Printf.printf "Power: 2.0 ^ 3.0 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "Square root of 16.0 = %f\n" (Math.square_root 16.0);
  Printf.printf "Sine of 1.0 radian = %f\n" (Math.sine 1.0);
  Printf.printf "Cosine of 1.0 radian = %f\n" (Math.cosine 1.0);
  Printf.printf "Natural log of 2.718 = %f\n" (Math.natural_log 2.718);
  Printf.printf "Absolute value of -5.0 = %f\n" (Math.absolute (-5.0));
  Printf.printf "Maximum of 10.0 and 7.0 = %f\n" (Math.max 10.0 7.0);
  Printf.printf "Factorial of 5 = %d\n" (Math.factorial 5);
  Printf.printf "GCD of 12 and 8 = %d\n" (Math.gcd 12 8);
  Printf.printf "LCM of 12 and 8 = %d\n" (Math.lcm 12 8)