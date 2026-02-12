table 5581075 "BET FN Whse. Rcpt. Freight L."
{
    Caption = 'Warehouse Receipt Freight Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line no. of the line.';
        }

        field(3; "Whse. Rcpt. Package No."; Code[20])
        {
            Caption = 'Warehouse Receipt Package No.';
            TableRelation = "BET FN Whse. Receipt P. Header";
            ToolTip = 'Specifies the number of the entered receipt package.';
        }

        field(4; "Package Preacquisition No."; Code[20])
        {
            Caption = 'Package Preacquisition No.';
            TableRelation = "BET FN Package Preacqu. Header";
            ToolTip = 'Specifies the number of the package preacquisition document from which the package was created.';
        }

        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total quantity of items that are in the whse. receipt package.';
        }

        field(6; Status; Enum "BET FN Whse. Receipt P. Status")
        {
            Caption = 'Status';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        BETFNWhseRcptFrMgt: Codeunit "BET FN Whse. Rcpt. Fr. Mgt.";
    begin
        BETFNWhseRcptFrMgt.DeleteWhseRcptFreightLine(Rec);
    end;
}