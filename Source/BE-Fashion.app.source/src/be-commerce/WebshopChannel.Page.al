page 5407559 "Webshop Channel"
{
    // BE.Commerce
    // BEDAV SF 16.02.16 Notification
    // beterna USC 03.07.17 Page Caption DEU korrigiert (#948)

    Caption = 'Webshop Channel';
    PageType = List;
    SourceTable = "Webshop Channel";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Location Group Webshop"; "Location Group Webshop")
                {
                }
                field("Order Type Webshop"; "Order Type Webshop")
                {
                }
                field("Sales Location Code Webshop"; "Sales Location Code Webshop")
                {
                }
                field("Allow Create/Update Contact"; "Allow Create/Update Contact")
                {
                }
                field("Release Document"; "Release Document")
                {
                }
                field("Allocate Orders"; "Allocate Orders")
                {
                }
                field("Release Warehouse Shipment"; "Release Warehouse Shipment")
                {
                }
                field("Check Availability by Import"; "Check Availability by Import")
                {
                }
                field("Use Origin Document No."; "Use Origin Document No.")
                {
                }
                field("No. of ass. Attachment Types"; "No. of ass. Attachment Types")
                {
                }
                field("No. of ass. Languages"; "No. of ass. Languages")
                {
                }
                field("No. of ass. Country PostGroups"; "No. of ass. Country PostGroups")
                {
                }
                field("No. of ass. Webshop Line Types"; "No. of ass. Webshop Line Types")
                {
                }
                field("Loc. Group Branch Inventory"; "Loc. Group Branch Inventory")
                {
                }
                field("Use Internal Editor"; "Use Internal Editor")
                {
                }
                field("Check Start With Document No."; "Check Start With Document No.")
                {
                }
                field("Doc.Date Retroactive to read"; "Doc.Date Retroactive to read")
                {
                }
                field("Import deactivate"; "Import deactivate")
                {
                }
                field("Export deactivate"; "Export deactivate")
                {
                }
                field("Successful Response"; "Successful Response")
                {
                }
                field("Error Notification Order/Cont."; "Error Notification Order/Cont.")
                {
                }
                field("Start Small Check Lines"; "Start Small Check Lines")
                {
                }
                field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
                {
                }
                field("Freight Cost From Shop"; "Freight Cost From Shop")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Links)
            {
                Visible = false;
            }
            systempart(Control5079201; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Locationgroup")
            {
                Caption = '&Locationgroup';
                action("Attachment Types Assigned")
                {
                    Caption = 'Attachment Types Assigned';
                    Image = Track;
                    RunObject = Page "Webshop Properties Assignments";
                    RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(5138719);
                }
                action("Zugeordnete Sprachen")
                {
                    Caption = 'Zugeordnete Sprachen';
                    Image = Track;
                    RunObject = Page "Webshop Properties Assignments";
                    RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(8);
                }
                action("Assigned Webshop Country Setup")
                {
                    Caption = 'Assigned Webshop Country Setup';
                    Image = Track;
                    RunObject = Page "Webshop Country Setup";
                    RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(9);
                }
                action("Ass. Webshop Line Types")
                {
                    Caption = 'Ass. Webshop Line Types';
                    Image = Track;
                    RunObject = Page "Webshop Properties Assignments";
                    RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(5407559);
                }
                action("Payment Types")
                {
                    Caption = 'Payment Types';
                    Image = Payment;
                    RunObject = Page "Webshop Payment IDs";
                    RunPageLink = "Webshop Channel Code" = FIELD(Code);
                }
            }
            group(Availability)
            {
                Caption = 'Availability';
                Image = Sales;
                action(Action5079224)
                {
                    Caption = 'Availability';
                    Image = ItemAvailability;
                    RunObject = Page "Webshop Availabilities";
                    RunPageLink = "Webshop Channel Code" = FIELD(Code);
                }
            }
        }
        area(processing)
        {
            action("Copy Properties to Channel Selection")
            {
                Caption = 'Copy Properties to Channel Selection';
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopMgt_LC: Codeunit "Webshop Mgt.";
                begin
                    Clear(WebshopMgt_LC);
                    WebshopMgt_LC.StartCopyFromChannel(Rec);
                end;
            }
            action("Add Notification")
            {
                Caption = 'Add Notification';
                Image = Notes;

                trigger OnAction()
                var
                    WebshopMgt_LC: Codeunit "Webshop Mgt.";
                begin
                    //BEDAV SF 16.02.16
                    Clear(WebshopMgt_LC);
                    WebshopMgt_LC.CreateNotificationPerChannel(Rec, true);
                end;
            }
        }
    }

    [Scope('OnPrem')]
    procedure GetSelectionFilter(): Text
    var
        Item: Record Item;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SetSelectionFilter(Item);
        exit(SelectionFilterManagement.GetSelectionFilterForItem(Item));
    end;

    [Scope('OnPrem')]
    procedure SetSelection(var WebshopChannel_PT: Record "Webshop Channel")
    begin
        CurrPage.SetSelectionFilter(WebshopChannel_PT);
    end;
}

