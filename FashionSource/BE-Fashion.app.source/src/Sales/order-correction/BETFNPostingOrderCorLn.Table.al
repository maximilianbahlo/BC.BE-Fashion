/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079309 "BET FN Posting Order Cor Ln"
{
    Caption = 'Post. Order Correction Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posting Order Cor Hdr";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(10; Type; Enum "BET FN Order Correction Type")
        {
            Caption = 'Type';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(12; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(13; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(14; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(15; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(16; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(20; "Substitute Item No."; Code[20])
        {
            Caption = 'Substitute Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Substitute Item No.';
        }
        field(21; "Substitute Colour"; Code[35])
        {
            Caption = 'Substitute Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Colour.';
        }
        field(22; "Substitute Size Run"; Code[10])
        {
            Caption = 'Substitute Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Size Run.';
        }
        field(23; "Substitute Size"; Code[10])
        {
            Caption = 'Substitute Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Substitute Size Run"));
            ToolTip = 'Specifies the Substitute Size.';
        }
        field(25; "Substitute Variant Code"; Code[10])
        {
            Caption = 'Substitute Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Substitute Item No."));
            ToolTip = 'Specifies the Substitute Variant Code.';
        }
        field(26; "Substitute Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Substitute Item No."),
                                                                                "Colour Code" = field("Substitute Colour")));
            Caption = 'Substitute Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Substitute Colour Description.';
        }
        field(27; "New Shipment Date"; Date)
        {
            Caption = 'New Shipment Date';
            ToolTip = 'Specifies the New Shipment Date.';
        }
        field(30; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(31; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(40; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(41; "Substitute Item No. 2"; Code[20])
        {
            Caption = 'Substitute Item No. 2';
        }
#pragma warning disable PC0020
        field(42; "Substitute Item Description"; Text[50])
        {
            Caption = 'Substitute Item Description';
            ObsoleteState = Removed;
            ObsoleteReason = 'Replaced by field "Substitute Item Descr."';
            ObsoleteTag = '26.5';
        }
#pragma warning restore PC0020
        field(43; "Substitute Item Descr."; Text[100])
        {
            Caption = 'Substitute Item Description';
        }
        field(45; "No. of Correction Entries"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Posting Order Cor Ent" where("Posted Corr. Document No." = field("Document No."),
                                                                      "Posted Corr. Document Line No." = field("Line No.")));
            Caption = 'No. of Correction Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(46; "Entries Existing"; Boolean)
        {
            Caption = 'Entries Existing';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Item No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        OrderCorrectionMgt_LC: Codeunit "BET FN Order Correction Mgt";
    begin
        OrderCorrectionMgt_LC.PstCorrLineTextDelete(Rec);
    end;
}

