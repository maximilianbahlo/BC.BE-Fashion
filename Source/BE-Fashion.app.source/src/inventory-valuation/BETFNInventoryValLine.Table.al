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
            DataClassification = CustomerContent;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;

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
            DataClassification = CustomerContent;
        }
        field(5; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));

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
            DataClassification = CustomerContent;
            TableRelation = IF ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            IF ("Item No." = filter(= '')) "BET FN Size Runs Total";
        }
        field(7; Size; Code[10])
        {
            Caption = 'Size';
            DataClassification = CustomerContent;
            TableRelation = IF ("Size Run" = filter(<> '')) "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"))
            else
            IF ("Size Run" = filter(= '')) "BET FN Sizes Total".Code;
        }
        field(8; Colour; Code[35])
        {
            Caption = 'Colour';
            DataClassification = CustomerContent;
            TableRelation = IF ("Item No." = filter(<> '')) "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."))
            else
            IF ("Item No." = filter(= '')) "BET FN Colour";
        }
        field(9; Brand; Code[10])
        {
            Caption = 'Brand';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Brand";
        }
        field(10; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Category";
        }
        field(11; Division; Code[10])
        {
            Caption = 'Division';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(12; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(13; "Reference Season"; Code[10])
        {
            Caption = 'Reference Season';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Season";
        }
        field(15; "Last Receipt Date"; Date)
        {
            Caption = 'Last Receipt Date';
            DataClassification = CustomerContent;
        }
        field(16; "Unit Price"; Decimal)
        {
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(17; "Suggested Retail Price"; Decimal)
        {
            BlankZero = true;
            Caption = 'Suggested Retail Price';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(18; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;
        }
        field(19; "Sequence Size"; Integer)
        {
            Caption = 'Sequence Size';
            DataClassification = CustomerContent;
        }
        field(20; "First Receipt Date"; Date)
        {
            Caption = 'First Receipt Date';
            DataClassification = CustomerContent;
        }
        field(40; Inventory; Decimal)
        {
            Caption = 'Inventory';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
            Editable = false;
        }
        field(41; "Inventory Value per Unit"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Value per Unit';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(42; "Cost Amount Tot. (Act)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Cost Amount tot. Actual';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(43; "Cost Amount Tot. (Exp)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Cost Amount Tot. Expected';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(46; Location; Code[10])
        {
            Caption = 'Location';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(47; "Inventory Posting Group"; Code[20])
        {
            Caption = 'Inventory Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Inventory Posting Group";
        }
        field(48; "Source Season"; Code[10])
        {
            Caption = 'Source Season';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Season";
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
            DataClassification = CustomerContent;
            TableRelation = "Gen. Product Posting Group";
        }
        field(60; "Calculated Age"; Integer)
        {
            Caption = 'Calculated Age';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(61; "To Reduce"; Boolean)
        {
            Caption = 'To Reduce';
            DataClassification = CustomerContent;
        }
        field(70; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(71; "Open Negative Entries"; Boolean)
        {
            Caption = 'Open Negative Entries';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(72; "No or negative Inventory"; Boolean)
        {
            Caption = 'No or negative Inventory';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(73; "No Actual Cost Amount"; Boolean)
        {
            Caption = 'No Actual Cost Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(100; "Depreciation Pctg"; Decimal)
        {
            BlankZero = true;
            Caption = 'Depreciation %';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;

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
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Description = 'berechnet durch Buchung';
            Editable = false;
        }
        field(102; "Revaluation Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Revaluation Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'berechnet durch Buchung';
            Editable = false;
        }
        field(103; Company; Text[50])
        {
            Caption = 'Company';
            DataClassification = CustomerContent;
        }
        field(104; "Depreciation Amount"; Decimal)
        {
            Caption = 'Depreciation Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(105; "New Total Cost Amount"; Decimal)
        {
            Caption = 'New Total Cost Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(106; "Retail Amount"; Decimal)
        {
            Caption = 'Retail Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(107; "Manual Reduction"; Boolean)
        {
            Caption = 'Manual Reduction';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(108; "New Unit Cost"; Decimal)
        {
            Caption = 'New Unit Cost';
            DataClassification = CustomerContent;
            BlankZero = true;
            Description = 'beterna FD 07.04.2022';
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
            MaintainSIFTIndex = false;
        }
        key(Key3; "To Reduce")
        {
            MaintainSIFTIndex = false;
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

