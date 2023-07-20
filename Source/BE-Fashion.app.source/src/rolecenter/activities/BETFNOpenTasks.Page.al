/// <summary>
/// 
/// Modules: [storemanager]
/// </summary>
page 5232574 "BET FN Open Tasks"
{
    PageType = Card;
    UsageCategory = None;
    Caption = 'Open Tasks';
    Editable = false;
    SourceTable = "BET FN Store Mgt Cue";

    ObsoleteState = Pending;
    ObsoleteReason = '#26677 Pending - page will be removed in future updates';
    ObsoleteTag = '22.2';

    layout
    {
        area(Content)
        {
            cuegroup("Item Request")
            {
                Caption = 'Item Request';

                field("Item Request To Ship"; Rec."Item Request To Ship")
                {
                    ApplicationArea = All;
                    Visible = Rec."Item Request To Ship" > 0;
                    ToolTip = 'Specifies the amount of released transfer orders with an outstanding quantity for an item request.';
                    DrillDownPageID = "Transfer Orders";
                }
                field("Received not informed"; Rec."Received not informed")
                {
                    ApplicationArea = All;
                    Visible = Rec."Received not informed" > 0;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the receipt of the item.';
                    DrillDownPageID = "BET FN Item Requests";
                }
                field("Canceled not informed"; Rec."Canceled not informed")
                {
                    ApplicationArea = All;
                    Visible = Rec."Canceled not informed" > 0;
                    ToolTip = 'Specifies the amount of item requests in which the customer has not been informed about the cancellation.';
                    DrillDownPageID = "BET FN Item Requests";
                }
            }

            cuegroup("Price Management/Restacking")
            {
                Caption = 'Price Management/Restacking';
                field("Price Management - Open"; Rec."Price Management - Open")
                {
                    ApplicationArea = All;
                    Visible = Rec."Price Management - Open" > 0;
                    Caption = 'Price Mgt. - Open';
                    Tooltip = 'Specifies how many prices are open.';
                    DrillDownPageID = "BET FN Price Mgt";
                }
                field("Price Management - Posted"; Rec."Price Management - Posted")
                {
                    ApplicationArea = All;
                    Visible = Rec."Price Management - Posted" > 0;
                    Caption = 'Price Management - Posted';
                    Tooltip = 'Specifies the amount of posted prices.';
                    DrillDownPageID = "BET FN Posted Price Mgt Lt";
                }
            }
            cuegroup("Label Print Jobs")
            {
                Caption = 'Label Print Jobs';
                field("Label Print Jobs - Open"; Rec."Label Print Jobs - Open")
                {
                    ApplicationArea = All;
                    Visible = Rec."Label Print Jobs - Open" > 0;
                    Caption = 'Open Print Jobs';
                    Tooltip = 'Specifies how many labels still need to be printed.';
                    DrillDownPageID = "BET FN Label Print Jobs";
                }
                field("Label Print Jobs - Released"; Rec."Label Print Jobs - Released")
                {
                    ApplicationArea = All;
                    Visible = Rec."Label Print Jobs - Released" > 0;
                    Caption = 'Released Print Jobs';
                    Tooltip = 'Specifies the amount of released print jobs.';
                    DrillDownPageID = "BET FN Label Print Jobs";
                }
            }

            cuegroup("Warehouse Management")
            {
                Caption = 'Warehouse Receipt';

                field("Open Scan Check Trans. Receipt"; Rec."Transfer Orders to Location") // Not working yet
                {
                    ApplicationArea = All;
                    Visible = Rec."Transfer Orders to Location" > 0;
                    Caption = 'Transfer Receipt to process';
                    ToolTip = 'Specifies how many transfer receipt are to be processed.';
                    DrillDownPageId = "Transfer Orders";
                }
                field("Warehouse Receipts"; Rec."Warehouse Receipts")
                {
                    ApplicationArea = All;
                    Visible = Rec."Warehouse Receipts" > 0;
                    Caption = 'Warehouse Receipt to process';
                    Tooltip = 'Specifies how many warehouse receipt are to be processed.';
                    DrillDownPageID = "Warehouse Receipts";
                }
            }
            // cuegroup("Omni Channel") // Not working yet
            // {
            //     Caption = 'Omnichannel';
            //     field("Delivery To Store To Scan"; 1)
            //     {
            //         Caption = 'Delivery to Store';
            //         ToolTip = 'Specifies the value of the Delivery to Store field.';
            //         ApplicationArea = All;

            //         trigger OnDrillDown()
            //         begin
            //             // ClickedTile_G := ClickedTile_G::DelToStore;
            //             CurrPage.Close();
            //         end;
            //     }
            //     field("Click And Reserve To Scan"; 5)
            //     {
            //         Caption = 'Click and Reserve';
            //         ToolTip = 'Specifies the value of the Click and Reserve field.';
            //         ApplicationArea = All;

            //         trigger OnDrillDown()
            //         begin
            //             // ClickedTile_G := ClickedTile_G::ClickReserve;
            //             CurrPage.Close();
            //         end;
            //     }
            //     field("Click And Collect To Scan"; 5)
            //     {
            //         Caption = 'Click and Collect';
            //         ToolTip = 'Specifies the value of the Click and Collect field.';
            //         ApplicationArea = All;

            //         trigger OnDrillDown()
            //         begin
            //             // ClickedTile_G := ClickedTile_G::ClickCollect;
            //             CurrPage.Close();
            //         end;
            //     }
            // }
            cuegroup("Create Document") // Not working yet
            {
                Caption = 'Warehouse Shipment';
                field("Open Scan Check Trans. Order"; 4)
                {
                    Caption = 'Transfer Order';
                    StyleExpr = true;
                    ToolTip = 'Create or edit a transfer order.';
                    ApplicationArea = All;

                    // trigger OnDrillDown()
                    // // var
                    // //     BEStoreNewDocumentWizard_LP: Page "BE-Store New Document Wizard";
                    // begin
                    //     // BEStoreNewDocumentWizard_LP.SetMode(0);  //Umlagerungsauftrag
                    //     // BEStoreNewDocumentWizard_LP.Run();
                    //     CurrPage.Close();
                    // end;
                }
            }
            cuegroup("Phys. Inventory")// Not working yet
            {
                Caption = 'Phys. Inventory';
                field("Open Scan Check Phys. Inv. Rec"; Rec."Open Scan Check Phys. Inv. Rec")
                {
                    ApplicationArea = All;
                    Visible = Rec."Open Scan Check Phys. Inv. Rec" > 0;
                    Caption = 'Phys. Inventory Recording';
                    ToolTip = 'Specifies the amount of open phys. inventory to scan.';
                    DrillDownPageId = "Phys. Inventory Recording List";
                }
            }
        }
    }
}