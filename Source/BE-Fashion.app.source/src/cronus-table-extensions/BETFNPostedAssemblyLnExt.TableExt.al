/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407874 "BET FN Posted Assembly Ln Ext" extends "Posted Assembly Line"
{
    // BEDAV SF 20.03.15 new fields 5079200..5079205
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    fields
    {
        field(5079200; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."));
        }
        field(5079201; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."));
        }
        field(5079203; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079204; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
            ValidateTableRelation = false;
        }
        field(5079205; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
        }
    }

}
