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
            Description = 'FN WHS';
        }
        field(5232651; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'colore';
            Description = 'FN WHS BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232652; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'unità di misura';
            Description = 'FN WHS';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5232653; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN WHS';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5232654; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN WHS BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232655; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN WHS';
            TableRelation = "BET FN EAN";
            ValidateTableRelation = false;
        }
        field(5232659; "BET FN Process Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type';
            Description = 'FN WHS';
            OptionCaption = 'Storage,Whse. Replenishment';
            OptionMembers = Storage,"Whse. Replenishment";
        }
        field(5232660; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container No.';
            Description = 'FN WHS FL 19.02.16';
        }
        #region [pmde]
        field(5232661; "Picking Carriage No."; Code[10])
        {
            Caption = 'Picking Carriage Code';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 21.04.20 PMDE';
            TableRelation = "BET FN Picking Carriage Header"."No.";
        }
        field(5232662; "Picking Container No."; Code[10])
        {
            Caption = 'Picking Container No.';
            DataClassification = ToBeClassified;
            Description = 'beterna SFI 21.04.20 PMDE';
            TableRelation = "BET FN Picking Carriage Line"."Container No." WHERE("Document No." = FIELD("Picking Carriage No."));
        }
        #endregion [pmde]
    }
}
