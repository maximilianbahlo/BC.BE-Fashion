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
    DrillDownPageId = "BET FN Collective Inv Lt Lt";
    LookupPageId = "BET FN Collective Inv Lt Lt";
    DataClassification = CustomerContent;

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
                    FashionSetup_GT.TestField("Collective Invoice Nos.");
                    NoSeries_G.TestManual(FashionSetup_GT."Collective Invoice Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Association No."; Code[20])
        {
            Caption = 'Association No.';
            ToolTip = 'Specifies the Association No.';
            trigger OnValidate()
            begin
                CheckIfLineExists(Rec, true);
            end;
        }
        field(4; "Date Filter"; Text[30])
        {
            Caption = 'Date Filter';
            ToolTip = 'Specifies the date filter. All posted sales invoices and posted credit memos with a posting date within the filter will be added to the document.';
            trigger OnValidate()
            var
                Date_LT: Record Date;
                FilterTokens_LC: Codeunit "Filter Tokens";
            begin
                CheckIfLineExists(Rec, true);

#pragma warning disable AA0139
                FilterTokens_LC.MakeDateFilter("Date Filter");
#pragma warning restore AA0139
                Date_LT.SetRange("Period Type", Date_LT."Period Type"::Date);
                Date_LT.SetFilter("Period Start", "Date Filter");
                "Date Filter" := CopyStr(Date_LT.GetFilter("Period Start"), 1, MaxStrLen("Date Filter"));
            end;
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(6; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(10; "Document Date"; Date)
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the Document Date.';
        }
        field(100; Canceled; Boolean)
        {
            Caption = 'Canceled';
            ToolTip = 'Specifies if document is canceled.';
            trigger OnValidate()
            begin
                if Canceled then begin
                    "Cancel DateTime" := CurrentDateTime();
                    "Cancel User ID" := BETFNHelpersGeneral.ReturnUserId();
                end else begin
                    "Cancel DateTime" := 0DT;
                    "Cancel User ID" := '';
                end;
            end;
        }
        field(101; "Cancel DateTime"; DateTime)
        {
            Caption = 'Cancel DateTime';
            ToolTip = 'Specifies the date and time of the cancellation.';
        }
        field(102; "Cancel User ID"; Code[50])
        {
            Caption = 'Cancel User ID';
            ToolTip = 'Specifies the user that has cancelled the document.';
        }
        field(150; Status; Option)
        {

            Caption = 'Status';
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the Status.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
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
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Collective Invoice Nos.");
            if NoSeries.AreRelated(FashionSetup_GT."Collective Invoice Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Collective Invoice Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Document Date" := WorkDate();
    end;

    trigger OnModify()
    var
        ModifyNotAllowedErr: Label 'Modify not allowed. %1', Comment = '%1';
        ErrorText_L: Text;
    begin
        if not CheckIfModifyAllowed(Rec, ErrorText_L) then
            Error(ModifyNotAllowedErr, ErrorText_L);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries_G: Codeunit "No. Series";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldInvoiceListHeader_PT">Record "BET FN Collective Inv Lt Hdr".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldInvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr"): Boolean
    var
        InvoiceListHeader_LT: Record "BET FN Collective Inv Lt Hdr";
    begin
        InvoiceListHeader_LT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Collective Invoice Nos.");
        if NoSeries_G.LookupRelatedNoSeries(FashionSetup_GT."Collective Invoice Nos.", OldInvoiceListHeader_PT."No. Series", InvoiceListHeader_LT."No. Series") then begin
            NoSeries_G.GetNextNo(InvoiceListHeader_LT."No.");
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

