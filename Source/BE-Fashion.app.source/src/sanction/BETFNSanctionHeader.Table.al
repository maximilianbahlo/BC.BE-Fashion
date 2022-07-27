/// <summary>
/// [sanction]
/// Modules: 
/// </summary>
table 5407665 "BET FN Sanction Header"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Sanction Header';
    DrillDownPageID = "BET FN Sanction List";
    LookupPageID = "BET FN Sanction List";
    ObsoleteState = Pending;
    ObsoleteReason = '#18560 Pending removal - table will be replaced by new table BET FN Deficiency Header';
    ObsoleteTag = '20.2';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(FashionSetup_GT."Sanction Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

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
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
            Caption = 'Created at';
            Editable = false;
        }
        field(5; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(6; "Vendor Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Name';
            Editable = false;
        }
        field(7; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }
        field(8; "Sanction Template No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sanct. Template No.';
            Description = 'beterna USC 06.04.18 Code10 => Code20';
            TableRelation = "BET FN Sanction Template Hdr";

            trigger OnValidate()
            var
                SanctTemplHeader_LT: Record "BET FN Sanction Template Hdr";
            begin
                TestField(Status, Status::Open);
                if "Sanction Template No." <> '' then
                    SanctionMgt_GC.GetTemplate("Sanction Template No.", Rec);

                if SanctTemplHeader_LT.Get("Sanction Template No.") then
                    Description := SanctTemplHeader_LT.Description;
            end;
        }
        field(9; "Credit Memo created"; Boolean)
        {

            CalcFormula = Exist("Purchase Header" WHERE("Document Type" = CONST("Credit Memo"),
                                                         "BET FN Source Type" = CONST(5407665),
                                                         "BET FN Source No" = FIELD("No.")));
            Caption = 'Credit Memo created';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Credit Memo posted"; Boolean)
        {

            CalcFormula = Exist("Purch. Cr. Memo Hdr." WHERE("BET FN Source Type" = CONST(5407665),
                                                              "BET FN Source No" = FIELD("No.")));
            Caption = 'Credit Memo posted';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(12; Comment; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
        field(13; "Total Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Sanction Line"."Amount (LCY)" WHERE("Document No." = FIELD("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "No. of Faults"; Integer)
        {

            CalcFormula = Count("BET FN Sanction Line" WHERE("Document No." = FIELD("No."),
                                                       Fault = CONST(true)));
            Caption = 'No. of Faults';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(16; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(17; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser" WHERE("BET FN Purchaser Yes No" = CONST(true));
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
            MaintainSIFTIndex = false;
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
            NoSeriesMgt_GC.InitSeries(FashionSetup_GT."Sanction Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Creation Date" := WorkDate();
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;
        SanctionMgt_GC: Codeunit "BET FN Sanction Mgt";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Sanction Nos.");
        if NoSeriesMgt_GC.SelectSeries(FashionSetup_GT."Sanction Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt_GC.SetSeries("No.");
            exit(true);
        end;
    end;
}

