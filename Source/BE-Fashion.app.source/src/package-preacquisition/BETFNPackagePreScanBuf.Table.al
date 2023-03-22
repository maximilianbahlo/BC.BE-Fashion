table 5581071 "BET FN Package Pre. Scan Buf."
{
    Caption = 'Package Preacquisition Scan Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }

        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = CustomerContent;
        }

        field(4; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            DataClassification = CustomerContent;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }

        field(5; "Shipping Unit"; Code[10])
        {
            Caption = 'Shipping Unit';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Shipping Unit";
        }

        field(6; Lenght; Integer)
        {
            Caption = 'Length';
            DataClassification = CustomerContent;
        }

        field(7; Width; Integer)
        {
            Caption = 'Width';
            DataClassification = CustomerContent;
        }

        field(8; Height; Integer)
        {
            Caption = 'Height';
            DataClassification = CustomerContent;
        }

        field(9; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DataClassification = CustomerContent;
        }

        field(10; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DataClassification = CustomerContent;
        }

        field(11; "Allow Overship"; Boolean)
        {
            Caption = 'Allow Overship';
            DataClassification = CustomerContent;
        }

        field(12; Cancel; Boolean)
        {
            Caption = 'Cancel';
            DataClassification = CustomerContent;
        }

        field(13; "Quantity Factor"; Integer)
        {
            Caption = 'Quantity Factor';
            DataClassification = CustomerContent;
            InitValue = 1;
            MinValue = 1;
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