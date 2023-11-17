/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232612 "BET FN Controlling Activities"
{
    // Form 9073
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    //                      CueGroup ControlActions RunpageMode korrigiert

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Fashion Cue";

    layout
    {
        area(Content)
        {
            cuegroup(Purchase)
            {
                Caption = 'Purchase';
                field("Open Purchase Orders"; Rec."Open Purchase Orders")
                {
                    ToolTip = 'Specifies the value of the Open Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
                }
                field("Released Purchase Orders"; Rec."Released Purchase Orders")
                {
                    ToolTip = 'Specifies the value of the Released Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageId = "Purchase Order List";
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
                ToolTip = 'Set up the cues (status tiles) related to the role.';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
            action("New Vendor")
            {
                ApplicationArea = All;
                Caption = 'New Vendor';
                ToolTip = 'New Vendor';
                Image = Vendor;
                RunObject = page "Vendor Card";
                RunPageMode = Create;
            }
            action("New Purchase Order")
            {
                ApplicationArea = All;
                Caption = 'New Purchase Order';
                ToolTip = 'New Purchase Order';
                Image = NewOrder;
                RunObject = page "Purchase Order";
                RunPageMode = Create;
            }
            action("Order Planning")
            {
                ApplicationArea = All;
                Caption = 'Order Planning';
                ToolTip = 'Order Planning';
                Image = PlannedOrder;
                RunObject = page "Order Planning";
                RunPageMode = Create;
            }
            action("Production Forecast")
            {
                ApplicationArea = All;
                Caption = 'Production Forecast';
                ToolTip = 'Production Forecast';
                Image = Forecast;
                RunObject = page "Demand Forecast Card";
                RunPageMode = Create;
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

