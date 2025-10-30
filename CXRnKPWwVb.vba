Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White font
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as an example
    With ws.Columns(1)
        .ColumnWidth = 20
        .HorizontalAlignment = xlLeft
    End With
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in the sheet (if any)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Text, ".") > 0 Then
                ' Format as currency if it looks like a currency value
                If cell.Value > 1000 Then
                    cell.NumberFormat = "$#,##0.00"
                Else
                    cell.NumberFormat = "0.00"
                End If
            End If
        End If
    Next cell
    
    ' Add a title to the sheet if cell A1 is empty
    If ws.Range("A1").Value = "" Then
        ws.Range("A1").Value = "Formatted Data"
        ws.Range("A1").Font.Size = 14
        ws.Range("A1").Font.Bold = True
    End If
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation, "Format Complete"
End Sub