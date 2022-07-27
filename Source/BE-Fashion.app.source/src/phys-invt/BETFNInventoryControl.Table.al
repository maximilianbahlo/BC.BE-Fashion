/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
table 5407533 "BET FN Inventory Control"
{
    Caption = 'Inventory Control';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location;
        }
        field(4; "Phys. Inventory Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Date';
            NotBlank = true;
        }
        field(5; "Phys. Inventory Date Precision"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Date Precision';
            OptionCaption = ' ,Morning,Evening';
            OptionMembers = " ",Morning,Evening;
        }
        field(6; "Phys. Inventory Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Type';
            OptionCaption = 'Phys. Inventory,Inventory Adjustment';
            OptionMembers = "Phys. Inventory","Inventory Adjustment";
        }
        field(7; "Shelf No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shelf No.';
        }
        field(8; "Expect Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Expect Qty.';
        }
        field(9; "Actual Qty."; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty.';

            trigger OnValidate()
            begin
                Difference := "Actual Qty." - "Expect Qty.";
            end;
        }
        field(10; Difference; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Difference';
        }
    }

    keys
    {
        key(Key1; "Location Code", "Phys. Inventory Date", "Phys. Inventory Date Precision", "Phys. Inventory Type", "Shelf No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

