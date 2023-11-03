/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232674 "BET FN Stockkeeping Unit Ext" extends "Stockkeeping Unit"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 19.08.2019 - Vendor Item No. - OnValidate() in COD5232647 ausgelagert

    fields
    {
        field(5079205; "BET FN Size Run"; Code[10])
        {

            CalcFormula = lookup("Item Variant"."BET FN Size Run" where(Code = field("Variant Code"),
                                                                  "Item No." = field("Item No.")));
            Caption = 'Size Run Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079207; "BET FN Size"; Code[10])
        {

            CalcFormula = lookup("Item Variant"."BET FN Size" where(Code = field("Variant Code"),
                                                            "Item No." = field("Item No.")));
            Caption = 'Size Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {

            CalcFormula = lookup("Item Variant"."BET FN Colour" where(Code = field("Variant Code"),
                                                              "Item No." = field("Item No.")));
            Caption = 'Colour Code';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
