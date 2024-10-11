table 5581074 "BET FN Whse. Rcpt. Freight H."
{
    Caption = 'Warehouse Receipt Freight Header';
    DataClassification = CustomerContent;
    DrillDownPageId = "BET FN Whse. Rcpt. Fr. Lists";
    LookupPageId = "BET FN Whse. Rcpt. Fr. Lists";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            trigger OnValidate()
            var
                NoSeries: Codeunit "No. Series";
            begin
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                TestField(Status, Status::Open);
                if "Vendor No." <> xRec."Vendor No." then
                    if Vendor.Get("Vendor No.") then
                        "Vendor Name" := Vendor.Name
                    else
                        "Vendor Name" := '';
            end;
        }

        field(3; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
        }

        field(4; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }

        field(5; Status; Enum "BET FN Whse. Receipt P. Status")
        {
            Caption = 'Status';
        }

        field(6; "Created From"; Code[50])
        {
            Caption = 'Created From';
        }

        field(7; "Created Date"; Date)
        {
            Caption = 'Created Date';
        }

        field(8; "Created Time"; Time)
        {
            Caption = 'Created Time';
        }

        field(9; "Finished From"; Code[50])
        {
            Caption = 'Finished From';
        }

        field(10; "Finished Date"; Date)
        {
            Caption = 'Finished Date';
        }

        field(11; "Finished Time"; Time)
        {
            Caption = 'Finished Time';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        UserSetup: Record "User Setup";
        NoSeries: Codeunit "No. Series";
        IsHandled: Boolean;
    begin
        if "No." = '' then begin
            TestNoSeries();
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Created From" := CopyStr(UserId(), 1, 50);
        "Created Date" := WorkDate();
        "Created Time" := Time();

        OnInsertFreightListHeaderBeforeUserSetup(Rec, IsHandled);

        if not IsHandled then begin
            UserSetup.Get(CopyStr(UserId(), 1, 50));
            UserSetup.TestField("BET FN Vendor No.");
            Validate("Vendor No.", UserSetup."BET FN Vendor No.");
        end;
    end;

    trigger OnDelete()
    var
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
    begin
        BETFNWhseRcptFreightL.Reset();
        BETFNWhseRcptFreightL.SetRange("Document No.", "No.");
        if not BETFNWhseRcptFreightL.IsEmpty() then
            BETFNWhseRcptFreightL.DeleteAll();
    end;

    local procedure GetNoSeriesCode(): Code[20]
    var
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
    begin
        BETFNPackagePreSetup.Get();
        exit(BETFNPackagePreSetup."Whse. Receipt Freight Nos.");
    end;

    local procedure TestNoSeries()
    var
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
    begin
        BETFNPackagePreSetup.Get();
        BETFNPackagePreSetup.TestField("Whse. Receipt Freight Nos.");
    end;

    procedure AssistEdit(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; xBETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."): Boolean
    var
        NoSeries: Codeunit "No. Series";
    begin
        TestNoSeries();
        if NoSeries.LookupRelatedNoSeries(GetNoSeriesCode(), xBETFNWhseRcptFreightH."No. Series", BETFNWhseRcptFreightH."No. Series") then begin
            Rec."No." := NoSeries.GetNextNo(BETFNWhseRcptFreightH."No. Series");
            exit(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertFreightListHeaderBeforeUserSetup(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; var IsHandled: Boolean)
    begin
    end;
}