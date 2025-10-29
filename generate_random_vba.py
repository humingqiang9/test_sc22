import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of letters and numbers
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"excel_formatter_{random_string}_{timestamp}.vba"
    return filename

def create_vba_macro_content():
    """Return the VBA macro content for formatting an Excel sheet"""
    vba_content = """' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format the first column as having a special background
    If ws.UsedRange.Columns.Count >= 1 Then
        With ws.Columns(1)
            .Interior.Color = RGB(217, 225, 242) ' Light blue
        End With
    End If
    
    ' Format any cells with numbers to have 2 decimal places
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Value, ".") > 0 Then
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub"""
    return vba_content

def main():
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Get the VBA macro content
    vba_content = create_vba_macro_content()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()