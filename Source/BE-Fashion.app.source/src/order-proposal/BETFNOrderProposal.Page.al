/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232713 "BET FN Order Proposal"
{
    // beterna MTH 25.07.18 KBS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Order Proposal';
    PageType = Document;
    SourceTable = "BET FN Order Proposal Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079228)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Description; Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field(Status; Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                    }
                    field("Type of Calculation"; "Type of Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Type of Calculation.';
                    }
                    field("Sales Orders until Ship.-Date"; "Sales Orders until Ship.-Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sales Orders until Ship.-Date.';
                    }
                    field("Purch.-Orders until Rcpt.-Date"; "Purch.-Orders until Rcpt.-Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch.-Orders until Rcpt.-Date.';
                    }
                    field("Purch.-Comp. until Provi.-Date"; "Purch.-Comp. until Provi.-Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch.-Comp. until Provi.-Date.';
                    }
                    field("Build Sum Lines"; "Build Sum Lines")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Build Sum Lines.';
                    }
                }
                group(Control5079221)
                {
                    ShowCaption = false;
                    field("Order Season Filter"; "Order Season Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Season Filter.';
                    }
                    field("Item No. Filter"; "Item No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. Filter.';
                    }
                    field("Item No. 2 Filter"; "Item No. 2 Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. 2 Filter.';
                    }
                    field("Item Category Filter"; "Item Category Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Filter.';
                    }
                    field("Location Group Filter"; "Location Group Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Group Filter.';
                    }
                    field("Location Filter"; "Location Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Filter.';
                    }
                    field("Vendor Filter"; "Vendor Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Filter.';
                    }
                }
            }
            part(Sub; "BET FN Order Proposal Subpage")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Order Proposal No." = FIELD("No.");
                SubPageView = SORTING("Order Proposal No.", "Line No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                    Importance = Promoted;
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Importance = Promoted;
                }
                field("Creation Time"; "Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("Replenishment Qty."; "Replenishment Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment Qty.';
                    Importance = Promoted;
                }
            }
            group("Purchase Order")
            {
                Caption = 'Purchase Order';
                field("Replenishment Date"; "Replenishment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment Date.';
                    Importance = Promoted;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Sub;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079203; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                Provider = Sub;
                SubPageLink = "Item No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079202; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                Provider = Sub;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Order Proposal")
            {
                Caption = 'Order Proposal';
                action("Purchase Documents")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Documents';
                    Tooltip = 'Purchase Documents';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowOrders(Rec);
                    end;
                }
            }
        }
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("Create Proposal")
                {
                    ApplicationArea = All;
                    Caption = 'Create Proposal';
                    Tooltip = 'Create Proposal';
                    Image = CalculateLines;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.CreateOrderProposal(Rec);
                    end;
                }
                action("Create Purchase Documents")
                {
                    ApplicationArea = All;
                    Caption = 'Create Purchase Documents';
                    Tooltip = 'Create Purchase Documents';
                    Image = MakeOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.CreateReplenishmentDoc(Rec);
                    end;
                }
            }
        }
    }
}

