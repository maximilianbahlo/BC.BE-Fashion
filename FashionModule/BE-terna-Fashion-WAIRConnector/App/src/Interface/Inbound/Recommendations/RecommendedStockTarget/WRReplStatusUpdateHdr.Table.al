namespace BeTerna.Fashion.WAIRConnector;
using Microsoft.Foundation.NoSeries;

/// <summary>
/// The "WR Repl. Status Update Hdr" table is used to store the header information for Status Updates to the replenishment received from the WAIR integration. Per API-Call one new header is created.
/// </summary>
table 5241092 "WR Repl. Status Update Hdr"
{
    Access = Public;
    Caption = 'WR Replenishment Status Update Header';
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Extensible = true;
    LookupPageId = "WR Repl. Status Updates List";
    DrillDownPageId = "WR Repl. Status Updates List";
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "Fashion-WAIR Setup" = r,
        tabledata "WR Repl. Status Update Hdr" = r,
        tabledata "WR Repl. Status Update Line" = rd,
        tabledata "WR Repl. Status Update Ln SKU" = rd;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';

            trigger OnValidate()
            var
                NoSeries: Codeunit "No. Series";
            begin
                if "No." <> xRec."No." then begin
                    GetSetup();
                    NoSeries.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
        }
        field(3; Status; Enum "WR Recommendations Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of the document.';
        }
        field(4; "Error Text"; Text[2048])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the error text if there is an error.';
        }
        field(7; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            ToolTip = 'Specifies the No. Series used for this document.';
            TableRelation = "No. Series";
        }
        field(8; "Activation Status DateTime"; DateTime)
        {
            Caption = 'Activation Status DateTime';
            ToolTip = 'Specifies the date and time when the activation status was updated.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr";
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        HasFashionWAIRSetup: Boolean;

    trigger OnInsert()
    begin
        GetSetup();
        InitInsert();
    end;

    trigger OnDelete()
    var
        ReplStatusUpdateLine: Record "WR Repl. Status Update Line";
        ReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU";
    begin
        ReplStatusUpdateLine.Reset();
        ReplStatusUpdateLine.SetRange("Document No.", "No.");
        ReplStatusUpdateLine.DeleteAll(false);

        ReplStatusUpdateLnSKU.Reset();
        ReplStatusUpdateLnSKU.SetRange("Document No.", "No.");
        ReplStatusUpdateLnSKU.DeleteAll(false);
    end;

    local procedure GetSetup()
    begin
        if not HasFashionWAIRSetup then
            if FashionWAIRSetup.Get() then
                HasFashionWAIRSetup := true;
    end;

    local procedure InitInsert()
    var
        ReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            TestNoSeries();
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
            ReplStatusUpdateHdr.ReadIsolation(IsolationLevel::ReadUncommitted);
            ReplStatusUpdateHdr.SetLoadFields("No.");
            while ReplStatusUpdateHdr.Get("No.") do
                "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    local procedure TestNoSeries()
    begin
        GetSetup();

        FashionWAIRSetup.TestField("WR Repl. Status Nos.");
    end;

    local procedure GetNoSeriesCode(): Code[20]
    var
        NoSeriesCode: Code[20];
    begin
        GetSetup();
        NoSeriesCode := FashionWAIRSetup."WR Repl. Status Nos.";
        exit(NoSeriesCode);
    end;

    /// <summary>
    /// AssistEdit is called from the page action to assist the user in editing the WR Stock Target Header record. It checks if the No. Series is valid and if so, it assigns a new No. to the record based on the No. Series.
    /// </summary>
    /// <param name="OldWRReplStatusUpdateHdr">The old WR Repl. Status Update Hdr record before editing.</param>
    /// <returns>True if the edit was successful, false otherwise.</returns>
    procedure AssistEdit(OldWRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"): Boolean
    var
        NoSeries: Codeunit "No. Series";
    begin
        WRReplStatusUpdateHdr := Rec;
        GetSetup();
        TestNoSeries();
        if NoSeries.LookupRelatedNoSeries(GetNoSeriesCode(), OldWRReplStatusUpdateHdr."No. Series", WRReplStatusUpdateHdr."No. Series") then begin
#pragma warning disable PC0037
            WRReplStatusUpdateHdr."No." := NoSeries.GetNextNo(WRReplStatusUpdateHdr."No. Series");
#pragma warning restore PC0037
            Rec := WRReplStatusUpdateHdr;
            exit(true);
        end;
    end;
}