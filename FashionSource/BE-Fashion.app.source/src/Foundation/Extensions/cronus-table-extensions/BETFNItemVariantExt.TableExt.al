/// <summary>
/// [cronus-table-extensions]
/// Modules: [item-desc-sync]
/// </summary>
tableextension 5407865 "BET FN Item Variant Ext" extends "Item Variant"
{
    fields
    {
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter('')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
                ChangePropertyNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if "BET FN Size Run" <> xRec."BET FN Size Run" then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(ChangePropertyNotAllowedErr);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
                PropertyChangeNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if "BET FN Size" <> xRec."BET FN Size" then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(PropertyChangeNotAllowedErr);
            end;
        }
        field(5079208; "BET FN Sequence Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence Size';
            ToolTip = 'Specifies the size sequence used to sort item variants within a size run.';
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
                ChangePropertyNotAllowedErr: Label 'Change property is not allowed, because entries exists.';
            begin
                if "BET FN Colour" <> xRec."BET FN Colour" then
                    if not ItemVariantFunctions_LC.CheckAttribChangeOK_FN(Rec) then
                        Error(ChangePropertyNotAllowedErr);
            end;
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
        field(5079220; "BET FN Blocked For Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked for Purchase';
            ToolTip = 'Specifies the Blocked for Purchase.';
            ObsoleteState = Removed;
            ObsoleteReason = '#32748 - field will be removed. Use BC standard field "Purchasing Blocked" instead. Activate in FN Feature Management.';
            ObsoleteTag = '25.3';
        }
        field(5079370; "BET FN Inventory"; Decimal)
        {

            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("Item No."),
                                                                  "Variant Code" = field(Code)));
            Caption = 'Inventory';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the current inventory quantity for this item variant.';
        }
        field(5079380; "BET FN Net Weight"; Decimal)
        {

            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Net Weight.';
            trigger OnValidate()
            begin
                if ("BET FN Gross Weight" <> 0) and ("BET FN Tara Weight" = 0) then
                    "BET FN Tara Weight" := "BET FN Gross Weight" - "BET FN Net Weight"
                else
                    "BET FN Gross Weight" := "BET FN Net Weight" + "BET FN Tara Weight";

                if "BET FN Tara Weight" < 0 then
                    "BET FN Tara Weight" := 0;

                if "BET FN Gross Weight" < 0 then
                    "BET FN Gross Weight" := 0;
            end;
        }
        field(5079381; "BET FN Tara Weight"; Decimal)
        {
            Caption = 'Tara Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Tara Weight.';
            trigger OnValidate()
            begin
                if ("BET FN Gross Weight" <> 0) and ("BET FN Net Weight" = 0) then
                    "BET FN Net Weight" := "BET FN Gross Weight" - "BET FN Tara Weight"
                else
                    "BET FN Gross Weight" := "BET FN Net Weight" + "BET FN Tara Weight";

                if "BET FN Gross Weight" < 0 then
                    "BET FN Gross Weight" := 0;

                if "BET FN Net Weight" < 0 then
                    "BET FN Net Weight" := 0;
            end;
        }
        field(5079382; "BET FN Gross Weight"; Decimal)
        {

            Caption = 'Gross Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Gross Weight.';
            trigger OnValidate()
            begin
                if ("BET FN Tara Weight" <> 0) and ("BET FN Net Weight" = 0) then
                    "BET FN Net Weight" := "BET FN Gross Weight" - "BET FN Tara Weight"
                else
                    "BET FN Tara Weight" := "BET FN Gross Weight" - "BET FN Net Weight";

                if "BET FN Tara Weight" < 0 then
                    "BET FN Tara Weight" := 0;

                if "BET FN Net Weight" < 0 then
                    "BET FN Net Weight" := 0;
            end;
        }
        field(5232650; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5232651; "BET FN Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sequence';
            ToolTip = 'Specifies the sequence used to sort item variants.';
        }
        #region [item-desc-sync]
        field(5079209; "BET FN Manual Description"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Description';
            ToolTip = 'Specifies whether the description was changed manually and was not synced from the item.';
        }
        field(5079210; "BET FN Manual Description 2"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Description 2';
            ToolTip = 'Specifies whether the description was changed manually and was not synced from the item.';
        }
        #endregion [item-desc-sync]
        field(5079200; "BET FN NOS Order Limit Qty"; Decimal)
        {
            AllowInCustomizations = AsReadWrite;
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'NOS Minimum Quantity';
            MinValue = 0;
            DecimalPlaces = 0 : 3;
            ToolTip = 'Specifies the minimum quantity that must be calculated as a replenishment quantity in order for a line to be created as a replenishment order proposal.';
        }
    }
    keys
    {

        key("BET FN Key5"; "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size")
        {
        }
        key("BET FN Key6"; "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Sequence", "BET FN Sequence Size")
        {
        }
    }
    fieldgroups
    {
        addlast(DropDown; "BET FN Colour", "BET FN Size Run", "BET FN Size")
        {
        }
    }
}
