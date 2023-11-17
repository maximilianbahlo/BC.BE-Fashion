table 5581076 "BET FN Whse. Receipt P. Header"
{
    Caption = 'Warehouse Receipt Package Header';
    DataClassification = CustomerContent;
    DrillDownPageId = "BET FN Whse. Receipt Packages";
    LookupPageId = "BET FN Whse. Receipt Packages";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }

        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
        }

        field(4; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }

        field(5; Lenght; Decimal)
        {
            Caption = 'Length';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }

        field(6; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }

        field(7; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }

        field(8; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }

        field(9; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
        }

        field(10; "Package Preacquisition No."; Code[20])
        {
            Caption = 'Package Preacquisition No.';
            TableRelation = "BET FN Package Preacqu. Header";
        }

        field(11; "Created From"; Code[50])
        {
            Caption = 'Created From';
        }

        field(12; "Created Date"; Date)
        {
            Caption = 'Created Date';
        }

        field(13; "Created Time"; Time)
        {
            Caption = 'Created Time';
        }

        field(14; "Shipping Label printed"; Boolean)
        {
            Caption = 'Shipping Label printed';
        }

        field(15; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
        }

        field(16; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("BET FN Whse. Receipt P. Line".Quantity where("Document No." = field("No.")));
        }

        field(17; Status; Enum "BET FN Whse. Receipt P. Status")
        {
            Caption = 'Status';
        }

        field(18; "Whse. Receipt Freight No."; Code[20])
        {
            Caption = 'Whse. Receipt Freight No.';
            TableRelation = "BET FN Whse. Rcpt. Freight H.";
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

}