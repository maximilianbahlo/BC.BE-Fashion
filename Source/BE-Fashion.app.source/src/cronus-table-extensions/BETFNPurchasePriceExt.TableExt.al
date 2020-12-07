/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232688 "BET FN Purchase Price Ext" extends "Purchase Price"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 01.06.16 Feld "Colour Description" CalcFormula korrigiert

    fields
    {
        field(5079355; "BET FN Colour Code"; Code[35])
        {

            CalcFormula = Lookup("Item Variant"."BET FN Colour" WHERE("Item No." = FIELD("Item No."),
                                                              Code = FIELD("Variant Code")));
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079356; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour Code")));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50, BEDAV USC 01.06.16 CalcFormula korrigiert';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079357; "BET FN Size Run"; Code[10])
        {

            CalcFormula = Lookup("Item Variant"."BET FN Size Run" WHERE("Item No." = FIELD("Item No."),
                                                                  Code = FIELD("Variant Code")));
            Caption = 'Size Run';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079358; "BET FN Size"; Code[10])
        {

            CalcFormula = Lookup("Item Variant"."BET FN Size" WHERE("Item No." = FIELD("Item No."),
                                                            Code = FIELD("Variant Code")));
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
