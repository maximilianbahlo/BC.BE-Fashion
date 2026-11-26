namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Foundation.NoSeries;

table 5241083 "WR Stock Target Header"
{
    Access = Public;
    Caption = 'WR Stock Target Header';
    DataClassification = CustomerContent;
    DataPerCompany = true;
    Extensible = true;
    LookupPageId = "WR Stock Targets List";
    DrillDownPageId = "WR Stock Targets List";
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "Fashion-WAIR Setup" = r,
        tabledata "WR Stock Target Header" = r,
        tabledata "WR Stock Target Line" = rd;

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
        field(9; "Forecast Date"; DateTime)
        {
            Caption = 'Forecast Date';
            ToolTip = 'Specifies the Forecast Date.';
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

    trigger OnDelete()
    var
        StockTargetLine: Record "WR Stock Target Line";
    begin
        StockTargetLine.Reset();
        StockTargetLine.SetRange("Document No.", "No.");
        StockTargetLine.DeleteAll(false);
    end;

    local procedure GetSetup()
    begin
        if not HasFashionWAIRSetup then
            if FashionWAIRSetup.Get() then
                HasFashionWAIRSetup := true;
    end;

    local procedure InitInsert()
    var
        StockTargetHeader: Record "WR Stock Target Header";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            TestNoSeries();
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
            StockTargetHeader.ReadIsolation(IsolationLevel::ReadUncommitted);
            StockTargetHeader.SetLoadFields("No.");
            while StockTargetHeader.Get("No.") do
                "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    local procedure TestNoSeries()
    begin
        GetSetup();

        FashionWAIRSetup.TestField("WR Stock Target Nos.");
    end;

    local procedure GetNoSeriesCode(): Code[20]
    var
        NoSeriesCode: Code[20];
    begin
        GetSetup();
        NoSeriesCode := FashionWAIRSetup."WR Stock Target Nos.";
        exit(NoSeriesCode);
    end;

    /// <summary>
    /// AssistEdit is called from the page action to assist the user in editing the WR Stock Target Header record. It checks if the No. Series is valid and if so, it assigns a new No. to the record based on the No. Series.
    /// </summary>
    /// <param name="OldWRStockTargetHeader">The old WR Stock Target Header record before editing.</param>
    /// <returns>True if the edit was successful, false otherwise.</returns>
    procedure AssistEdit(OldWRStockTargetHeader: Record "WR Stock Target Header"): Boolean
    var
        NoSeries: Codeunit "No. Series";
    begin
        WRStockTargetHeader := Rec;
        GetSetup();
        TestNoSeries();
        if NoSeries.LookupRelatedNoSeries(GetNoSeriesCode(), OldWRStockTargetHeader."No. Series", WRStockTargetHeader."No. Series") then begin
#pragma warning disable PC0037
            WRStockTargetHeader."No." := NoSeries.GetNextNo(WRStockTargetHeader."No. Series");
#pragma warning restore PC0037
            Rec := WRStockTargetHeader;
            exit(true);
        end;
    end;

    var
        WRStockTargetHeader: Record "WR Stock Target Header";
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        HasFashionWAIRSetup: Boolean;
}