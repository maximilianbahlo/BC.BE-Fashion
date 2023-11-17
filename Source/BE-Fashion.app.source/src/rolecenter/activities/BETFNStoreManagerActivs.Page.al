/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232607 "BET FN Store Manager Activs"
{
    // Form 9073
    // BEDAV CLI 18.12.15 Drilldown-PageID für Verkäufer und Artikelaktionen hinzugefügt
    // beterna USC 05.07.17 Action "Stapel einrichten" eingebaut (#960)
    //                      CueGroup-Actions korrigiert (RunPageMode Create statt Edit)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Store Mgt Cue";

    layout
    {
        area(Content)
        {
            cuegroup(Receipts)
            {
                Caption = 'Receipts';
                field("Purchase Orders"; Rec."Purchase Orders")
                {
                    ToolTip = 'Specifies the value of the Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
                }
                field("Warehouse Receipts"; Rec."Warehouse Receipts")
                {
                    ToolTip = 'Specifies the value of the Warehouse Receipts field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Receipts";
                }
                field("Sales Return Orders"; Rec."Sales Return Orders")
                {
                    ToolTip = 'Specifies the value of the Sales Return Orders field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Sales Return Order List";
                }
                field("Transfer Orders to Location"; Rec."Transfer Orders to Location")
                {
                    ToolTip = 'Specifies the value of the Transfer Orders field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Transfer Orders";
                }
                field(Packages; Rec.Packages)
                {
                    ToolTip = 'Specifies the value of the Packages field.';
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Package List";
                }
            }
            cuegroup(Shipments)
            {
                Caption = 'Shipments';
                field("Warehouse Shipments"; Rec."Warehouse Shipments")
                {
                    ToolTip = 'Specifies the value of the Warehouse Shipments field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Warehouse Shipment List";
                }
                field("Purchase Return Orders"; Rec."Purchase Return Orders")
                {
                    ToolTip = 'Specifies the value of the Purchase Return Orders field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Return Order List";
                }
                field("Transfer Orders from Location"; Rec."Transfer Orders from Location")
                {
                    ToolTip = 'Specifies the value of the Transfer Orders field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Transfer Orders";
                }
                field("Item Request To Ship"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of released transfer orders with an outstanding quantity for an item request.';
                    DrillDownPageId = "Transfer Orders";
                }
                field("Received not informed"; Rec."Received not informed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the receipt of the item.';
                    DrillDownPageId = "BET FN Item Requests";
                }
                field("Canceled not informed"; Rec."Canceled not informed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the cancellation.';
                    DrillDownPageId = "BET FN Item Requests";
                }
            }
            cuegroup("Price Management/Restacking")
            {
                field("Price Management - Posted"; Rec."Price Management - Posted")
                {
                    ApplicationArea = All;
                    Caption = 'Price Mgt. - Posted';
                    ToolTip = 'Specifies how many prices are posted.';
                    DrillDownPageId = "BET FN Posted Price Mgt Lt";
                }
                field("Price Management Completed"; Rec."Price Management Completed")
                {
                    ApplicationArea = All;
                    Caption = 'Price Mgt. Completed';
                    ToolTip = 'Specifies how many prices are completed.';
                    DrillDownPageId = "BET FN Price Mgt";
                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - Open"; Rec."Label Print Jobs - Open")
                {
                    ToolTip = 'Specifies the value of the Label Print Jobs - Open field.';
                    ApplicationArea = All;
                    DrillDownPageId = "BET FN Label Print Jobs";
                }
                field("Label Print Jobs - Released"; Rec."Label Print Jobs - Released")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Label Print Jobs - Released field.';
                    DrillDownPageId = "BET FN Label Print Jobs";
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Set Up Cues")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set Up Cues';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
            action("New Campaign")
            {
                ApplicationArea = All;
                Caption = 'New Campaign';
                Image = Campaign;
                RunObject = page "Campaign Card";
                RunPageMode = Create;
                ToolTip = 'New Campaign';
            }
            action("New Salesperson")
            {
                ApplicationArea = All;
                Caption = 'New Salesperson';
                Image = SalesPerson;
                RunObject = page "Salesperson/Purchaser Card";
                RunPageMode = Create;
                ToolTip = 'New Salesperson';
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

