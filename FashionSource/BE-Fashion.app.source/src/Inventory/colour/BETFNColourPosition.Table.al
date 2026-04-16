/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138671 "BET FN Colour Position"
{
    Caption = 'Colour Position';
    DrillDownPageId = "BET FN Colour Position";
    LookupPageId = "BET FN Colour Position";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colour Position" = rid,
                      tabledata "BET FN Colour Position Text" = rid,
                      tabledata "Item" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Colour Position"; Code[10])
        {
            Caption = 'Colour Position';
            ToolTip = 'Specifies the Colour Position.';
        }
        field(3; Description; Text[25])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; Material; Code[10])
        {

            CalcFormula = lookup("BET FN Model Property".Value where(Type = const(Material),
                                                               "Item No." = field("Item No."),
                                                               "Colour Position" = field("Colour Position")));
            Caption = 'Material';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Material.';
        }
        field(5; "No. of Textlines"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Colour Position Text" where("Item No." = field("Item No."),
                                                              "Colour Position" = field("Colour Position")));
            Caption = 'No. of Textlines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Textlines.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Position")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ColourPosText_LT: Record "BET FN Colour Position Text";
    begin
        ColourPosText_LT.Reset();
        ColourPosText_LT.SetRange("Item No.", "Item No.");
        ColourPosText_LT.SetRange("Colour Position", "Colour Position");
        ColourPosText_LT.DeleteAll();
    end;

    trigger OnRename()
    begin
        Error(YouCanOnlyDeleteErr);
    end;

    var
        YouCanOnlyDeleteErr: Label 'You only can delete record and insert a new.';
}

