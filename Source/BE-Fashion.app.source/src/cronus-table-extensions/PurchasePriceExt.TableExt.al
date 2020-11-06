/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232688 "Purchase Price Ext" extends "Purchase Price"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV USC 01.06.16 Feld "Colour Description" CalcFormula korrigiert

    fields
    {
        field(5079355; "Colour Code"; Code[35])
        {

            CalcFormula = Lookup ("Item Variant".Colour WHERE("Item No." = FIELD("Item No."),
                                                              Code = FIELD("Variant Code")));
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079356; "Colour Desription"; Text[50])
        {

            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("Colour Code")));
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50, BEDAV USC 01.06.16 CalcFormula korrigiert';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079357; "Size Run"; Code[10])
        {

            CalcFormula = Lookup ("Item Variant"."Size Run" WHERE("Item No." = FIELD("Item No."),
                                                                  Code = FIELD("Variant Code")));
            Caption = 'Size Run';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079358; Size; Code[10])
        {

            CalcFormula = Lookup ("Item Variant".Size WHERE("Item No." = FIELD("Item No."),
                                                            Code = FIELD("Variant Code")));
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
