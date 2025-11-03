Sub FillCellsLoop()
    Dim i As Integer
    Dim j As Integer
    
    ' 使用嵌套循环填充单元格
    For i = 1 To 10 ' 行
        For j = 1 To 5 ' 列
            ' 在单元格中填入值，例如填入 "Row-Col" 格式的数据
            Cells(i, j).Value = "R" & i & "-C" & j
        Next j
    Next i
    
    MsgBox "单元格填充完成！"
End Sub