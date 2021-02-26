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

    layout
    {
        area(content)
        {
            cuegroup(Distribution)
            {
                Caption = 'Distribution';
                field("Distribution - All"; Rec."Distribution - All")
                {
                    Tooltip = 'Specifies the value of the Distribution - All field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Item Distribution List";
                }
                field("Distribution - Open"; Rec."Distribution - Open")
                {
                    Tooltip = 'Specifies the value of the Distribution - Open field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Item Distribution List";
                }
            }
            cuegroup(Replenishment)
            {
                Caption = 'Replenishment';
                field("Replenishment - From Location"; Rec."Replenishment - From Location")
                {
                    Tooltip = 'Specifies the value of the Replenishment - From Location field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Replenishment List";
                }
                field("Replenishment - Reorder"; Rec."Replenishment - Reorder")
                {
                    Tooltip = 'Specifies the value of the Replenishment - Reorder field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Replenishment List";
                }
                field("NOS Items"; Rec."NOS Items")
                {
                    Tooltip = 'Specifies the value of the NOS Items field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Item List";
                }
                field("NOS-Item-Colours"; Rec."NOS-Item-Colours")
                {
                    Tooltip = 'Specifies the value of the NOS-Item-Colours field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Assigned Colours";
                }
                field("NOS-Locations"; Rec."NOS-Locations")
                {
                    Tooltip = 'Specifies the value of the NOS-Locations field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Location List";
                }
            }
            cuegroup("Price Management")
            {
                Caption = 'Price Management';
                field("Price Management - Open"; Rec."Price Management - Open")
                {
                    Tooltip = 'Specifies the value of the Price Management - Open field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Price Mgt List";
                }
                field("Price Management - Released"; Rec."Price Management - Released")
                {
                    Tooltip = 'Specifies the value of the Price Management - Released field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Price Mgt List";
                }
                field("Price Management - Posted"; Rec."Price Management - Posted")
                {
                    Tooltip = 'Specifies the value of the Price Management - Posted field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Posted Price Mgt Lt";
                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - All"; Rec."Label Print Jobs - All")
                {
                    Tooltip = 'Specifies the value of the Label Print Jobs - All field.';
                    ApplicationArea = All;
                    Caption = 'All';
                    DrillDownPageID = "BET FN Label Print Jobs";
                }
                field("Label Print Jobs - To Print"; Rec."Label Print Jobs - To Print")
                {
                    Tooltip = 'Specifies the value of the Label Print Jobs - To Print field.';
                    ApplicationArea = All;
                    Caption = 'Released to print';
                    DrillDownPageID = "BET FN Label Print Jobs";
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
                ApplicationArea = All;
                Caption = 'Set Up Cues';
                Tooltip = 'Set Up Cues';
                Image = Setup;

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
                ApplicationArea = All;
                Caption = 'New Item Distribution';
                Tooltip = 'New Item Distribution';
                Image = NewItem;
                RunObject = Page "BET FN Item Distribution";
                RunPageMode = Create;
            }
            action("New Replenishment Document")
            {
                ApplicationArea = All;
                Caption = 'New Replenishment Document';
                Tooltip = 'New Replenishment Document';
                Image = CalculateBinReplenishment;
                RunObject = Page "BET FN Replenishment";
                RunPageMode = Create;
            }
            action("New Price Managment Document")
            {
                ApplicationArea = All;
                Caption = 'New Price Managment Document';
                Tooltip = 'New Price Managment Document';
                Image = Price;
                RunObject = Page "BET FN Price Mgt";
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

    var
        CuesAndKPIs_GC: Codeunit "Cues And KPIs";
}

