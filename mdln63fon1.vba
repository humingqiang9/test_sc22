' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set the active worksheet
    Set ws = ActiveSheet
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to used range
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format data rows with alternating colors
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format numeric columns
    Dim j As Long
    For j = 1 To lastCol
        If WorksheetFunction.CountA(ws.Range(ws.Cells(2, j), ws.Cells(lastRow, j))) > 0 Then
            If IsNumeric(ws.Cells(2, j).Value) Or IsNumeric(ws.Cells(3, j).Value) Then
                ws.Columns(j).NumberFormat = "#,##0.00"
            End If
        End If
    Next j
    
    ' Adjust row heights
    ws.Rows.RowHeight = 15
    
    ' Add a title to the sheet
    ws.Range("A1").Select
    ws.Range("A1").Value = "FORMATTED DATA"
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation, "Format Complete"
End Sub