/// <summary>
/// [store-manager]
/// </summary>
table 5079429 "BET FN Contact Statistic View"
{
    TableType = Temporary;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Source Table"; Integer)
        {
            Caption = 'Source Table';
        }
        field(3; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            ToolTip = 'Specifies the value of the Source No. field.';
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the value of the Description field.';
        }
        field(5; "Source No. 2"; Code[20])
        {
            Caption = 'Herkunftsnr. 2';
            ToolTip = 'Specifies the value of the Source No. 2 field.';
        }
        field(6; "Receipt No."; Code[50])
        {
            Caption = 'Receipt No.';
        }
        field(10; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the value of the Posting Date field.';
        }
        field(11; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the value of the Location Code field.';
        }
        field(12; "Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Location Name field.';
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No..';
            ToolTip = 'Specifies the value of the Item No. field.';
        }
        field(21; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
        }
        field(22; Colour; Code[35])
        {
            CalcFormula = lookup("Item Variant"."BET FN Colour" where("Item No." = field("Item No."),
                                                              Code = field("Variant Code")));
            Caption = 'Colour';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Colour field.';
        }
        field(23; "Size Run"; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("Item No."),
                                                                  Code = field("Variant Code")));
            Caption = 'Size Run';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Size Run field.';
        }
        field(24; Size; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("Item No."),
                                                            Code = field("Variant Code")));
            Caption = 'Size';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Size field.';
        }
        field(25; "Colour Text"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Colour Description field.';
        }
        field(26; "Item Description"; Text[50])
        {
            // CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            // FieldClass = FlowField;
            ObsoleteState = Pending;
            ObsoleteReason = '#28332 Pending removal - field will be removed in future.';
            ObsoleteTag = '23.0';
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(27; "Item Description 2"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(30; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the value of the Quantity field.';
        }
        field(31; "Sales Amount"; Decimal)
        {
            Caption = 'Sales Amount';
            ToolTip = 'Specifies the value of the Sales Amount field.';
        }
        field(50; "Brick View 1"; Text[50])
        {
        }
        field(51; "Brick View 2"; Text[50])
        {
        }
        field(52; "Brick View 3"; Decimal)
        {
        }
        field(53; "Brick View 4"; Text[50])
        {
        }
        field(54; "Brick View 5"; Decimal)
        {
        }
        field(55; "Brick View 6"; Text[50])
        {
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Table", "Source No. 2")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; "Source No.", Description, Quantity, "Source No. 2", "Sales Amount")
        {
        }
    }

    trigger OnInsert()
    var
        BETFNContactStatisticView: Record "BET FN Contact Statistic View";
    begin
        if "Entry No." = 0 then
            if BETFNContactStatisticView.FindLast() then
                "Entry No." := BETFNContactStatisticView."Entry No." + 1
            else
                "Entry No." := 1;
    end;
}

