table 5079434 "BET FN Scan Document Buffer"
{
    Access = Public;
    Caption = 'Scan Document Buffer';
    DataClassification = CustomerContent;
    Extensible = true;
    TableType = Temporary;
    AllowInCustomizations = AsReadWrite;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number of the temporary scan buffer record.';
        }
        field(2; "Scan Input"; Code[50])
        {
            Caption = 'Scan Input';
            ToolTip = 'Specifies the original scan input before it is shortened for processing.';
        }
        field(3; Barcode; Code[20])
        {
            Caption = 'Barcode';
            ToolTip = 'Specifies the barcode or document identifier used to process the current scan.';
        }
        field(4; Cancel; Boolean)
        {
            Caption = 'Cancel';
            ToolTip = 'Specifies whether the scan removes a previously scanned unit or package.';
        }
        field(5; "Return Reason Code"; Code[10])
        {
            Caption = 'Return Reason Code';
            ToolTip = 'Specifies the return reason used to match or create a sales line.';
        }
        field(6; "Open Matrix"; Boolean)
        {
            Caption = 'Open Matrix';
            ToolTip = 'Specifies whether the scan opens the item matrix.';
        }
        field(7; "Last Item No."; Code[20])
        {
            Caption = 'Last Item No.';
            ToolTip = 'Specifies the number of the last scanned item.';
        }
        field(8; "Last Item Description"; Text[50])
        {
            Caption = 'Last Item Description';
            ToolTip = 'Specifies the description of the last scanned item.';
        }
        field(9; "Last Size"; Code[10])
        {
            Caption = 'Last Size';
            ToolTip = 'Specifies the size of the last scanned item variant.';
        }
        field(10; "Last Colour"; Code[35])
        {
            Caption = 'Last Colour';
            ToolTip = 'Specifies the colour code of the last scanned item variant.';
        }
        field(11; "Last Colour Text"; Text[50])
        {
            Caption = 'Last Colour Text';
            ToolTip = 'Specifies the colour description of the last scanned item variant.';
        }
        field(12; "Last Barcode"; Code[50])
        {
            Caption = 'Last Barcode';
            ToolTip = 'Specifies the barcode displayed for the last scanned item.';
        }
        field(13; "Last Variant Quantity"; Decimal)
        {
            Caption = 'Last Variant Quantity';
            ToolTip = 'Specifies the quantity of the last scanned item variant on the sales document.';
        }
        field(14; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            ToolTip = 'Specifies the total quantity on all item lines, including manually entered lines.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}