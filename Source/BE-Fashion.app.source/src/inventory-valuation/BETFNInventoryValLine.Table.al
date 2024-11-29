/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
table 5594081 "BET FN Inventory Val. Line"
{
    // version FN,LB

    Caption = 'Inventory Valuation Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                GetHeader();
                if Item_LT.Get("Item No.") then begin
                    "Item No. 2" := Item_LT."No. 2";
                    Description := Item_LT.Description;
                    "Gen. Prod. Posting Group" := Item_LT."Gen. Prod. Posting Group";
                    "Inventory Posting Group" := Item_LT."Inventory Posting Group";
                    "Item Category Code" := Item_LT."Item Category Code";
                    "Main Waregroup" := Item_LT."BET FN Main Waregroup";
                    Division := Item_LT."BET FN Division";
                    "Source Season" := Item_LT."BET FN Season";
                    "Reference Season" := InventoryValHeader_GT."Reference Season";
                    Brand := Item_LT."BET FN Brand";
                end;
            end;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
            begin
                if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                    Colour := ItemVariant_LT."BET FN Colour";
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Size := ItemVariant_LT."BET FN Size";
                end;
            end;
        }
        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(7; Size; Code[10])
        {
            Caption = 'Size';
            TableRelation = if ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            if ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
            ToolTip = 'Specifies the Size.';
        }
        field(8; Colour; Code[35])
        {
            Caption = 'Colour';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter(= '')) "BET FN Colour";
            ToolTip = 'Specifies the Colour.';
        }
        field(9; Brand; Code[10])
        {
            Caption = 'Brand';
            TableRelation = "BET FN Brand";
        }
        field(10; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(11; Division; Code[10])
        {
            Caption = 'Division';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(12; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(13; "Reference Season"; Code[10])
        {
            Caption = 'Reference Season';
            TableRelation = "BET FN Season";
        }
        field(15; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
            ToolTip = 'Specifies the Last Receipt Date.';
        }
        field(16; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(17; "Suggested Retail Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Suggested Retail Price';
            DecimalPlaces = 2 : 2;
        }
        field(18; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(19; "Sequence Size"; Integer)
        {
            Caption = 'Sequence Size';
        }
        field(20; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            ToolTip = 'Specifies the First Receipt Date.';
        }
        field(40; Inventory; Decimal)
        {
            Caption = 'Inventory';
            DecimalPlaces = 0 : 1;
            Editable = false;
            ToolTip = 'Specifies the Inventory.';
        }
        field(41; "Inventory Value per Unit"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Value per Unit';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Inventory Value per Unit.';
        }
        field(42; "Cost Amount Tot. (Act)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Cost Amount tot. Actual';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Cost Amount tot. Actual.';
        }
        field(43; "Cost Amount Tot. (Exp)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Cost Amount Tot. Expected';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Cost Amount Tot. Expected.';
        }
        field(46; Location; Code[10])
        {
            Caption = 'Location';
            TableRelation = Location;
            ToolTip = 'Specifies the Location.';
        }
        field(47; "Inventory Posting Group"; Code[20])
        {
            Caption = 'Inventory Posting Group';
            TableRelation = "Inventory Posting Group";
        }
        field(48; "Source Season"; Code[10])
        {
            Caption = 'Source Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Source Season.';
        }
        field(49; "Inventory Posting Gr. Descr."; Text[100])
        {
            CalcFormula = lookup("Inventory Posting Group".Description where(Code = field("Inventory Posting Group")));
            Caption = 'Inventory Posting Gr. Descr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";
        }
        field(60; "Calculated Age"; Integer)
        {
            Caption = 'Calculated Age';
            Editable = false;
            ToolTip = 'Specifies the Calculated Age.';
        }
        field(61; "To Reduce"; Boolean)
        {
            Caption = 'To Reduce';
        }
        field(70; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            Editable = false;
            ToolTip = 'Specifies the Has Error.';
        }
        field(71; "Open Negative Entries"; Boolean)
        {
            Caption = 'Open Negative Entries';
            Editable = false;
            ToolTip = 'Specifies the Open Negative Entries.';
        }
        field(72; "No or negative Inventory"; Boolean)
        {
            Caption = 'No or negative Inventory';
            Editable = false;
            ToolTip = 'Specifies the No or negative Inventory.';
        }
        field(73; "No Actual Cost Amount"; Boolean)
        {
            Caption = 'No Actual Cost Amount';
            Editable = false;
            ToolTip = 'Specifies the No Actual Cost Amount.';
        }
        field(100; "Depreciation Pctg"; Decimal)
        {
            BlankZero = true;
            Caption = 'Depreciation %';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the Depreciation %.';
            trigger OnValidate()
            var
                ReductionOnlyWithPosInvt_Err: Label 'Reduction only with positive inventory';
            begin
                if xRec."Depreciation Pctg" <> "Depreciation Pctg" then begin
                    if (Inventory < 0) and ("Depreciation Pctg" > 0) then
                        Error(ReductionOnlyWithPosInvt_Err);

                    if CurrFieldNo = FieldNo("Depreciation Pctg") then
                        "Manual Reduction" := true;
                end;

                "Depreciation Amount" := 0;
                if ("Cost Amount Tot. (Act)" + "Cost Amount Tot. (Exp)") <> 0 then begin
                    "Depreciation Amount" := Round("Depreciation Pctg" / 100 * ("Cost Amount Tot. (Act)" +
                                                                                                                                      "Cost Amount Tot. (Exp)"));
                    if "Depreciation Amount" < 0 then
                        "Depreciation Amount" := 0;
                end;

                "New Unit Cost" := "Inventory Value per Unit" * (1 - ("Depreciation Pctg" / 100)); // beterna MM FD 07.04.2022
                "To Reduce" := "Depreciation Amount" > 0;
            end;
        }
        field(101; "Revaluation Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Revaluation Amount';
            DecimalPlaces = 2 : 2;
            Description = 'berechnet durch Buchung';
            Editable = false;
            ToolTip = 'Specifies the Revaluation Amount.';
        }
        field(102; "Revaluation Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Revaluation Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'berechnet durch Buchung';
            Editable = false;
            ToolTip = 'Specifies the Revaluation Quantity.';
        }
        field(103; Company; Text[50])
        {
            Caption = 'Company';
        }
        field(104; "Depreciation Amount"; Decimal)
        {
            Caption = 'Depreciation Amount';
            Editable = false;
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(105; "New Total Cost Amount"; Decimal)
        {
            Caption = 'New Total Cost Amount';
            Editable = false;
            ToolTip = 'Specifies the New Total Cost Amount.';
        }
        field(106; "Retail Amount"; Decimal)
        {
            Caption = 'Retail Amount';
            Editable = false;
            ToolTip = 'Specifies the Retail Amount.';
        }
        field(107; "Manual Reduction"; Boolean)
        {
            Caption = 'Manual Reduction';
            Editable = false;
            ToolTip = 'Specifies the Manual Reduction.';
        }
        field(108; "New Unit Cost"; Decimal)
        {
            Caption = 'New Unit Cost';
            BlankZero = true;
            Description = 'beterna FD 07.04.2022';
            ToolTip = 'Specifies the value of the New Unit Cost field.';
        }
        field(1000; "Main Waregroup Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Main Waregroup".Description where(Code = field("Main Waregroup")));
            Caption = 'Main Waregroup Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1001; "Colour Description"; Text[100])
        {
            CalcFormula = lookup("BET FN Colour".Description where(Code = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1002; "Category Description"; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1003; "Division Description"; Text[50])
        {
            CalcFormula = lookup("BET FN Division".Description where(Code = field(Division)));
            Caption = 'Division Description';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = "Cost Amount Tot. (Act)", "Cost Amount Tot. (Exp)", Inventory, "Depreciation Amount", "Revaluation Amount", "Retail Amount";
        }
        key(Key2; "Item No.", Colour, "Sequence Size")
        {
            MaintainSiftIndex = false;
        }
        key(Key3; "To Reduce")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        GetHeader();
        "Reference Season" := InventoryValHeader_GT."Reference Season";
    end;

    var
        InventoryValHeader_GT: Record "BET FN Inventory Val. Header";

    local procedure GetHeader()
    begin
        if ("Document No." <> InventoryValHeader_GT."No.")
            and ("Document No." <> '')
        then
            InventoryValHeader_GT.Get("Document No.");
    end;
}

