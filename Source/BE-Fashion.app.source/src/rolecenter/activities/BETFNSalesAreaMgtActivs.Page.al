/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232729 "BET FN Sales Area Mgt Activs"
{
    // BEDAV USC 13.07.16 Rollencenter angelegt, auf Basis Vorlage aus ENTW_FN_Demo_2016 (Ticket 719)

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Sales Area Mgt Cue";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            cuegroup(Distribution)
            {
                Caption = 'Distribution';
                field("Distribution - All"; Rec."Distribution - All")
                {
                    DrillDownPageId = "BET FN Item Distribution List";
                }
                field("Distribution - Open"; Rec."Distribution - Open")
                {
                    DrillDownPageId = "BET FN Item Distribution List";
                }
            }
            cuegroup("NOS Management")
            {
                Caption = 'NOS Management';
                field("NOS from Location Inventory"; Rec."NOS from Location Inventory")
                {
                    DrillDownPageId = "BET FN Replenishment List";
                }
                field("NOS from Order"; Rec."NOS from Order")
                {
                    DrillDownPageId = "BET FN Replenishment List";
                }
                field("NOS Items"; Rec."NOS Items")
                {
                    DrillDownPageId = "Item List";
                }
                field("NOS Item Colours"; Rec."NOS Item Colours")
                {
                    DrillDownPageId = "BET FN Assigned Colours";
                }
                field("NOS Locations"; Rec."NOS Locations")
                {
                    DrillDownPageId = "Location List";
                }
            }
            cuegroup("Price Management")
            {
                Caption = 'Price Management';
                field("Price Management - Open"; Rec."Price Management - Open")
                {
                    DrillDownPageId = "BET FN Price Mgt List";
                }
                field("Price Management - Released"; Rec."Price Management - Released")
                {
                    DrillDownPageId = "BET FN Price Mgt List";
                }
                field("Price Management - Posted"; Rec."Price Management - Posted")
                {
                    DrillDownPageId = "BET FN Posted Price Mgt Lt";
                }
            }
            cuegroup("Transfers and Orders")
            {
                Caption = 'Transfers and Orders';
                field("Transfer Orders All"; Rec."Transfer Orders All")
                {
                    DrillDownPageId = "Transfer Orders";
                }
                field("Purchase Orders All"; Rec."Purchase Orders All")
                {
                    DrillDownPageId = "Purchase Order List";
                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - All"; Rec."Label Print Jobs - All")
                {
                    Caption = 'All';
                    DrillDownPageId = "BET FN Label Print Jobs";
                }
                field("Label Print Jobs Released"; Rec."Label Print Jobs Released")
                {
                    Caption = 'Released to print';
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
                Caption = 'Set Up Cues';
                Image = Setup;
                ToolTip = 'Set Up Cues';

                trigger OnAction()
                var
                    CueRecordRef: RecordRef;
                begin
                    CueRecordRef.GetTable(Rec);
                    CuesAndKPIs_GC.OpenCustomizePageForCurrentUser(CueRecordRef.Number());
                end;
            }
            action("New Item Distribution")
            {
                Caption = 'New Item Distribution';
                Image = NewItem;
                RunObject = page "BET FN Item Distribution";
                RunPageMode = Create;
                ToolTip = 'New Item Distribution';
            }
            action("New Replenishment Document")
            {
                Caption = 'New Replenishment Document';
                Image = CalculateBinReplenishment;
                RunObject = page "BET FN Replenishment";
                RunPageMode = Create;
                ToolTip = 'New Replenishment Document';
            }
            action("New Price Managment Document")
            {
                Caption = 'New Price Managment Document';
                Image = Price;
                RunObject = page "BET FN Price Mgt";
                RunPageMode = Create;
                ToolTip = 'New Price Managment Document';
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

    var
        CuesAndKPIs_GC: Codeunit "Cues And KPIs";
}

