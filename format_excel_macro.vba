' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format alternating rows
    Dim i As Integer
    For i = 2 To 100 Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Set column widths for specific columns if needed
    Columns("A:A").ColumnWidth = 15
    Columns("B:B").ColumnWidth = 20
    Columns("C:C").ColumnWidth = 25
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub