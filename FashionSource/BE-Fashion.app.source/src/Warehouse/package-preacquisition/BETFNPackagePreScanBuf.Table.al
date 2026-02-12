table 5581071 "BET FN Package Pre. Scan Buf."
{
    Caption = 'Package Preacquisition Scan Buffer';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the no. of the vendor that sends the packages.';
        }

        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            ToolTip = 'Specifies the name of the vendor that sends the packages.';
        }

        field(4; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies from which order items should be packaged.';
        }

        field(5; "Shipping Unit"; Code[10])
        {
            Caption = 'Shipping Unit';
            TableRelation = "BET FN Shipping Unit";
            ToolTip = 'Specifies the format of the shipping unit or package.';
        }

        field(6; Lenght; Integer)
        {
            Caption = 'Length';
            ToolTip = 'Specifies which default length the packages should have in cm.';
        }

        field(7; Width; Integer)
        {
            Caption = 'Width';
            ToolTip = 'Specifies which default width the packages should have in cm.';
        }

        field(8; Height; Integer)
        {
            Caption = 'Height';
            ToolTip = 'Specifies which default height the packages should have in cm.';
        }

        field(9; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            ToolTip = 'Specifies which default net weight the packages should have in kg.';
        }

        field(10; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            ToolTip = 'Specifies which default gross weight the packages should have in kg.';
        }

        field(11; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            ToolTip = 'Specifies wheather overship of the package shipment is allowed or not.';
        }

        field(12; Cancel; Boolean)
        {
            Caption = 'Cancel';
            ToolTip = 'Specifies whether to reduce the quantity on the next scan of the EAN.';
        }

        field(13; "Quantity Factor"; Integer)
        {
            Caption = 'Quantity Factor';
            InitValue = 1;
            MinValue = 1;
            ToolTip = 'Specifies the quantity used per scan.';
        }
    }

    keys
    {
        key(Key1; "Line No.")
        {
            Clustered = true;
        }
    }
}