' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format the active worksheet
    With ActiveSheet
        ' Set column widths
        .Columns("A:E").ColumnWidth = 15
        
        ' Format header row
        With .Rows(1)
            .Font.Bold = True
            .Interior.Color = RGB(79, 129, 189) ' Blue background
            .Font.Color = RGB(255, 255, 255) ' White text
            .HorizontalAlignment = xlCenter
        End With
        
        ' Format the data range (assuming data exists)
        Dim lastRow As Long
        Dim lastCol As Long
        lastRow = .Cells(.Rows.Count, 1).End(xlUp).Row
        lastCol = .Cells(1, .Columns.Count).End(xlToLeft).Column
        
        ' Apply borders to the data range
        With .Range(.Cells(1, 1), .Cells(lastRow, lastCol))
            .Borders.LineStyle = xlContinuous
            .Borders.Weight = xlThin
        End With
        
        ' Auto-fit columns if needed
        .Columns("A:E").AutoFit
    End With
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub