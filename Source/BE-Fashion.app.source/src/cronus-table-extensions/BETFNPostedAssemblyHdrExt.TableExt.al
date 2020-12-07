/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407873 "BET FN Posted Assembly Hdr Ext" extends "Posted Assembly Header"
{
    // BEDAV SF 20.03.15 new fields 5079200..5079205
    // BEDAV LT 27.05.15 ColourDescription CalcFormular
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 09.12.2019 - OnDelete um IsDocumentDeletionAllowed erweitert

    fields
    {
        field(5079200; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079201; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079203; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079204; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = "BET FN EAN".Code WHERE("Item No." = FIELD("Item No."),
                                            "Colour Code" = FIELD("BET FN Colour"),
                                            "Size Run" = FIELD("BET FN Size Run"),
                                            Size = FIELD("BET FN Size"));
            ValidateTableRelation = false;
        }
        field(5079205; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN';
        }
    }

    trigger OnBeforeDelete()
    var
        PostAssemblyDelete: Codeunit "BET FN Post Assembly Delete";
    begin
        PostAssemblyDelete.IsDocumentDeletionAllowed("Posting Date");
    end;
}
