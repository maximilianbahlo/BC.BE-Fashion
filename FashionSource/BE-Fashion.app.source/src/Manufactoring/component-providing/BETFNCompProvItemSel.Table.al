table 5232575 "BET FN Comp. Prov. Item Sel."
{
    Caption = 'Component Providing Item Selection';
    DataClassification = CustomerContent;
    AllowInCustomizations = AsReadOnly;
    TableType = Temporary;
    Access = Public;
    Extensible = true;
    Permissions = tabledata "Item Variant" = r;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the Entry No.';
        }
        field(10; "Old Item No."; Code[20])
        {
            Caption = 'Old Item No.';
            ToolTip = 'Specifies the Old Item No.';
        }
        field(11; "Old Variant Code"; Code[10])
        {
            Caption = 'Old Variant Code';
            ToolTip = 'Specifies the Old Variant Code.';
        }
        field(12; "Old Colour Code"; Code[35])
        {
            Caption = 'Old Colour Code';
            ToolTip = 'Specifies the Old Colour Code.';
        }
        field(13; "Old Quantity"; Decimal)
        {
            Caption = 'Old Quantity';
            ToolTip = 'Specifies the Old Quantity.';
        }
        field(20; "New Item No."; Code[20])
        {
            Caption = 'New Item No.';
            ToolTip = 'Specifies the New Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
            begin
                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", Rec."New Item No.");
                ItemVariant.SetRange("BET FN Colour", Rec."Old Colour Code");
                if ItemVariant.Count() = 1 then begin
                    ItemVariant.FindFirst();
                    Rec."New Variant Code" := ItemVariant.Code;
                    Rec."New Colour Code" := ItemVariant."BET FN Colour";
                end;
            end;
        }
        field(21; "New Variant Code"; Code[10])
        {
            Caption = 'New Variant Code';
            ToolTip = 'Specifies the New Variant Code.';
        }
        field(22; "New Colour Code"; Code[35])
        {
            Caption = 'New Colour Code';
            ToolTip = 'Specifies the New Colour Code.';
        }
        field(23; "New Quantity"; Decimal)
        {
            Caption = 'New Quantity';
            ToolTip = 'Specifies the New Quantity.';
            MinValue = 1;
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
