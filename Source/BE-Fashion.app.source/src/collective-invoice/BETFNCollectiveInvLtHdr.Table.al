/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
table 5407837 "BET FN Collective Inv Lt Hdr"
{
    // beterna MTH 08.10.18 Objekt erstellt aus BB
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 02.10.19 OPP-Modul entfernt, Table-Relation für Feld 3 Association No. entfernt

    Caption = 'Collective Invoice List Header';
    DrillDownPageID = "BET FN Collective Inv Lt Lt";
    LookupPageID = "BET FN Collective Inv Lt Lt";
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
                    FashionSetup_GT.TestField("Collective Invoice Nos.");
                    NoSeriesManagement_GC.TestManual(FashionSetup_GT."Collective Invoice Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Association No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Association No.';

            trigger OnValidate()
            begin
                CheckIfLineExists(Rec, true);
            end;
        }
        field(4; "Date Filter"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Date Filter';

            trigger OnValidate()
            var
                Date_LT: Record Date;
                FilterTokens_LC: Codeunit "Filter Tokens";
            begin
                CheckIfLineExists(Rec, true);

                FilterTokens_LC.MakeDateFilter("Date Filter");  //beterna CLI 07.12.18
                Date_LT.SetRange("Period Type", Date_LT."Period Type"::Date);
                Date_LT.SetFilter("Period Start", "Date Filter");
                "Date Filter" := Date_LT.GetFilter("Period Start");
            end;
        }
        field(5; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(6; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(10; "Document Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(100; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';

            trigger OnValidate()
            begin
                if Canceled then begin
                    "Cancel DateTime" := CurrentDateTime();
                    "Cancel User ID" := UserId();
                end else begin
                    "Cancel DateTime" := 0DT;
                    "Cancel User ID" := '';
                end;
            end;
        }
        field(101; "Cancel DateTime"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel DateTime';
        }
        field(102; "Cancel User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel User ID';
        }
        field(150; Status; Option)
        {

            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
    begin
        TestField(Status, Status::Open);

        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", "No.");
        if not InvoiceListLine_LT.IsEmpty() then
            InvoiceListLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Collective Invoice Nos.");
            NoSeriesMgt_LC.InitSeries(FashionSetup_GT."Collective Invoice Nos.", xRec."No. Series", 0D, "No.", "No. Series")
        end;

        "Document Date" := WorkDate();
    end;

    trigger OnModify()
    var
        ErrorText_L: Text;
        ModifyNotAllowedErr: Label 'Modify not allowed. %1', Comment = '%1';
    begin
        if not CheckIfModifyAllowed(Rec, ErrorText_L) then
            Error(ModifyNotAllowedErr, ErrorText_L);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesManagement_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(OldInvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr"): Boolean
    var
        InvoiceListHeader_LT: Record "BET FN Collective Inv Lt Hdr";
    begin
        InvoiceListHeader_LT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Collective Invoice Nos.");
        if NoSeriesManagement_GC.SelectSeries(FashionSetup_GT."Collective Invoice Nos.", OldInvoiceListHeader_PT."No. Series", InvoiceListHeader_LT."No. Series") then begin
            NoSeriesManagement_GC.SetSeries(InvoiceListHeader_LT."No.");
            Rec := InvoiceListHeader_LT;
            exit(true);
        end;
    end;

    local procedure CheckIfModifyAllowed(var InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr"; var ErrorText_P: Text): Boolean
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        OUTINVOICAlreadyCreatedErr: Label 'There is already an OUT INVOIC created.';
    begin
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.SetRange("OUT INVOIC Created", true);
        if not InvoiceListLine_LT.IsEmpty() then begin
            ErrorText_P := OUTINVOICAlreadyCreatedErr;
            exit(false);
        end;

        exit(true);
    end;

    local procedure CheckIfLineExists(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr"; ShowError_P: Boolean): Boolean
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        ExistingLinesInDocumentErr: Label 'There are existing lines in the document %1.', Comment = '%1';
    begin
        //tests if lines existing for Header-No.
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        if not InvoiceListLine_LT.IsEmpty() then begin
            if ShowError_P then
                Error(ExistingLinesInDocumentErr, InvoiceListHeader_PT."No.");

            exit(true);
        end;

        exit(false);
    end;
}

