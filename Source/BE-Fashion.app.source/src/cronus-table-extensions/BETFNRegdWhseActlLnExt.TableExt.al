/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232690 "BET FN Regd Whse Actl Ln Ext" extends "Registered Whse. Activity Line"
{
    // Fashion WHS
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    fields
    {
        field(5232650; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(5232651; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(5232652; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(5232653; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(5232654; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5232655; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
        }
        field(5232659; "BET FN Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            OptionCaption = 'Storage,Whse. Replenishment';
            OptionMembers = Storage,"Whse. Replenishment";
        }
        field(5232660; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
        }
        #region [pmde]
        field(5232661; "BET FN Picking Carriage No"; Code[10])
        {
            Caption = 'Picking Carriage Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Header"."No.";
            ToolTip = 'Specifies the Picking Carriage No.';
        }
        field(5232662; "BET FN Picking Container No"; Code[10])
        {
            Caption = 'Picking Container No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Line"."Container No." where("Document No." = field("BET FN Picking Carriage No"));
            ToolTip = 'Specifies the Picking Container No.';
        }
        #endregion [pmde]
    }
}
