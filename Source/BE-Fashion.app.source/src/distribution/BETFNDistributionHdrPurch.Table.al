/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
table 5079311 "BET FN Distribution Hdr Purch"
{
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV MTH 01.07.15 - Filialklassen
    //                    - div. Optimierungen
    // BEDAV USC 22.07.15 Item Description: Text30 => Text50
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV YB 29.11.16 Neue Felder für FilterPage angelegt (Ticket 750)
    // BEDAV DAN 14.12.16 Verteilerposten löschen (#786)
    // beterna USC 10.04.17 Caption von Feld 501 korrigiert (#939)
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Distribution Header';
    DataCaptionFields = "Allocation Type", "No.";
    DrillDownPageID = "BET FN Item Distribution List";
    LookupPageID = "BET FN Item Distribution List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Allocation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Type';
            Editable = false;
            OptionCaption = 'Inventory,Purchase,Receipt';
            OptionMembers = Inventory,Purchase,Receipt;
        }
        field(2; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgmt_GC.TestManual(FashionSetup_GT.Distributions);
                    "No. Series" := '';
                end;
            end;
        }
        field(3; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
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
            DataClassification = CustomerContent;
            Caption = 'Distribute %';
            InitValue = 100;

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
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned" where("Item No." = field("Item No."));

            trigger OnValidate()
            var
                ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
            begin
                Clear(ItemDistributionMgt_LC);

                if (Rec."size run" <> xRec."Size Run")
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
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));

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
            DataClassification = CustomerContent;
            Caption = 'Distribute from Location Code';
            TableRelation = Location;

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
            DataClassification = CustomerContent;
            Caption = 'Inventory Filter';
        }
        field(16; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(17; Stored; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Stored';

            trigger OnValidate()
            var
                DistributionLine_LT: Record "BET FN Distribution Line Purch";
                TransferHeader_LT: Record "Transfer Header";
                UseFunctionErr: Label 'To store please use the Function.';
                DoYouWantToResetQst: Label 'Do You want reset distribution header %1? ', Comment = '%1';
            begin
                if xRec.Stored and not Stored then begin
                    if not Confirm(DoYouWantToResetQst, false, "No.") then
                        Error('');

                    // BEDAV MTH 01.07.15 ...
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
                    // ... BEDAV MTH 01.07.15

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
            DataClassification = CustomerContent;
            Caption = 'Purchasers Distribution Ranki.';

            trigger OnValidate()
            begin
                if not "Purchasers Distribution Ranki." then
                    "Distribution Key" := '';
            end;
        }
        field(19; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(20; "Distribution Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Distribution Key';
            TableRelation = if ("Purchasers Distribution Ranki." = const(true)) "BET FN Branch Ranking";
        }
        field(21; "Qty. of Proposal Lines"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Of Proposal Lines';
            InitValue = 2;
        }
        field(23; "Distribution Option"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Distribution Option';
            InitValue = Ranking;
            OptionCaption = 'Proposal,Packing Unit,Ranking,Shop Class';
            OptionMembers = Proposal,"Packing Unit",Ranking,"Shop Class";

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
        }
        field(26; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50; "Transfer Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Date';
        }
        field(52; "Transfer Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Posted';
        }
        field(66; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(67; "Distribute Rests"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Distribute Rests';
        }
        field(500; "Date Filter for Keep in Stock"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Filter for Keep in Stock';
            Description = 'BEDAV YB 29.11.16 NUR FÜR FILTERPAGE VERWENDEN!!.';
        }
        field(501; "Delete ex. Keep in Stock Qty"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Delete existing Keep in Stock Qty.';
            Description = 'BEDAV YB 29.11.16 NUR FÜR FILTERPAGE VERWENDEN!!.';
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
        DistributionLine_LT: Record "BET FN Distribution Line Purch";
        DistributionEntry_LT: Record "BET FN Distribution Entry";
    begin
        TestField(Stored, false);    // BEDAV MTH 01.07.15

        DistributionLine_LT.Reset();
        DistributionLine_LT.SetRange("Allocation Type", "Allocation Type");
        DistributionLine_LT.SetRange("Distribution No.", "No.");
        if not DistributionLine_LT.IsEmpty() then
            DistributionLine_LT.DeleteAll(true);

        // BEDAV DAN #786 14.12.16..
        DistributionEntry_LT.Reset();
        DistributionEntry_LT.SetCurrentKey("Distribution No.");
        DistributionEntry_LT.SetRange("Distribution No.", "No.");
        DistributionEntry_LT.SetRange("Allocation Type", "Allocation Type");
        if not DistributionEntry_LT.IsEmpty() then
            DistributionEntry_LT.DeleteAll(true);
        // ..BEDAV DAN #786 14.12.16
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField(Distributions);
            NoSeriesMgmt_GC.InitSeries(FashionSetup_GT.Distributions, xRec."No. Series", 0D, "No.", "No. Series");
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
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(OldDistributionHeader_PT: Record "BET FN Distribution Hdr Purch"): Boolean
    begin
        DistributionHeader_GT := Rec;

        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(Distributions);
        if NoSeriesMgmt_GC.SelectSeries(FashionSetup_GT.Distributions, OldDistributionHeader_PT."No. Series", DistributionHeader_GT."No. Series") then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Distributions);
            NoSeriesMgmt_GC.SetSeries(DistributionHeader_GT."No.");
            Rec := DistributionHeader_GT;
            exit(true);
        end;

    end;
}

