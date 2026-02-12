/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
table 5594080 "BET FN Inventory Val. Header"
{
    Caption = 'Inventory Valuation Header';
    DrillDownPageId = "BET FN Inventory Val. List";
    LookupPageId = "BET FN Inventory Val. List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Inventory Val. Line" = rmd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT."Inventory Valuation Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(3; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; Status; Enum "BET FN Inventory Val Hd Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the Status.';
        }
        field(6; "Aging Type"; Enum "BET FN Invt Val Hd Aging Type")
        {
            Caption = 'Aging Type';
            InitValue = Season;
            ToolTip = 'Specifies the Aging Type.';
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
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the Gen. Bus. Posting Group.';
        }
        field(8; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            Editable = false;
            ToolTip = 'Specifies the Creation Date.';
        }
        field(9; "Created by"; Code[50])
        {
            Caption = 'Created by';
            Editable = false;
            ToolTip = 'Specifies the Created by.';
        }
        field(10; "Reference Season"; Code[10])
        {
            Caption = 'Reference Season';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Reference Season.';
            trigger OnValidate()
            begin
                UpdateLines(FieldName("Reference Season"));
            end;
        }
        field(11; "Initial Depreciation"; Boolean)
        {
            Caption = 'Initial Depreciation';
            ToolTip = 'Initializing the inventory valuation for old items, outside of the inventory valuation levels.';
        }
        field(100; "Reference Date"; Date)
        {
            Caption = 'Reference Date';
            ToolTip = 'Specifies the Reference Date.';
        }
        field(106; "Location Group Code"; Code[10])
        {
            Caption = 'Location Group Code';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the Location Group Code.';
        }
        field(120; "Location Filter"; Text[200])
        {
            Caption = 'Location Filter';
            TableRelation = Location;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Location Filter.';
            trigger OnValidate()
            var
            begin
                TestField("Location Group Code", '');
            end;
        }
        field(121; "Item No. Filter"; Text[200])
        {
            Caption = 'Item No. Filter';
            TableRelation = Item;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Item No. Filter.';
        }
        field(122; "Inventory Posting Group Filter"; Text[100])
        {
            Caption = 'Inventory Posting Group Filter';
            TableRelation = "Inventory Posting Group";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Inventory Posting Group Filter.';
        }
        field(200; "Posted by Date"; Date)
        {
            Caption = 'Posted by Date';
            ToolTip = 'Specifies the Posted by Date.';
        }
        field(201; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the Journal Template Name.';
        }
        field(202; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Journal Template Name"));
            ToolTip = 'Specifies the Journal Batch Name.';
        }
        field(204; "Posting Date Revaluation"; Date)
        {
            Caption = 'Posting Date Revaluation';
            ToolTip = 'Specifies the Posting Date Revaluation.';
            trigger OnValidate()
            begin
                TestField("Journal Created", false);
            end;
        }
        field(205; "Journal Created"; Boolean)
        {
            Caption = 'Journal Created';
            ToolTip = 'Specifies the Journal Created.';
        }
        field(207; "Revaluation Posted"; Boolean)
        {
            Caption = 'Revaluation Posted';
            ToolTip = 'Specifies the Revaluation Posted.';
        }
        field(1000; Inventory; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Inventory Val. Line".Inventory where("Document No." = field("No.")));
            Caption = 'Inventory';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inventory.';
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
            ToolTip = 'Specifies the Total Reduction Amount (Exp.).';
        }
        field(1006; "Inventory Value (Calculated)"; Decimal)
        {
            CalcFormula = sum("Item Journal Line"."Inventory Value (Calculated)" where("Journal Template Name" = field("Journal Template Name"),
                                                                                        "Journal Batch Name" = field("Journal Batch Name")));
            Caption = 'Inventory Value (Calculated)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inventory Value (Calculated).';
        }
        field(1007; "Inventory Value (Revalued)"; Decimal)
        {
            CalcFormula = sum("Item Journal Line"."Inventory Value (Revalued)" where("Journal Template Name" = field("Journal Template Name"),
                                                                                      "Journal Batch Name" = field("Journal Batch Name")));
            Caption = 'Inventory Value (Revalued)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inventory Value (Revalued).';
        }
        field(1010; "Total New Cost Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."New Total Cost Amount" where("Document No." = field("No.")));
            Caption = 'Total New Cost Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total New Cost Amount.';
        }
        field(1011; "Total Revaluation Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."Revaluation Amount" where("Document No." = field("No.")));
            Caption = 'Total Revaluation Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Revaluation Amount.';
        }
        field(1012; "Total Revaluation Quantity"; Decimal)
        {
            CalcFormula = sum("BET FN Inventory Val. Line"."Revaluation Quantity" where("Document No." = field("No.")));
            Caption = 'Total Revaluation Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Revaluation Quantity.';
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
            if NoSeries.AreRelated(FashionSetup_GT."Inventory Valuation Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Inventory Valuation Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Creation Date" := WorkDate();
        "Created by" := CopyStr(UserId(), 1, 50);

        "Journal Template Name" := FashionSetup_GT."Revaluation Journal Template";
        "Gen. Bus. Posting Group" := FashionSetup_GT."Gen. Bus. Posting Group Reval.";
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Inventory Valuation Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Inventory Valuation Nos.", xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

    local procedure UpdateLines(CalledByFieldName_P: Text)
    var
        InventoryValLine_LT: Record "BET FN Inventory Val. Line";
    begin
        InventoryValLine_LT.Reset();
        InventoryValLine_LT.SetRange("Document No.", "No.");
        if InventoryValLine_LT.FindSet(true) then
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

