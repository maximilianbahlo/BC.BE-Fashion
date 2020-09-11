page 5232609 "Purchaser Activities"
{
    // Form 9073
    // 
    // BEDAV LT 20.04.15 Field "Received Not Invoiced"
    // BEDAV USC 01.07.15 "Overdue Date Filter" in OnOpenPage-Trigger setzen
    // BEDAV SF 10.03.16. Funktionsaufruf Lieferdifferenzen
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Purchase Cue";

    layout
    {
        area(content)
        {
            cuegroup(Purchase)
            {
                Caption = 'Purchase';
                field("Purchase Orders - All"; "Purchase Orders - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                    ToolTip = 'Specifies the value of the Purchase Orders - All field';
                }
                field("Purchase Orders - Overdue"; "Purchase Orders - Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                    ToolTip = 'Specifies the value of the Purchase Orders - Overdue field';

                }
                field("Advices - All"; "Advices - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Advice List";
                    ToolTip = 'Specifies the value of the Advices - All field';

                }
                field("Advices - Overdue"; "Advices - Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Advice List";
                    ToolTip = 'Specifies the value of the Advices - Overdue field';

                }

                actions
                {
                    action("New Vendor")
                    {
                        ApplicationArea = All;
                        Caption = 'New Vendor';
                        Tooltip = 'New Vendor';
                        RunObject = Page "Vendor Card";
                        RunPageMode = Create;
                    }
                    action("New Item")
                    {
                        ApplicationArea = All;
                        Caption = 'New Item';
                        Tooltip = 'New Item';
                        RunObject = Page "Item Card";
                        RunPageMode = Create;
                    }
                    action("New Purchase Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Purchase Order';
                        Tooltip = 'New Purchase Order';
                        RunObject = Page "Purchase Order";
                        RunPageMode = Create;
                    }
                    action("Calc Receipt Differences")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc Receipt Differences';
                        Tooltip = 'Calc Receipt Differences';
                        RunObject = Page "Receipt Differences";
                    }
                }
            }
            cuegroup(Invoice)
            {
                Caption = 'Invoice';
                field("Purchase Invoices - All"; "Purchase Invoices - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Invoices";
                    ToolTip = 'Specifies the value of the Purchase Invoices - All field';

                }
                field("Purchase Return Orders - All"; "Purchase Return Orders - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Return Order List";
                    ToolTip = 'Specifies the value of the Purchase Return Orders - All field';

                }
                field("Purchase Credit Memos - All"; "Purchase Credit Memos - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Credit Memos";
                    ToolTip = 'Specifies the value of the Purchase Credit Memos - All field';

                }
                field("Received Not Invoiced"; "Received Not Invoiced")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Purchase Receipts";
                    ToolTip = 'Specifies the value of the Received Not Invoiced field';

                }

                actions
                {
                    action("New Purchase Invoice")
                    {
                        ApplicationArea = All;
                        Caption = 'New Purchase Invoice';
                        Tooltip = 'New Purchase Invoice';
                        RunObject = Page "Purchase Invoice";
                        RunPageMode = Create;
                    }
                    action("New Purchase Return Order")
                    {
                        ApplicationArea = All;
                        Caption = 'New Purchase Return Order';
                        Tooltip = 'New Purchase Return Order';
                        RunObject = Page "Purchase Return Order List";
                        RunPageMode = Create;
                    }
                    action("New Credit Memo")
                    {
                        ApplicationArea = All;
                        Caption = 'New Credit Memo';
                        Tooltip = 'New Credit Memo';
                        RunObject = Page "Purchase Credit Memos";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Quality Checks")
            {
                Caption = 'Quality Checks';
                field("Not Relased QC Documents"; "Not Relased QC Documents")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
                    ToolTip = 'Specifies the value of the Not Relased QC Documents field';

                }
                field("Not Finished QC Documents"; "Not Finished QC Documents")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Quality Checks";
                    LookupPageID = "Quality Checks";
                    ToolTip = 'Specifies the value of the Not Finished QC Documents field';

                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Executes the Set Up Cues action';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;

        SetFilter("Overdue Date Filter", '<%1', WorkDate());  // BEDAV USC 01.07.15
    end;
}

