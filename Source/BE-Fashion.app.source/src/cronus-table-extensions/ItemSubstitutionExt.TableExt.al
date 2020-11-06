/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407864 "Item Substitution Ext" extends "Item Substitution"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    fields
    {
        field(5079205; "Size Run"; Code[10])
        {

            CalcFormula = Lookup ("Item Variant"."Size Run" WHERE("Item No." = FIELD("No."),
                                                                  Code = FIELD("Variant Code")));
            Caption = 'Size Run Code';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079207; Size; Code[10])
        {

            CalcFormula = Lookup ("Item Variant".Size WHERE("Item No." = FIELD("No."),
                                                            Code = FIELD("Variant Code")));
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079215; Colour; Code[35])
        {

            CalcFormula = Lookup ("Item Variant".Colour WHERE("Item No." = FIELD("No."),
                                                              Code = FIELD("Variant Code")));
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079216; "Subst. Size Run"; Code[10])
        {

            CalcFormula = Lookup ("Item Variant"."Size Run" WHERE("Item No." = FIELD("Substitute No."),
                                                                  Code = FIELD("Substitute Variant Code")));
            Caption = 'Size Run Code';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079217; "Subst. Size"; Code[10])
        {

            CalcFormula = Lookup ("Item Variant".Size WHERE("Item No." = FIELD("Substitute No."),
                                                            Code = FIELD("Substitute Variant Code")));
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079218; "Subst. Colour"; Code[35])
        {

            CalcFormula = Lookup ("Item Variant".Colour WHERE("Item No." = FIELD("Substitute No."),
                                                              Code = FIELD("Substitute Variant Code")));
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            FieldClass = FlowField;
        }
    }

}
