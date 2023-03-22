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
            DataClassification = CustomerContent;
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            DataClassification = CustomerContent;
        }

        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = CustomerContent;
        }

        field(4; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }

        field(5; Lenght; Decimal)
        {
            Caption = 'Length';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(6; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(7; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(8; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(9; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(10; "Package Preacquisition No."; Code[20])
        {
            Caption = 'Package Preacquisition No.';
            TableRelation = "BET FN Package Preacqu. Header";
            DataClassification = CustomerContent;
        }

        field(11; "Created From"; code[50])
        {
            Caption = 'Created From';
            DataClassification = CustomerContent;
        }

        field(12; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(13; "Created Time"; Time)
        {
            Caption = 'Created Time';
            DataClassification = CustomerContent;
        }

        field(14; "Shipping Label printed"; Boolean)
        {
            Caption = 'Shipping Label printed';
            DataClassification = CustomerContent;
        }

        field(15; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
        }

        field(18; "Whse. Receipt Freight No."; Code[20])
        {
            Caption = 'Whse. Receipt Freight No.';
            DataClassification = CustomerContent;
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

    trigger OnDelete()
    begin

    end;
}