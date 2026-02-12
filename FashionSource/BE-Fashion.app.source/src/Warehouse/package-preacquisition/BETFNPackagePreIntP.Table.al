table 5581062 "BET FN Package Pre. Int. P."
{
    Caption = 'Package Preacquisition Internal Package';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Package Pre. Int. P.";
    DrillDownPageId = "BET FN Package Pre. Int. P.";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the number of the assigned document.';
        }

        field(2; "Internal Package No."; Integer)
        {
            Caption = 'Internal Package No.';
            ToolTip = 'Specifies the internal No. of the used package dimension.';
        }

        field(3; Lenght; Decimal)
        {
            Caption = 'Length';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the length of the packages in cm.';
        }

        field(4; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the width of the packages in cm.';
        }

        field(5; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the height of the packages in cm.';
        }

        field(6; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the net weight of the packages in kg.';
        }

        field(7; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the gross weight of the packages in kg.';
        }

        field(8; "No. of Packages"; Integer)
        {
            Caption = 'No. of Packages';
            ToolTip = 'Specifies how many of these packages are assigned to this preacquisition.';
        }

        field(9; "Qty. per Package Unit"; Decimal)
        {
            Caption = 'Qty. per Package Unit';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of items used per package.';
        }

        field(10; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies which total quantity these packages have.';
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