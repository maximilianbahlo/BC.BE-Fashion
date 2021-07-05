/// <summary>
/// [cronus-table-extensions]
/// Modules: [price-calculation]
/// </summary>
tableextension 5079209 "BET FN Price List Line Ext" extends "Price List Line"
{
    fields
    {
        #region shared
        field(5079355; "BET FN Colour Code"; Code[35])
        {

            CalcFormula = Lookup("Item Variant"."BET FN Colour" WHERE("Item No." = FIELD("Asset No."),
                                                              Code = FIELD("Variant Code")));
            Caption = 'Colour Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079356; "BET FN Colour Description"; Text[50])
        {
            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Asset No."),
                                                                                "Colour Code" = FIELD("BET FN Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079357; "BET FN Size Run"; Code[10])
        {
            CalcFormula = Lookup("Item Variant"."BET FN Size Run" WHERE("Item No." = FIELD("Asset No."),
                                                                  Code = FIELD("Variant Code")));
            Caption = 'Size Run';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079358; "BET FN Size"; Code[10])
        {
            CalcFormula = Lookup("Item Variant"."BET FN Size" WHERE("Item No." = FIELD("Asset No."),
                                                            Code = FIELD("Variant Code")));
            Caption = 'Size';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion shared
        #region sales
        field(5079350; "BET FN Origin Price Incl VAT"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Origin Price incl. VAT';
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
        }
        #endregion
        #region sourcefields
        field(5079359; "BET FN Source Type"; Enum "BET FN Price List Source Type")
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
        }
        field(5079360; "BET FN Source No"; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;

        }
        field(5079361; "BET FN Source Line No"; Integer)
        {
            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
        }
        field(5079363; "BET FN Source ID"; Guid)
        {
            Caption = 'Source Id';
            DataClassification = CustomerContent;
        }
        #endregion sourcefields
    }
}
