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

            CalcFormula = lookup("Item Variant"."BET FN Colour" where("Item No." = field("Asset No."),
                                                              Code = field("Variant Code")));
            Caption = 'Colour Code';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Code.';
        }
        field(5079356; "BET FN Colour Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Asset No."),
                                                                                "Colour Code" = field("BET FN Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079357; "BET FN Size Run"; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("Asset No."),
                                                                  Code = field("Variant Code")));
            Caption = 'Size Run Code';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Size Run.';
        }
        field(5079358; "BET FN Size"; Code[10])
        {
            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("Asset No."),
                                                            Code = field("Variant Code")));
            Caption = 'Size Code';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Size.';
        }
        field(5079364; "BET FN Item No. 2"; Code[20])
        {
            CalcFormula = lookup(Item."No. 2" where("No." = field("Asset No.")));
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the No. 2 field of assigned items.';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion shared
        #region sales
        // field(5079351; "BET FN Price List Code"; Code[10])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Price List Code';
        //     Description = 'FN Whole Sale Price List Code';
        //     TableRelation = "BET FN Price List Whole Sale";
        // }
        field(5079352; "BET FN Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        #endregion
        #region sourcefields
        field(5079359; "BET FN Source Type"; Enum "BET FN Price List Source Type")
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the source of this price line.';
        }
        field(5079360; "BET FN Source No"; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the source no. of this price line.';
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
    keys
    {
        key("BET FN Key1"; "Asset No.", "Source No.", "Asset Type", "Source Type", "Variant Code", Status, "Price Type", "Amount Type", "Source Group", "Currency Code", "Starting Date", "Ending Date", "Unit of Measure Code")
        {
            IncludedFields = "Parent Source No.", "Product No.", "Unit Price";
        }
        key(BETFNKey5079200; "BET FN Source Type", "BET FN Source No", "BET FN Source Line No")
        {

        }
    }
}
