package Math_Pkg is
   -- Function to add two numbers
   function Add(A, B : Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float;
   
   -- Function to calculate power of a number
   function Power(Base, Exponent : Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : Float) return Float;
end Math_Pkg;

package body Math_Pkg is
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      I : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      end if;
      
      if Exponent = Float(I) then  -- Integer exponent
         if I > 0 then
            for J in 1..I loop
               Result := Result * Base;
            end loop;
         elsif I < 0 then
            Result := Power(Base, -Float(I));
            Result := 1.0 / Result;
         end if;
      else  -- Non-integer exponent, use logarithms (simplified approach)
         -- For a complete implementation, we would need to implement
         -- logarithm and exponential functions
         raise Program_Error with "Non-integer exponents not fully implemented";
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      New_X : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         New_X := 0.5 * (X + Value / X);
         exit when abs(New_X - X) < Tolerance;
         X := New_X;
      end loop;
      
      return New_X;
   end Square_Root;
end Math_Pkg;