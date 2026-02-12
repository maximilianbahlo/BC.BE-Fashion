table 5581076 "BET FN Whse. Receipt P. Header"
{
    Caption = 'Warehouse Receipt Package Header';
    DataClassification = CustomerContent;
    DrillDownPageId = "BET FN Whse. Receipt Packages";
    LookupPageId = "BET FN Whse. Receipt Packages";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the number of the document.';
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the no. of the vendor that created the packages.';
        }

        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            ToolTip = 'Specifies the name of the vendor that created the packages.';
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
            ToolTip = 'Specifies the length in cm of the package.';
        }

        field(6; Width; Decimal)
        {
            Caption = 'Width';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the width in cm of the package.';
        }

        field(7; Height; Decimal)
        {
            Caption = 'Height';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the height in cm of the package.';
        }

        field(8; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the net weight in kg of the package.';
        }

        field(9; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the gross weight in kg of the package.';
        }

        field(10; "Package Preacquisition No."; Code[20])
        {
            Caption = 'Package Preacquisition No.';
            TableRelation = "BET FN Package Preacqu. Header";
            ToolTip = 'Specifies the number of the package preacquisition document from which the package was created.';
        }

        field(11; "Created From"; Code[50])
        {
            Caption = 'Created From';
            ToolTip = 'Specifies which user created the package.';
        }

        field(12; "Created Date"; Date)
        {
            Caption = 'Created Date';
            ToolTip = 'Specifies the date the package was created.';
        }

        field(13; "Created Time"; Time)
        {
            Caption = 'Created Time';
            ToolTip = 'Specifies the time the package was created.';
        }

        field(14; "Shipping Label printed"; Boolean)
        {
            Caption = 'Shipping Label printed';
            ToolTip = 'Specifies that a shipping label has already been printed for the package.';
        }

        field(15; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            ToolTip = 'Specifies that the package can overship the purchase order.';
        }

        field(16; "Total Quantity"; Decimal)
        {
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("BET FN Whse. Receipt P. Line".Quantity where("Document No." = field("No.")));
            ToolTip = 'Specifies the total quantity of items in the package.';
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