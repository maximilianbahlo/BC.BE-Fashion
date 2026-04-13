/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
table 5407533 "BET FN Inventory Control"
{
    Caption = 'Inventory Control';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Pending;
    ObsoleteReason = '#48508 Pending removal - deprecated table (will be removed in version 30.5)';
    ObsoleteTag = '27.5';

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(4; "Phys. Inventory Date"; Date)
        {
            Caption = 'Phys. Inventory Date';
            NotBlank = true;
            ToolTip = 'Specifies the Physical Inventory Date.';
        }
        field(5; "Phys. Inventory Date Precision"; Option)
        {
            Caption = 'Phys. Inventory Date Precision';
            OptionCaption = ' ,Morning,Evening';
            OptionMembers = " ",Morning,Evening;
            ToolTip = 'Specifies the Date Precision for Physical Inventory.';
        }
        field(6; "Phys. Inventory Type"; Option)
        {
            Caption = 'Phys. Inventory Type';
            OptionCaption = 'Phys. Inventory,Inventory Adjustment';
            OptionMembers = "Phys. Inventory","Inventory Adjustment";
            ToolTip = 'Specifies the Physical Inventory Type.';
        }
        field(7; "Shelf No."; Integer)
        {
            Caption = 'Shelf No.';
            ToolTip = 'Specifies the Shelf No.';
        }
        field(8; "Expect Qty."; Decimal)
        {
            Caption = 'Expect Qty.';
            ToolTip = 'Specifies the Expected Quantity.';
        }
        field(9; "Actual Qty."; Decimal)
        {
            Caption = 'Actual Qty.';
            ToolTip = 'Specifies the Actual Quantity.';
            trigger OnValidate()
            begin
                Difference := "Actual Qty." - "Expect Qty.";
            end;
        }
        field(10; Difference; Decimal)
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the Difference.';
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

