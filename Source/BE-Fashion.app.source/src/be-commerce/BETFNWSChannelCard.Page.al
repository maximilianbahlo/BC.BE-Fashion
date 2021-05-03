page 5079402 "BET FN WS Channel Card"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Channel Card';
    PageType = Card;
    SourceTable = "BET FN WS Channel";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Indicates the time at which the data record was modifed.';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user who modified the data record.';
                    Visible = false;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Indicates the time at which the data record was created.';
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user who created the data record.';
                    Visible = false;
                }
                field("Location Group Webshop"; Rec."Location Group Webshop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group Webshop.';
                }
                field("Loc. Group Branch Inventory"; Rec."Loc. Group Branch Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group for the Branch Inventory.';
                }
                field("Sales Location Code Webshop"; Rec."Sales Location Code Webshop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Location Code Webshop.';
                }
                field("Order Type Webshop"; Rec."Order Type Webshop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type for Webshop Documents.';
                }
                field("Release Document"; Rec."Release Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document will be released after creation.';
                }
                field("Release Warehouse Shipment"; Rec."Release Warehouse Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if warehouse shipments will be released.';
                }
                field("Allocate Orders"; Rec."Allocate Orders")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if sales orders will be allocated.';
                }
                field("Check Availability by Import"; Rec."Check Availability On Import")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the availability will be checked after the import.';
                }
                field("Use Origin Document No."; Rec."Use Origin Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if  the origin document no. will be used as internal document no.';
                }
                field("Check Start With Document No."; Rec."Check Start With Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies a minimum value for the order-id of imported webshop documents.';
                }
                field("Per Order one Whs.Shipment"; Rec."Per Order one Whs.Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies that a warehouse shipment contains only lines from a single sales order and not from multiple sales orders.';
                }
                field("Freight Cost From Shop"; Rec."Freight Cost From Shop")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Freight Cost From Shop".';
                }
                field("Allow Contact Modification"; Rec."Allow Contact Modification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the creation or the updating of contacts is allowed.';
                }
                field("Use Internal Editor"; Rec."Use Internal Editor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the internal editor is used.';
                }
                field("Error Notification Order/Cont."; Rec."Error Notification Order/Cont.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies a error notification code that is used for notifications from processing errors.';
                }
                field("Customer Templ. Code"; Rec."Customer Templ. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Template that is used to create customers.';
                }
                group("Interface")
                {
                    Caption = 'Interface';
                    field("Import deactivate"; Rec."Import deactivate")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Import is deactivated.';
                    }
                    field("Export deactivate"; Rec."Export deactivate")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Export is deactivated.';
                    }
                    field("Doc.Date Retroactive to read"; Rec."Doc.Date Retroactive to read")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies a date formula that excludes imported webshop documents from being processed if the order date is not in the defined timespan.';
                    }
                    field("Start Small Check Lines"; Rec."Start Small Check Lines")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if a small check of the lines should be processed.';
                    }
                }
                group("Assigned Setups")
                {
                    Caption = 'Assigned Setups';
                    field("No. of ass. Attachment Types"; Rec."No. of ass. Attachment Types")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of assigned Attachment Types.';
                    }
                    field("No. of ass. Languages"; Rec."No. of ass. Languages")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of assigned Languages.';
                    }
                    field("No. of ass. Country PostGroups"; Rec."No. of ass. Country PostGroups")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of assigned Posting Groups.';
                    }
                    field("No. of ass. Webshop Line Types"; Rec."No. of ass. Webshop Line Types")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of assigned Webshop Line Types.';
                    }
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Attachment Types Assigned")
            {
                ApplicationArea = All;
                Caption = 'Assigned Attachment Types';
                Tooltip = 'Assigned Attachment Types';
                Image = Track;
                RunObject = Page "BET FN WS Properties Assgnt";
                RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(5138719);
            }
            action("Assigned Languages")
            {
                ApplicationArea = All;
                Caption = 'Assigned Languages';
                Tooltip = 'Assigned Languages';
                Image = Track;
                RunObject = Page "BET FN WS Properties Assgnt";
                RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(8);
            }
            action("Assigned Webshop Country Setup")
            {
                ApplicationArea = All;
                Caption = 'Assigned Webshop Country Setup';
                Tooltip = 'Assigned Webshop Country Setup';
                Image = Track;
                RunObject = Page "BET FN WS Country Setup";
                RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(9);
            }
            action("Ass. Webshop Line Types")
            {
                ApplicationArea = All;
                Caption = 'Assigned Webshop Line Types';
                Tooltip = 'Assigned Webshop Line Types';
                Image = Track;
                RunObject = Page "BET FN WS Properties Assgnt";
                RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(5407559);
            }
            action("Assigned Cust. Price Groups")
            {
                // Debitorenpreisgruppen sind über Country Setup zugeordnet
                ApplicationArea = All;
                Caption = 'Assigned Cust. Price Groups';
                Tooltip = 'Assigned Cust. Price Groups';
                Visible = false;
                Image = Track;
                RunObject = Page "BET FN WS Properties Assgnt";
                RunPageLink = "Source Type" = CONST(5407543),
                                  "Source Code 1" = FIELD(Code),
                                  "Destination Type" = CONST(6);
            }
            action("Assigned Shipping Agent IDs")
            {
                ApplicationArea = All;
                Caption = 'Assigned Shipping Agent IDs';
                Tooltip = 'Specifies the Assigned Shipping Agent IDs';
                Image = Track;
                RunObject = page "BET FN WS Shipping Agent IDs";
                RunPageLink = "Webshop Channel Code" = field(Code);
            }
            action("Payment Types")
            {
                ApplicationArea = All;
                Caption = 'Payment Types';
                Tooltip = 'Payment Types';
                Image = Payment;
                RunObject = Page "BET FN WS Payment IDs";
                RunPageLink = "Webshop Channel Code" = FIELD(Code);
            }
            action("HTTP Setup")
            {
                ApplicationArea = All;
                Caption = 'HTTP Setup';
                Tooltip = 'HTTP Setup';
                Image = XMLSetup;
                RunObject = Page "BET FN HTTP Setup";
                RunPageLink = "Webshop Channel Code" = FIELD(Code);
            }
            group(Availability)
            {
                Caption = 'Availability';
                Image = Sales;
                action(Action5079224)
                {
                    ApplicationArea = All;
                    Caption = 'WS Availability';
                    Tooltip = 'WS Availability';
                    Image = ItemAvailability;
                    RunObject = Page "BET FN WS Availabilities";
                    RunPageLink = "Webshop Channel Code" = FIELD(Code);
                }
            }
        }
        area(processing)
        {
            action("Copy Properties to Channel Selection")
            {
                ApplicationArea = All;
                Caption = 'Copy properties to selected channels';
                Tooltip = 'Select a source webshop channel and copy the selected values to a new channel';
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                begin
                    Clear(WebshopMgt_LC);
                    WebshopMgt_LC.StartCopyFromChannel(Rec);
                end;
            }
            action("Add Notification")
            {
                ApplicationArea = All;
                Caption = 'Add Notification';
                Tooltip = 'Add Notification';
                Image = Notes;

                trigger OnAction()
                var
                    WebshopMgt_LC: Codeunit "BET FN WS Mgt";
                begin
                    //BEDAV SF 16.02.16
                    Clear(WebshopMgt_LC);
                    WebshopMgt_LC.CreateNotificationPerChannel(Rec, true);
                end;
            }
        }
    }

}
