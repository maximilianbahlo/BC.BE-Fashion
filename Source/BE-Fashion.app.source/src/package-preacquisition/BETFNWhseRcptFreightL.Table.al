table 5581075 "BET FN Whse. Rcpt. Freight L."
{
    Caption = 'Warehouse Receipt Freight Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }

        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(3; "Whse. Rcpt. Package No."; Code[20])
        {
            Caption = 'Warehouse Receipt Package No.';
            TableRelation = "BET FN Whse. Receipt P. Header";
        }

        field(4; "Package Preacquisition No."; Code[20])
        {
            Caption = 'Package Preacquisition No.';
            TableRelation = "BET FN Package Preacqu. Header";
        }

        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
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