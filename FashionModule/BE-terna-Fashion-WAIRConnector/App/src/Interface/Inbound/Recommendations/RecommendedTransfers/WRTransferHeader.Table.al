namespace BeTerna.Fashion.WAIRConnector;
using Microsoft.Foundation.NoSeries;

table 5241086 "WR Transfer Header"
{
    Access = Public;
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Caption = 'WR Transfer Header';
    Extensible = true;
    LookupPageId = "WR Transfers List";
    DrillDownPageId = "WR Transfers List";
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "Fashion-WAIR Setup" = r,
        tabledata "WR Transfer Header" = r;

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
        field(2; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
            Editable = false;
            ToolTip = 'Specifies the document creation date.';
        }
        field(3; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            Editable = false;
            ToolTip = 'Specifies if there is an error.';
        }
        field(4; "Error Text"; Text[2048])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the error text if there is an error.';
        }
        field(5; Status; Enum "WR Recommendations Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of the document.';
        }
        field(6; "No. of Trans. Recommendations"; Integer)
        {
            Caption = 'No. of Transfer Recommendations';
            ToolTip = 'Specifies the number of transfer recommendations.';
        }
        field(7; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            ToolTip = 'Specifies the No. Series used for this document.';
            TableRelation = "No. Series";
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
    begin
        GetSetup();
        InitInsert();
    end;

    var
        WRTransferHeader: Record "WR Transfer Header";
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        HasFashionWAIRSetup: Boolean;

    local procedure GetSetup()
    begin
        if not HasFashionWAIRSetup then
            if FashionWAIRSetup.Get() then
                HasFashionWAIRSetup := true;
    end;

    local procedure InitInsert()
    var
        TransferHeader: Record "WR Transfer Header";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            TestNoSeries();
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
            TransferHeader.ReadIsolation(IsolationLevel::ReadUncommitted);
            TransferHeader.SetLoadFields("No.");
            while TransferHeader.Get("No.") do
                "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    local procedure TestNoSeries()
    begin
        GetSetup();

        FashionWAIRSetup.TestField("WR Transfer Nos.");
    end;

    local procedure GetNoSeriesCode(): Code[20]
    var
        NoSeriesCode: Code[20];
    begin
        GetSetup();
        NoSeriesCode := FashionWAIRSetup."WR Transfer Nos.";
        exit(NoSeriesCode);
    end;

    /// <summary>
    /// AssistEdit is called from the page action to assist the user in editing the WR Transfer Header record. It checks if the No. Series is valid and if so, it assigns a new No. to the record based on the No. Series.
    /// </summary>
    /// <param name="OldWRTransHeader">The old WR Transfer Header record before editing.</param>
    /// <returns>True if the edit was successful, false otherwise.</returns>
    procedure AssistEdit(OldWRTransHeader: Record "WR Transfer Header"): Boolean
    var
        NoSeries: Codeunit "No. Series";
    begin
        WRTransferHeader := Rec;
        GetSetup();
        TestNoSeries();
        if NoSeries.LookupRelatedNoSeries(GetNoSeriesCode(), OldWRTransHeader."No. Series", WRTransferHeader."No. Series") then begin
#pragma warning disable PC0037
            WRTransferHeader."No." := NoSeries.GetNextNo(WRTransferHeader."No. Series");
#pragma warning restore PC0037
            Rec := WRTransferHeader;
            exit(true);
        end;
    end;
}