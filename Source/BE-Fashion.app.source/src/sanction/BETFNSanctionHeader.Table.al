/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
table 5407665 "BET FN Sanction Header"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Sanction Header';
    // DrillDownPageID = "BET FN Sanction List";
    // LookupPageID = "BET FN Sanction List";
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT."Sanction Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));

            trigger OnValidate()
            var
                PurchHeader_LT: Record "Purchase Header";
            begin
                TestField(Status, Status::Open);
                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, "Order No.") then
                    "Purchaser Code" := PurchHeader_LT."Purchaser Code";
            end;
        }
        field(3; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            Editable = false;
            TableRelation = Vendor;

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
            begin
                TestField(Status, Status::Open);
                if Vendor_LT.Get("Vendor No.") then
                    "Vendor Name" := Vendor_LT.Name;
            end;
        }
        field(4; "Creation Date"; Date)
        {
            Caption = 'Created at';
            Editable = false;
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(6; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            Editable = false;
        }
        field(7; Description; Text[50])
        {
            Caption = 'Description';

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }
#pragma warning disable LC0044
        field(8; "Sanction Template No."; Code[20])
        {
            Caption = 'Sanct. Template No.';
            Description = 'beterna USC 06.04.18 Code10 => Code20';
            TableRelation = "BET FN Sanction Template Hdr";

            // trigger OnValidate()
            // var
            //     SanctTemplHeader_LT: Record "BET FN Sanction Template Hdr";
            // begin
            //     TestField(Status, Status::Open);
            //     if "Sanction Template No." <> '' then
            //         SanctionMgt_GC.GetTemplate("Sanction Template No.", Rec);

            //     if SanctTemplHeader_LT.Get("Sanction Template No.") then
            //         Description := SanctTemplHeader_LT.Description;
            // end;
        }
#pragma warning restore LC0044
        field(9; "Credit Memo created"; Boolean)
        {

            CalcFormula = exist("Purchase Header" where("Document Type" = const("Credit Memo"),
                                                         "BET FN Source Type" = const(5407665),
                                                         "BET FN Source No" = field("No.")));
            Caption = 'Credit Memo created';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Credit Memo posted"; Boolean)
        {

            CalcFormula = exist("Purch. Cr. Memo Hdr." where("BET FN Source Type" = const(5407665),
                                                              "BET FN Source No" = field("No.")));
            Caption = 'Credit Memo posted';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(12; Comment; Text[80])
        {
            Caption = 'Comment';
        }
        field(13; "Total Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Sanction Line"."Amount (LCY)" where("Document No." = field("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "No. of Faults"; Integer)
        {

            CalcFormula = count("BET FN Sanction Line" where("Document No." = field("No."),
                                                       Fault = const(true)));
            Caption = 'No. of Faults';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(16; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(17; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser" where("BET FN Purchaser Yes No" = const(true));
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Order No.")
        {
        }
        key(Key3; "Source No.", "Source Type")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        SanctionLine_LT: Record "BET FN Sanction Line";
    begin
        SanctionLine_LT.Reset();
        SanctionLine_LT.SetRange("Document No.", "No.");
        SanctionLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Sanction Nos.");
            if NoSeries.AreRelated(FashionSetup_GT."Sanction Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Sanction Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Creation Date" := WorkDate();
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
    // SanctionMgt_GC: Codeunit "BET FN Sanction Mgt";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Sanction Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Sanction Nos.", xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;
}

