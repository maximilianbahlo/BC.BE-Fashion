/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407873 "BET FN Posted Assembly Hdr Ext" extends "Posted Assembly Header"
{

    fields
    {
        field(5079200; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5079201; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079202; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5079203; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5079204; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079206; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"),
                                            "Item No." = field("Item No."),
                                            "BET FN Colour" = field("BET FN Colour"),
                                            "BET FN Size Run" = field("BET FN Size Run"),
                                            "BET FN Size" = field("BET FN Size"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
        }
        field(5079205; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
    }

    trigger OnBeforeDelete()
    var
        PostAssemblyDelete: Codeunit "BET FN Post Assembly Delete";
    begin
        PostAssemblyDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
