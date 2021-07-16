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
        area(content)
        {
            cuegroup(Receipts)
            {
                Caption = 'Receipts';
                field("Sales Orders";Rec."Purchase Orders")
                {
                    Tooltip = 'Specifies the value of the Purchase Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Order List";
                }
                field("Warehouse Receipts";Rec."Warehouse Receipts")
                {
                    Tooltip = 'Specifies the value of the Warehouse Receipts field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Receipts";
                }
                field("Sales Return Orders";Rec."Sales Return Orders")
                {
                    Tooltip = 'Specifies the value of the Sales Return Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Sales Return Order List";
                }
                field("Transfer Orders to Location";Rec."Transfer Orders to Location")
                {
                    Tooltip = 'Specifies the value of the Transfer Orders to Location field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
                field(Packages;Rec.Packages)
                {
                    Tooltip = 'Specifies the value of the Packages field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Package List";
                }
            }
            cuegroup(Shipments)
            {
                Caption = 'Shipments';
                field("Warehouse Shipments";Rec."Warehouse Shipments")
                {
                    Tooltip = 'Specifies the value of the Warehouse Shipments field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Warehouse Shipment List";
                }
                field("Purchase Return Orders";Rec."Purchase Return Orders")
                {
                    Tooltip = 'Specifies the value of the Purchase Return Orders field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Purchase Return Order List";
                }
                field("Transfer Orders from Location";Rec."Transfer Orders from Location")
                {
                    Tooltip = 'Specifies the value of the Transfer Orders from Location field.';
                    ApplicationArea = All;
                    DrillDownPageID = "Transfer Orders";
                }
            }
            cuegroup("Price Management/Restacking")
            {
                Caption = 'Price Management/Restacking';
                field("Price Management - Posted"; Rec."Price Management - Posted")
                {
                    Tooltip = 'Specifies the value of the Price Management - Posted field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Posted Price Mgt Lt";
                }
                field("Item Restacking"; Rec."Item Restacking")
                {
                    Tooltip = 'Specifies the value of the Price Management - Posted field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Item Restg To Loc Sub";
                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - Open"; Rec."Label Print Jobs - Open")
                {
                    Tooltip = 'Specifies the value of the Label Print Jobs - Open field.';
                    ApplicationArea = All;
                    DrillDownPageID = "BET FN Label Print Jobs";
                }
                field("Label Print Jobs - Released"; Rec."Label Print Jobs - Released")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Label Print Jobs - Released field.';
                    DrillDownPageID = "BET FN Label Print Jobs";
                }
            }
            // cuegroup("Tasks")
            // {
            //     Caption = 'Tasks';
            //     actions
            //     {

            //         action("Sales per Location an Period")
            //         {
            //             ApplicationArea = All;
            //             Caption = 'Sales per Location an Period';
            //             Tooltip = 'Sales per Location an Period';
            //             Image = Sales;
            //             // Image = TileNew;
            //             RunObject = Page "BET FN Sales Per Loc And Prd";
            //         }
            //     }
            // }
        }
    }

    // actions
    // {
    //     area(processing)
    //     {
    //         action("Set Up Cues")
    //         {
    //             ApplicationArea = Basic, Suite;
    //             Caption = 'Set Up Cues';
    //             Image = Setup;
    //             ToolTip = 'Set up the cues (status tiles) related to the role.';

    //             trigger OnAction()
    //             var
    //                 CuesAndKPIs_LC: Codeunit "Cues And KPIs";
    //                 CueRecordRef_L: RecordRef;
    //             begin
    //                 CueRecordRef_L.GetTable(Rec);
    //                 CuesAndKPIs_LC.OpenCustomizePageForCurrentUser(CueRecordRef_L.Number());
    //             end;
    //         }
    //         action("New Campaign")
    //         {
    //             ApplicationArea = All;
    //             Caption = 'New Campaign';
    //             Tooltip = 'New Campaign';
    //             Image = Campaign;
    //             RunObject = Page "Campaign Card";
    //             RunPageMode = Create;
    //         }
    //         action("New Salesperson")
    //         {
    //             ApplicationArea = All;
    //             Caption = 'New Salesperson';
    //             Tooltip = 'New Salesperson';
    //             Image = SalesPerson;
    //             RunObject = Page "Salesperson/Purchaser Card";
    //             RunPageMode = Create;
    //         }
    //     }
    // }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

