table 5581062 "BET FN Package Pre. Int. P."
{
    Caption = 'Package Preacquisition Internal Package';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Int. P.";
    DrillDownPageId = "BET FN Package Pre. Int. P.";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
        }

        field(2; "Internal Package No."; Integer)
        {
            Caption = 'Internal Package No.';
            DataClassification = CustomerContent;
        }

        field(3; Lenght; Decimal)
        {
            Caption = 'Length';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(4; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(5; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(6; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(7; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }

        field(8; "No. of Packages"; Integer)
        {
            Caption = 'No. of Packages';
            DataClassification = CustomerContent;
        }

        field(9; "Qty. per Package Unit"; Decimal)
        {
            Caption = 'Qty. per Package Unit';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }

        field(10; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Internal Package No.")
        {
            Clustered = true;
        }
    }
}