/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232674 "Stockkeeping Unit Ext" extends "Stockkeeping Unit"
{
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 19.08.2019 - Vendor Item No. - OnValidate() in COD5232647 ausgelagert

    fields
    {
        field(5079205; "Size Run"; Code[10])
        {

            CalcFormula = Lookup ("Item Variant"."Size Run" WHERE(Code = FIELD("Variant Code"),
                                                                  "Item No." = FIELD("Item No.")));
            Caption = 'Size Run Code';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079207; Size; Code[10])
        {

            CalcFormula = Lookup ("Item Variant".Size WHERE(Code = FIELD("Variant Code"),
                                                            "Item No." = FIELD("Item No.")));
            Caption = 'Size';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079215; Colour; Code[35])
        {

            CalcFormula = Lookup ("Item Variant".Colour WHERE(Code = FIELD("Variant Code"),
                                                              "Item No." = FIELD("Item No.")));
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
