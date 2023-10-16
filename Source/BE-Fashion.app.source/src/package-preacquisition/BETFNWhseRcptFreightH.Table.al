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
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                NoSeriesManagement: Codeunit NoSeriesManagement;
            begin
                if "No." <> xRec."No." then begin
                    NoSeriesManagement.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }

        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
        }

        field(4; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }

        field(5; Status; enum "BET FN Whse. Receipt P. Status")
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
        }

        field(6; "Created From"; code[50])
        {
            Caption = 'Created From';
            DataClassification = CustomerContent;
        }

        field(7; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(8; "Created Time"; Time)
        {
            Caption = 'Created Time';
            DataClassification = CustomerContent;
        }

        field(9; "Finished From"; code[50])
        {
            Caption = 'Finished From';
            DataClassification = CustomerContent;
        }

        field(10; "Finished Date"; Date)
        {
            Caption = 'Finished Date';
            DataClassification = CustomerContent;
        }

        field(11; "Finished Time"; Time)
        {
            Caption = 'Finished Time';
            DataClassification = CustomerContent;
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
        NoSeriesManagement: Codeunit NoSeriesManagement;
        IsHandled: Boolean;
    begin
        if "No." = '' then begin
            TestNoSeries();
            NoSeriesManagement.InitSeries(GetNoSeriesCode(), xRec."No. Series", WorkDate(), "No.", "No. Series");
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

    procedure AssistEdit(var BETFNWhseRcptFreightH: record "BET FN Whse. Rcpt. Freight H."; xBETFNWhseRcptFreightH: record "BET FN Whse. Rcpt. Freight H."): Boolean
    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        TestNoSeries();
        if NoSeriesManagement.SelectSeries(GetNoSeriesCode(), xBETFNWhseRcptFreightH."No. Series", BETFNWhseRcptFreightH."No. Series") then begin
            NoSeriesManagement.SetSeries(BETFNWhseRcptFreightH."No.");
            exit(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertFreightListHeaderBeforeUserSetup(var BETFNWhseRcptFreightH: record "BET FN Whse. Rcpt. Freight H."; var IsHandled: Boolean)
    begin
    end;
}