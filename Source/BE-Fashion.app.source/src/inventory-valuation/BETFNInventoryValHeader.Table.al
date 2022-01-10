/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
table 5594080 "BET FN Inventory Val. Header"
{
    // version FN,LB

    Caption = 'Inventory Valuation Header';
    DrillDownPageId = "BET FN Inventory Val. List";
    LookupPageId = "BET FN Inventory Val. List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesManagement_GC.TestManual(FashionSetup_GT."Inventory Valuation Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        // field(4; Status; Option)
        field(4; Status; Enum "BET FN Inventory Val Hd Status")
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            // OptionCaption = 'Open,Released';
            // OptionMembers = Open,Released;
        }
        // field(6; "Aging Type"; Option)

        field(6; "Aging Type"; Enum "BET FN Invt Val Hd Aging Type")
        {
            Caption = 'Aging Type';
            DataClassification = CustomerContent;
            InitValue = Season;
            // OptionCaption = 'Season,Last Receipt Date,First Receipt Date';
            // OptionMembers = Season,"Last Receipt Date","First Receipt Date";

            trigger OnValidate()
            begin
                TestField("Journal Created", false);

                if "Aging Type" <> "Aging Type"::Season then
                    Validate("Reference Season", '');
            end;
        }
        field(7; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            DataClassification = CustomerContent;
            TableRelation = "Gen. Business Posting Group";
        }
        field(8; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9; "Created by"; Code[50])
        {
            Caption = 'Created by';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(10; "Reference Season"; Code[10])
        {
            Caption = 'Reference Season';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Season";

            trigger OnValidate()
            begin
                UpdateLines(FieldName("Reference Season"));
            end;
        }
        field(11; "Initial Depreciation"; Boolean)
        {
            Caption = 'Initial Depreciation';
            DataClassification = CustomerContent;
        }
        field(100; "Reference Date"; Date)
        {
            Caption = 'Reference Date';
            DataClassification = CustomerContent;
        }
        field(106; "Location Group Code"; Code[10])
        {
            Caption = 'Location Group Code';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Location Group";
        }
        field(120; "Location Filter"; Text[200])
        {
            Caption = 'Location Filter';
            DataClassification = CustomerContent;
            TableRelation = Location;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PipePosition_L: Integer;
                LocationCode_L: Code[10];
            begin
                TestField("Location Group Code", '');
                if xRec."Location Filter" = '' then begin
                    PipePosition_L := StrPos("Location Filter", '|');
                    if PipePosition_L <> 0 then
                        LocationCode_L := CopyStr("Location Filter", 1, PipePosition_L - 1)
                    else
                        LocationCode_L := "Location Filter";
                end;
            end;
        }
        field(121; "Item No. Filter"; Text[200])
        {
            Caption = 'Item No. Filter';
            DataClassification = CustomerContent;
            TableRelation = Item;
            ValidateTableRelation = false;
        }
        field(122; "Inventory Posting Group Filter"; Text[100])
        {
            Caption = 'Inventory Posting Group Filter';
            DataClassification = CustomerContent;
            TableRelation = "Inventory Posting Group";
            ValidateTableRelation = false;
        }
        field(200; "Posted by Date"; Date)
        {
            Caption = 'Posted by Date';
            DataClassification = CustomerContent;
        }
        field(201; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            DataClassification = CustomerContent;
            TableRelation = "Item Journal Template";
        }
        field(202; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            DataClassification = CustomerContent;
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Journal Template Name"));
        }
        field(204; "Posting Date Revaluation"; Date)
        {
            Caption = 'Posting Date Revaluation';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                TestField("Journal Created", false);
            end;
        }
        field(205; "Journal Created"; Boolean)
        {
            Caption = 'Journal Created';
            DataClassification = CustomerContent;
        }
        field(207; "Revaluation Posted"; Boolean)
        {
            Caption = 'Revaluation Posted';
            DataClassification = CustomerContent;
        }
        field(1000; Inventory; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Inventory Val. Line".Inventory where("Document No." = field("No.")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(1001; "Cost Amount Tot. (Act)"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."Cost Amount Tot. (Act)" where("Document No." = field("No.")));
            Caption = 'Cost Amount tot. Actual';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1002; "Cost Amount Tot. (Exp)"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."Cost Amount Tot. (Exp)" where("Document No." = field("No.")));
            Caption = 'Cost Amount Tot. Expected';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1005; "Total Depr. Amount (Exp.)"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."Depreciation Amount" where("Document No." = field("No.")));
            Caption = 'Total Reduction Amount (Exp.)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1006; "Inventory Value (Calculated)"; Decimal)
        {
            CalcFormula = sum("Item Journal Line"."Inventory Value (Calculated)" where("Journal Template Name" = field("Journal Template Name"),
                                                                                        "Journal Batch Name" = field("Journal Batch Name")));
            Caption = 'Inventory Value (Calculated)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1007; "Inventory Value (Revalued)"; Decimal)
        {
            CalcFormula = sum("Item Journal Line"."Inventory Value (Revalued)" where("Journal Template Name" = field("Journal Template Name"),
                                                                                      "Journal Batch Name" = field("Journal Batch Name")));
            Caption = 'Inventory Value (Revalued)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1010; "Total New Cost Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."New Total Cost Amount" where("Document No." = field("No.")));
            Caption = 'Total New Cost Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1011; "Total Revaluation Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."Revaluation Amount" where("Document No." = field("No.")));
            Caption = 'Total Revaluation Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1012; "Total Revaluation Quantity"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."Revaluation Quantity" where("Document No." = field("No.")));
            Caption = 'Total Revaluation Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        InventoryValLine_LT: Record "BET FN Inventory Val. Line";
    begin
        TestField("Journal Created", false);

        InventoryValLine_LT.Reset();
        InventoryValLine_LT.SetRange("Document No.", "No.");
        InventoryValLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Revaluation Journal Template");
        FashionSetup_GT.TestField("Gen. Bus. Posting Group Reval.");

        if "No." = '' then begin
            FashionSetup_GT.TestField("Inventory Valuation Nos.");
            NoSeriesManagement_GC.InitSeries(FashionSetup_GT."Inventory Valuation Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Creation Date" := WorkDate();
        "Created by" := UserId;

        "Journal Template Name" := FashionSetup_GT."Revaluation Journal Template";
        "Gen. Bus. Posting Group" := FashionSetup_GT."Gen. Bus. Posting Group Reval.";
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesManagement_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Inventory Valuation Nos.");
        if NoSeriesManagement_GC.SelectSeries(FashionSetup_GT."Inventory Valuation Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesManagement_GC.SetSeries("No.");
            exit(true);
        end;
    end;

    local procedure UpdateLines(CalledByFieldName_P: Text)
    var
        InventoryValLine_LT: Record "BET FN Inventory Val. Line";
    begin
        InventoryValLine_LT.Reset();
        InventoryValLine_LT.SetRange("Document No.", "No.");
        if InventoryValLine_LT.FindSet(true, false) then
            repeat
                case CalledByFieldName_P of
                    FieldName("Reference Season"):
                        begin
                            InventoryValLine_LT."Reference Season" := "Reference Season";
                            InventoryValLine_LT.Validate("Depreciation Pctg", 0);
                        end;
                end;

                InventoryValLine_LT.Modify();
            until InventoryValLine_LT.Next() = 0;
    end;
}

