/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232701 "BET FN Sales Price Ext" extends "Sales Price"
{
    // Fashion Key:
    // key(Key3; "Price List Code")
    // {
    // }

    // Fashion Keys:  Price List Code
    // 
    // Fashion EKM
    // 
    // BEDAV USC 19.09.14 - Felder 5079355..5079358 FlowFields angelegt
    // BEDAV FL 26.09.14 - Währung von der Debitorpreisgruppe, wenn Debitorpreisgruppe gefüllt, dann kann die Währung nicht geändert werden
    // BEDAV SF 26.03.15 - Feld "Sales Code" --> TestTableRelation --> Default auf YES umgestellt (Von NO)
    // BEDAV LT 08.05.15 - SalesCode ValidateTableRelation auf <Yes>
    // BEDAV USC 15.10.15 - Anpassungen an neues Farbdatenmodell
    // beterna KWE 30.08.2019 - Currency Code - OnValidate(), Sales Code - OnValidate() in COD5232639 ausgelagert
    //                        - "OnValidateSalesCodeOnAfterGetCustomerPriceGroup_FN" angelegt
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen

    fields
    {
        field(5079350; "BET FN Origin Price Incl VAT"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Price incl. VAT';
            Description = 'FN';
            Editable = false;
        }
        field(5079351; "BET FN Price List Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price List Code';
            Description = 'FN Whole Sale Price List Code';
            TableRelation = "BET FN Price List Whole Sale";
        }
        field(5079352; "BET FN Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
            Description = 'FN';
        }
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
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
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
