/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594090 "BET FN Deficiency Header"
{
    Caption = 'Deficiency Header';
    DrillDownPageID = "BET FN Deficiency List";
    LookupPageID = "BET FN Deficiency List";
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
                    FashionSetup.Get();
                    NoSeriesMgt.TestManual(FashionSetup."Deficiency Nos.");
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
                PurchaseHeader: Record "Purchase Header";
            begin
                TestField(Status, Status::Open);
                if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, "Order No.") then
                    "Purchaser Code" := PurchaseHeader."Purchaser Code";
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
                Vendor: Record Vendor;
            begin
                TestField(Status, Status::Open);
                if Vendor.Get("Vendor No.") then
                    "Vendor Name" := Vendor.Name;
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
        field(8; "Deficiency Template No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Deficiency Template No.';
            TableRelation = "BET FN Deficiency Tmplt Header";

            trigger OnValidate()
            var
                BETFNDeficiencyTmpltHeader: Record "BET FN Deficiency Tmplt Header";
            begin
                TestField(Status, Status::Open);
                if "Deficiency Template No." <> '' then
                    DeficiencyMgt.GetTemplate("Deficiency Template No.", Rec);

                if BETFNDeficiencyTmpltHeader.Get("Deficiency Template No.") then
                    Description := BETFNDeficiencyTmpltHeader.Description;
            end;
        }
        field(9; "Credit Memo created"; Boolean)
        {

            CalcFormula = Exist("Purchase Header" WHERE("Document Type" = CONST("Credit Memo"),
                                                         "BET FN Source Type" = CONST(5594090),
                                                         "BET FN Source No" = FIELD("No.")));
            Caption = 'Credit Memo created';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Credit Memo posted"; Boolean)
        {

            CalcFormula = Exist("Purch. Cr. Memo Hdr." WHERE("BET FN Source Type" = CONST(5594090),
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

            CalcFormula = Sum("BET FN Deficiency Line"."Amount (LCY)" WHERE("Document No." = FIELD("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "No. of Faults"; Integer)
        {

            CalcFormula = Count("BET FN Deficiency Line" WHERE("Document No." = FIELD("No."),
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
        BETFNDeficiencyLine: Record "BET FN Deficiency Line";
    begin
        BETFNDeficiencyLine.Reset();
        BETFNDeficiencyLine.SetRange("Document No.", "No.");
        BETFNDeficiencyLine.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup.Get();
            FashionSetup.TestField("Deficiency Nos.");
            NoSeriesMgt.InitSeries(FashionSetup."Deficiency Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Creation Date" := WorkDate();
    end;

    var
        FashionSetup: Record "BET FN Fashion Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        DeficiencyMgt: Codeunit "BET FN Deficiency Mgt";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Deficiency Nos.");
        if NoSeriesMgt.SelectSeries(FashionSetup."Deficiency Nos.", xRec."No. Series", "No. Series") then begin
            NoSeriesMgt.SetSeries("No.");
            exit(true);
        end;
    end;
}

