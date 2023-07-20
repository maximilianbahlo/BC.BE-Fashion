page 5407594 "BET FN Posted Documents Activs"
{
    Caption = 'Posted Documents';
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "BET FN Store Mgt Cue";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            cuegroup("Posted Documents")
            {
                ShowCaption = false;
                field("Posted Whse. Receipts"; Rec."Posted Whse. Receipts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted Whse. Receipts field.';
                    Image = Document;
                    DrillDownPageId = "Posted Whse. Receipt List";
                    DrillDown = true;
                }
                field("Posted Trnsfr Shipments"; Rec."Posted Trnsfr Shipments")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted Transfer Shipments field.';
                    Image = Document;
                    DrillDownPageId = "Posted Transfer Shipments";
                    DrillDown = true;
                }
                field("Posted Trnsfr Receipts"; Rec."Posted Trnsfr Receipts")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted Transfer Receipts field.';
                    Image = Document;
                    DrillDownPageId = "Posted Transfer Receipts";
                    DrillDown = true;
                }
                field("Price Management - Posted"; Rec."Price Management - Posted")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Price Management';
                    ToolTip = 'Specifies the value of the Posted Price Management field.';
                    Image = Document;
                    DrillDownPageId = "BET FN Posted Price Mgt Lt";
                    DrillDown = true;
                }
            }
        }
    }
    var
        LocationFilter: Text;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        SetFilterValues();
    end;

    procedure SetFilterValues()
    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
    begin
        LocationFilter := BETFNMobileStoremanagerMgt.GetStore(false);
        Rec.SetFilter("Location Filter", LocationFilter);
    end;
}