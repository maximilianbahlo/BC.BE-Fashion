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

            CalcFormula = Lookup("Item Variant"."BET FN Size Run" WHERE(Code = FIELD("Variant Code"),
                                                                  "Item No." = FIELD("Item No.")));
            Caption = 'Size Run Code';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079207; "BET FN Size"; Code[10])
        {

            CalcFormula = Lookup("Item Variant"."BET FN Size" WHERE(Code = FIELD("Variant Code"),
                                                            "Item No." = FIELD("Item No.")));
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {

            CalcFormula = Lookup("Item Variant"."BET FN Colour" WHERE(Code = FIELD("Variant Code"),
                                                              "Item No." = FIELD("Item No.")));
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
