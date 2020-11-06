/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407874 "Posted Assembly Line Ext" extends "Posted Assembly Line"
{
    // BEDAV SF 20.03.15 new fields 5079200..5079205
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    fields
    {
        field(5079200; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));
        }
        field(5079201; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079202; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));
        }
        field(5079203; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079204; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("No."),
                                            "Colour Code" = FIELD(Colour),
                                            "Size Run" = FIELD("Size Run"),
                                            Size = FIELD(Size));
            ValidateTableRelation = false;
        }
        field(5079205; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN5';
        }
    }

}
