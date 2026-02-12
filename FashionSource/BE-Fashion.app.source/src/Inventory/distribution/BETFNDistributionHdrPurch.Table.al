/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
table 5079311 "BET FN Distribution Hdr Purch"
{
    Caption = 'Distribution Header';
    DataCaptionFields = "Allocation Type", "No.";
    DrillDownPageId = "BET FN Item Distribution List";
    LookupPageId = "BET FN Item Distribution List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Distribution Entry" = rd,
                      tabledata "BET FN Distribution Hdr Purch" = r,
                      tabledata "BET FN Distribution Line Purch" = rmd,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Item" = r,
                      tabledata "Transfer Header" = rd;

    fields
    {
        field(1; "Allocation Type"; Option)
        {
            Caption = 'Allocation Type';
            Editable = false;
            OptionCaption = 'Inventory,Purchase,Receipt';
            OptionMembers = Inventory,Purchase,Receipt;
            ToolTip = 'Specifies the Allocation Type.';
        }
        field(2; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT.Distributions);
                    "No. Series" := '';
                end;
            end;
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
                Item_LT: Record Item;
            begin
                Validate("Size Run", '');
                Validate(Colour, '');

                if ("Item No." <> '') and ("Allocation Type" = "Allocation Type"::Inventory) then begin
                    Item_LT.Get("Item No.");

                    SizeRunsAssigned_LT.Reset();
                    SizeRunsAssigned_LT.SetRange("Item No.", "Item No.");
                    if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then
                        Validate("Size Run", SizeRunsAssigned_LT."Size Run");

                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.SetRange("Item No.", "Item No.");
                    if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                        Validate(Colour, ColoursAssigned_LT."Colour Code");
                end;
            end;
        }
        field(5; "Distribute %"; Decimal)
        {
            Caption = 'Distribute %';
            InitValue = 100;
            ToolTip = 'Specifies the Distribute %.';
            trigger OnValidate()
            var
                ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
            begin
                Clear(ItemDistributionMgt_LC);

                if "Distribute %" <> xRec."Distribute %" then
                    ItemDistributionMgt_LC.CreateDistrLines(Rec);
            end;
        }
        field(6; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
            begin
                Clear(ItemDistributionMgt_LC);

                if (Rec."Size Run" <> xRec."Size Run")
                and (Rec."Item No." <> '')
                and (Rec."Size Run" <> '')
                and (Rec.Colour <> '')
                and (Rec."Distribute from Location Code" <> '')
                then
                    ItemDistributionMgt_LC.CreateDistrLines(Rec);
            end;
        }
        field(7; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
            begin
                Clear(ItemDistributionMgt_LC);

                if (Colour <> xRec.Colour)
                and (Rec."Item No." <> '')
                and (Rec."Size Run" <> '')
                and (Rec.Colour <> '')
                and (Rec."Distribute from Location Code" <> '')
                then
                    ItemDistributionMgt_LC.CreateDistrLines(Rec);
            end;
        }
        field(8; "Distribute from Location Code"; Code[10])
        {
            Caption = 'Distribute from Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the location code from which will be distributed.';
            trigger OnValidate()
            var
                ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
            begin
                Clear(ItemDistributionMgt_LC);

                if ("Distribute from Location Code" <> xRec."Distribute from Location Code")
                and (Rec."Item No." <> '')
                and (Rec."Size Run" <> '')
                and (Rec.Colour <> '')
                and (Rec."Distribute from Location Code" <> '')
                then
                    ItemDistributionMgt_LC.CreateDistrLines(Rec);
            end;
        }
        field(9; "Inventory Filter"; Text[250])
        {
            Caption = 'Inventory Filter';
        }
        field(16; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(17; Stored; Boolean)
        {
            Caption = 'Stored';
            ToolTip = 'Specifies if Stored.';
            trigger OnValidate()
            var
                DistributionLine_LT: Record "BET FN Distribution Line Purch";
                TransferHeader_LT: Record "Transfer Header";
                ConfirmManagement: Codeunit "Confirm Management";
                DoYouWantToResetQst: Label 'Do You want reset distribution header %1? ', Comment = '%1';
                UseFunctionErr: Label 'To store please use the Function.';
            begin
                if xRec.Stored and not Stored then begin
                    if not ConfirmManagement.GetResponse(StrSubstNo(DoYouWantToResetQst, "No."), false) then
                        Error('');
                    DistributionLine_LT.Reset();
                    DistributionLine_LT.SetRange("Allocation Type", "Allocation Type");
                    DistributionLine_LT.SetRange("Distribution No.", "No.");
                    DistributionLine_LT.SetRange("Transfer Order Created", true);
                    if not DistributionLine_LT.IsEmpty() then begin
                        DistributionLine_LT.FindSet(true);
                        repeat
                            if TransferHeader_LT.Get(DistributionLine_LT."Document No.") then
                                TransferHeader_LT.Delete(true);
                        until DistributionLine_LT.Next() = 0;
                    end;

                    DistributionLine_LT.Reset();
                    DistributionLine_LT.SetRange("Allocation Type", "Allocation Type");
                    DistributionLine_LT.SetRange("Distribution No.", "No.");
                    if DistributionLine_LT.FindSet() then
                        repeat
                            DistributionLine_LT.Stored := false;
                            DistributionLine_LT."Purchase Order Created" := false;
                            DistributionLine_LT."Transfer Order Created" := false;
                            DistributionLine_LT."Document No." := '';
                            DistributionLine_LT.Modify();
                        until DistributionLine_LT.Next() = 0;
                end;

                if not xRec.Stored and Stored then
                    Error(UseFunctionErr);
            end;
        }
        field(18; "Purchasers Distribution Ranki."; Boolean)
        {
            Caption = 'Purchasers Distribution Ranki.';
            ToolTip = 'Specifies the Purchasers Distribution Ranking.';
            trigger OnValidate()
            begin
                if not "Purchasers Distribution Ranki." then
                    "Distribution Key" := '';
            end;
        }
        field(19; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            TableRelation = "Salesperson/Purchaser";
            ToolTip = 'Specifies the Purchaser Code.';
        }
        field(20; "Distribution Key"; Code[10])
        {
            Caption = 'Distribution Key';
            TableRelation = if ("Purchasers Distribution Ranki." = const(true)) "BET FN Branch Ranking";
            ToolTip = 'Specifies the Distribution Key.';
        }
        field(21; "Qty. of Proposal Lines"; Integer)
        {
            Caption = 'No. Of Proposal Lines';
            InitValue = 2;
            ToolTip = 'Specifies the number of Proposal Lines.';
        }
        field(23; "Distribution Option"; Option)
        {
            Caption = 'Distribution Option';
            InitValue = Ranking;
            OptionCaption = 'Proposal,Packing Unit,Ranking,Shop Class';
            OptionMembers = Proposal,"Packing Unit",Ranking,"Shop Class";
            ToolTip = 'Specifies the Distribution Option.';
            trigger OnValidate()
            var
                ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
            begin
                case "Distribution Option" of
                    "Distribution Option"::Proposal:
                        "Qty. of Proposal Lines" := 2;
                    "Distribution Option"::"Packing Unit":
                        "Qty. of Proposal Lines" := 0;
                    "Distribution Option"::Ranking:
                        "Qty. of Proposal Lines" := 0;
                end;

                Clear(ItemDistributionMgt_LC);
                if "Distribution Option" <> xRec."Distribution Option" then
                    ItemDistributionMgt_LC.CreateDistrLines(Rec);
            end;
        }
        field(25; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(26; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(50; "Transfer Date"; Date)
        {
            Caption = 'Transfer Date';
        }
        field(52; "Transfer Posted"; Boolean)
        {
            Caption = 'Transfer Posted';
        }
        field(66; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(67; "Distribute Rests"; Boolean)
        {
            Caption = 'Distribute Rests';
            ToolTip = 'Specifies if the Distribute Rests.';
        }
        field(68; "Consider Availability"; Boolean)
        {
            Caption = 'Consider Availability';
            ToolTip = 'Consider Availability instead of Inventory for central warehouses.';

            trigger OnValidate()
            var
                ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
            begin
                if Rec."Consider Availability" then
                    Rec.TestField(Rec."Allocation Type", Rec."Allocation Type"::Inventory);

                if Rec."Consider Availability" <> xRec."Consider Availability" then
                    ItemDistributionMgt_LC.CreateDistrLines(Rec);
            end;
        }
        field(500; "Date Filter for Keep in Stock"; Date)
        {
            Caption = 'Date Filter for Keep in Stock';
        }
        field(501; "Delete ex. Keep in Stock Qty"; Boolean)
        {
            Caption = 'Delete existing Keep in Stock Qty.';
        }
    }

    keys
    {
        key(Key1; "Allocation Type", "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        DistributionEntry_LT: Record "BET FN Distribution Entry";
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
    begin
        TestField(Stored, false);

        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", "Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", "No.");
        if not DistributionLine_LT.IsEmpty() then
            DistributionLine_LT.DeleteAll(true);
        DistributionEntry_LT.Reset();
        DistributionEntry_LT.SetCurrentKey("Distribution No.");
        DistributionEntry_LT.SetRange("Distribution No.", "No.");
        DistributionEntry_LT.SetRange("Allocation Type", "Allocation Type");
        if not DistributionEntry_LT.IsEmpty() then
            DistributionEntry_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField(Distributions);
            if NoSeries.AreRelated(FashionSetup_GT.Distributions, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT.Distributions;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Distribution Option" := FashionSetup_GT."Default Distribution Option";

        if "Allocation Type" = "Allocation Type"::Inventory then
            "Distribute from Location Code" := FashionSetup_GT."Central Warehouse Retail";
    end;

    trigger OnModify()
    begin
        if CurrFieldNo <> FieldNo(Stored) then
            TestField(Stored, false);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        DistributionHeader_GT: Record "BET FN Distribution Hdr Purch";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldDistributionHeader_PT">Record "BET FN Distribution Hdr Purch".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldDistributionHeader_PT: Record "BET FN Distribution Hdr Purch"): Boolean
    begin
        DistributionHeader_GT := Rec;

        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(Distributions);
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT.Distributions, OldDistributionHeader_PT."No. Series", DistributionHeader_GT."No. Series") then begin
            Rec := DistributionHeader_GT;
            Rec."No." := NoSeries.GetNextNo(DistributionHeader_GT."No. Series");
            exit(true);
        end;

    end;
}

