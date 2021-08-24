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
        }
        field(5232651; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232652; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232653; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5232654; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232655; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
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
        }
        field(5232662; "BET FN Picking Container No"; Code[10])
        {
            Caption = 'Picking Container No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Picking Carriage Line"."Container No." WHERE("Document No." = FIELD("BET FN Picking Carriage No"));
        }
        #endregion [pmde]
    }
}
