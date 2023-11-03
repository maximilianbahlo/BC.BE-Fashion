/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407864 "BET FN Item Substitution Ext" extends "Item Substitution"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell

    fields
    {
        field(5079205; "BET FN Size Run"; Code[10])
        {

            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("No."),
                                                                  Code = field("Variant Code")));
            Caption = 'Size Run Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079207; "BET FN Size"; Code[10])
        {

            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("No."),
                                                            Code = field("Variant Code")));
            Caption = 'Size Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {

            CalcFormula = lookup("Item Variant"."BET FN Colour" where("Item No." = field("No."),
                                                              Code = field("Variant Code")));
            Caption = 'Colour Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079216; "BET FN Substitute Size Run"; Code[10])
        {

            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("Substitute No."),
                                                                  Code = field("Substitute Variant Code")));
            Caption = 'Size Run Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079217; "BET FN Substitute Size"; Code[10])
        {

            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("Substitute No."),
                                                            Code = field("Substitute Variant Code")));
            Caption = 'Size Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079218; "BET FN Substitute Colour"; Code[35])
        {

            CalcFormula = lookup("Item Variant"."BET FN Colour" where("Item No." = field("Substitute No."),
                                                              Code = field("Substitute Variant Code")));
            Caption = 'Colour Code';
            Editable = false;
            FieldClass = FlowField;
        }
    }

}
