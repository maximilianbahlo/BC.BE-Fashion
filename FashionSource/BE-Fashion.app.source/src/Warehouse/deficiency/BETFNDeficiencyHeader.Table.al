/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
table 5594090 "BET FN Deficiency Header"
{
    Caption = 'Deficiency Header';
    DrillDownPageId = "BET FN Deficiency List";
    LookupPageId = "BET FN Deficiency List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Deficiency Line" = rd,
                      tabledata "BET FN Deficiency Tmplt Header" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup.Get();
                    NoSeries.TestManual(FashionSetup."Deficiency Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Purchase Order No.';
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
            Caption = 'Vendor No.';
            Editable = false;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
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
            Caption = 'Created at';
            Editable = false;
            ToolTip = 'Specifies the Creation Date.';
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
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(7; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }
        field(8; "Deficiency Template No."; Code[20])
        {
            Caption = 'Deficiency Template No.';
            TableRelation = "BET FN Deficiency Tmplt Header";
            ToolTip = 'Specifies the Deficiency Template No.';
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

            CalcFormula = exist("Purchase Header" where("Document Type" = const("Credit Memo"),
                                                         "BET FN Source Type" = const(5594090),
                                                         "BET FN Source No" = field("No.")));
            Caption = 'Credit Memo created';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if a Purchase Credit Memo was created.';
        }
        field(10; "Credit Memo posted"; Boolean)
        {

            CalcFormula = exist("Purch. Cr. Memo Hdr." where("BET FN Source Type" = const(5594090),
                                                              "BET FN Source No" = field("No.")));
            Caption = 'Credit Memo posted';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if a Purchase Credit Memo was posted.';
        }
        field(11; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
            ToolTip = 'Specifies the Status.';
        }
        field(12; Comment; Text[80])
        {
            Caption = 'Comment';
            ToolTip = 'Specifies the Comment.';
        }
        field(13; "Total Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Deficiency Line"."Amount (LCY)" where("Document No." = field("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount.';
        }
        field(14; "No. of Faults"; Integer)
        {

            CalcFormula = count("BET FN Deficiency Line" where("Document No." = field("No."),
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
            TableRelation = "Salesperson/Purchaser" where("BET FN Purchaser Yes No" = const(true));
            ToolTip = 'Specifies the Purchaser Code.';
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
            if NoSeries.AreRelated(FashionSetup."Deficiency Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup."Deficiency Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Creation Date" := WorkDate();
    end;

    var
        FashionSetup: Record "BET FN Fashion Setup";
        DeficiencyMgt: Codeunit "BET FN Deficiency Mgt";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(): Boolean
    begin
        FashionSetup.Get();
        FashionSetup.TestField("Deficiency Nos.");
        if NoSeries.LookupRelatedNoSeries(FashionSetup."Deficiency Nos.", xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;
}

