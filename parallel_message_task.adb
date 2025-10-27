with Ada.Text_IO;
with Ada.Task_Identification;
with Ada.Numerics.Float_Random;

procedure Parallel_Message_Task is
   package TIO renames Ada.Text_IO;
   package Rand renames Ada.Numerics.Float_Random;
   
   -- 定义任务类型
   task type Message_Task is
      entry Start(Msg: String);
   end Message_Task;
   
   -- 实现任务
   task body Message_Task is
      My_Message : String(1..100);
      Actual_Length : Natural;
      Seed : Rand.Generator;
   begin
      accept Start(Msg: String) do
         My_Message(1..Msg'Length) := Msg;
         Actual_Length := Msg'Length;
      end Start;
      
      -- 生成随机延迟
      Rand.Reset(Seed);
      delay Duration(Rand.Random(Seed) * 2.0); -- 最多2秒的随机延迟
      
      TIO.Put_Line("Task " & 
         Ada.Task_Identification.Image(Ada.Task_Identification.Current_Task) & 
         " says: " & My_Message(1..Actual_Length));
   end Message_Task;
   
   -- 创建任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   TIO.Put_Line("Starting parallel tasks...");
   
   Task1.Start("Hello from Task 1!");
   Task2.Start("Greetings from Task 2!");
   Task3.Start("Message from Task 3!");
   
   TIO.Put_Line("All tasks started.");
   
   -- 等待一些时间以确保所有任务完成
   delay 3.0;
   
   TIO.Put_Line("Program completed.");
end Parallel_Message_Task;