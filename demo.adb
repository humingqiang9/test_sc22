-- Demo program to test the Math_Operations package
with Ada.Text_IO; use Ada.Text_IO;
with Math_Operations; use Math_Operations;

procedure Demo is
   Result : Float;
begin
   Put_Line("Testing Math_Operations package:");
   
   Result := Add(5.0, 3.0);
   Put_Line("5 + 3 = " & Float'Image(Result));
   
   Result := Subtract(10.0, 4.0);
   Put_Line("10 - 4 = " & Float'Image(Result));
   
   Result := Multiply(6.0, 7.0);
   Put_Line("6 * 7 = " & Float'Image(Result));
   
   Result := Divide(15.0, 3.0);
   Put_Line("15 / 3 = " & Float'Image(Result));
   
   Result := Power(2.0, 3.0);
   Put_Line("2 ^ 3 = " & Float'Image(Result));
   
   Result := Square_Root(16.0);
   Put_Line("Square root of 16 = " & Float'Image(Result));
   
   Put_Line("All operations completed successfully!");
end Demo;