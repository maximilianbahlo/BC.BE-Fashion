/// <summary>
/// [activities]
/// Modules: 
/// </summary>
page 5232610 "BET FN Logistician Activities"
{
    // Fashion Scan Kommissionierung
    // BEDAV CLI 18.12.15 Action Page Picking Proposal -> neue Page hinterlegt
    // beterna USC 05.07.17 Fkt. "Stapel einrichten" eingebaut (#960)
    // beterna KWE 10.07.19 - Action PhysicalWarehouseReceipt entfernt

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "BET FN Logistician Cue";

    layout
    {
        area(content)
        {
            cuegroup(Inbound)
            {
                Caption = 'Inbound';
                field("Advices - All"; Rec."Advices - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Advice List";
                    ToolTip = 'Specifies the value of the Advices - Alle field.';
                }
                field("Advices - Overdue"; Rec."BET FN Advices Overdue")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Advice List";
                    ToolTip = 'Specifies the value of the Advices - Overdue field.';
                }
                field("BET FN Rcpt Books Not Finished"; Rec."BET FN Rcpt Books Not Finished")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Receipt Book List";
                    ToolTip = 'Specifies the value of the Receipt Books - Not Finished field.';
                }
                field("Warehouse Receipts - All"; Rec."Warehouse Receipts - All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Receipts";
                    ToolTip = 'Specifies the value of the Warehouse Receipts - All field.';
                }
                field("Transfer Orders to Location"; Rec."Transfer Orders to Location")
                {
                    Tooltip = 'Specifies the value of the Transfer Orders to Location field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
                field("BET FN Sales Return Order All"; Rec."BET FN Sales Return Order All")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Return Order List";
                    ToolTip = 'Specifies the value of the BET FN Sales Return Order All field.';
                }
            }
            cuegroup(Outbound)
            {
                Caption = 'Outbound';
                field("Warehouse Shipments - All"; Rec."Warehouse Shipments - All")
                {
                    ApplicationArea = All;
                    DrillDown = true;
                    DrillDownPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Warehouse Receipts - All field.';
                }
                field("BET FN Whse Shpt Open"; Rec."BET FN Whse Shpt Open")
                {
                    ApplicationArea = All;
                    DrillDown = true;
                    DrillDownPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Warehouse Shipments - Open field.';
                }
                field("BET FN Whse Shpt Overdued"; Rec."BET FN Whse Shpt Overdued")
                {
                    ApplicationArea = All;
                    DrillDown = true;
                    DrillDownPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Warehouse Shipments - Overdue field.';
                }
                field("Whse.Ship.Prepayment to Create"; Rec."Whse.Ship.Prepayment to Create")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment to Create field.';
                }
                field("Whse.Ship.Prepayment not Payed"; Rec."Whse.Ship.Prepayment not Payed")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                    ToolTip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field.';
                }
                field(Packages; Rec.Packages)
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Package List";
                    ToolTip = 'Specifies the value of the Packages field.';
                }
                field("BET FN Freight Documents Open"; Rec."BET FN Freight Documents Open")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Freight Documents";
                    ToolTip = 'Specifies the value of the Freight Documents - Open field.';
                }
                field("BET FN Component Providing"; Rec."BET FN Component Providing")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Component Providing Lt";
                    ToolTip = 'Specifies the value of the Component Providing - Not Registered field.';
                }
                field("Transfer Orders from Location"; Rec."Transfer Orders from Location")
                {
                    Tooltip = 'Specifies the value of the Transfer Orders from Location field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
                field("Purchase Return Orders"; Rec."Purchase Return Orders")
                {
                    Tooltip = 'Specifies the value of the Purchase Return Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Return Order List";
                }
            }
            cuegroup(Others)
            {
                Caption = 'Others';
                field("Label Print Jobs Open"; Rec."Label Print Jobs Open")
                {

                    ApplicationArea = All;
                    Caption = 'Label Print Jobs - Open';
                    DrillDownPageID = "BET FN Label Print Jobs";
                    ToolTip = 'Specifies the value of the Label Print Jobs - Open field.';
                }
                field("Label Print Jobs Released"; Rec."Label Print Jobs Released")
                {

                    ApplicationArea = All;
                    Caption = 'Label Print Jobs - Released';
                    DrillDownPageID = "BET FN Label Print Jobs";
                    ToolTip = 'Specifies the value of the Label Print Jobs - Released field.';
                }
                field("Logistic Corrections Open"; Rec."Logistic Corrections Open")
                {

                    ApplicationArea = All;
                    Caption = 'Logistic Corrections - Open';
                    DrillDownPageID = "BET FN Logistic Corrections";
                    ToolTip = 'Specifies the value of the Logistic Corrections - Open field.';
                }
            }
            cuegroup("Quality Checks")
            {
                Caption = 'Quality Checks';
                field("Not Relased QC Documents"; Rec."Not Relased QC Documents")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Quality Checksum";
                    LookupPageID = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the Not Relased QC Documents field.';

                }
                field("Not Finished QC Documents"; Rec."Not Finished QC Documents")
                {

                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Quality Checksum";
                    LookupPageID = "BET FN Quality Checksum";
                    ToolTip = 'Specifies the value of the Not Finished QC Documents field.';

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
                ToolTip = 'Specifies the Set Up Cues action.';

                trigger OnAction()
                var
                    CuesAndKPIs_LC: Codeunit "Cues And KPIs";
                    CueRecordRef_L: RecordRef;
                begin
                    CueRecordRef_L.GetTable(Rec);
                    CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
                end;
            }
            action("New Warehouse Receipt")
            {
                ApplicationArea = All;
                Caption = 'New Warehouse Receipt';
                Image = NewWarehouseReceipt;
                RunObject = Page "Warehouse Receipt";
                RunPageMode = Create;
                ToolTip = 'Specifies the New Warehouse Receipt action.';
            }
            action("New Picking Proposal")
            {
                ApplicationArea = All;
                Caption = 'New Picking Proposal';
                Image = PickLines;
                RunObject = Page "BET FN Picking Proposal";
                RunPageMode = Create;
                ToolTip = 'Specifies the New Picking Proposal action.';
            }
            action(Picking)
            {
                ApplicationArea = All;
                Caption = 'Picking';
                Image = InventoryPick;
                RunObject = Page "BET FN Scanpage";
                ToolTip = 'Specifies the Picking action.';
            }
            action("New Label Print Job")
            {
                ApplicationArea = All;
                Caption = 'New Label Print Job';
                Image = New;
                RunObject = Page "BET FN Label Print Job";
                RunPageMode = Create;
                ToolTip = 'Specifies the New Label Print Job action.';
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

