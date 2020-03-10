page 5232713 "Order Proposal"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Order Proposal';
    PageType = Document;
    SourceTable = "Order Proposal Header";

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

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Description; Description)
                    {
                    }
                    field(Status; Status)
                    {
                    }
                    field("Type of Calculation"; "Type of Calculation")
                    {
                    }
                    field("Sales Orders until Ship.-Date"; "Sales Orders until Ship.-Date")
                    {
                    }
                    field("Purch.-Orders until Rcpt.-Date"; "Purch.-Orders until Rcpt.-Date")
                    {
                    }
                    field("Purch.-Comp. until Provi.-Date"; "Purch.-Comp. until Provi.-Date")
                    {
                    }
                    field("Build Sum Lines"; "Build Sum Lines")
                    {
                    }
                }
                group(Control5079221)
                {
                    ShowCaption = false;
                    field("Order Season Filter"; "Order Season Filter")
                    {
                    }
                    field("Item No. Filter"; "Item No. Filter")
                    {
                    }
                    field("Item No. 2 Filter"; "Item No. 2 Filter")
                    {
                    }
                    field("Item Category Filter"; "Item Category Filter")
                    {
                    }
                    field("Location Group Filter"; "Location Group Filter")
                    {
                    }
                    field("Location Filter"; "Location Filter")
                    {
                    }
                    field("Vendor Filter"; "Vendor Filter")
                    {
                    }
                }
            }
            part(Sub; "Order Proposal Subform")
            {
                Caption = 'Lines';
                SubPageLink = "Order Proposal No." = FIELD("No.");
                SubPageView = SORTING("Order Proposal No.", "Line No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("User ID"; "User ID")
                {
                    Importance = Promoted;
                }
                field("Creation Date"; "Creation Date")
                {
                    Importance = Promoted;
                }
                field("Creation Time"; "Creation Time")
                {
                }
                field("Replenishment Qty."; "Replenishment Qty.")
                {
                    Importance = Promoted;
                }
            }
            group(Bestellung)
            {
                Caption = 'Order';
                field("Replenishment Date"; "Replenishment Date")
                {
                    Importance = Promoted;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "Item Picture Part")
            {
                Provider = Sub;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079203; "Model Assigned Colours FactBox")
            {
                Provider = Sub;
                SubPageLink = "Item No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079202; "Model Variants FactBox")
            {
                Provider = Sub;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control5079201; Notes)
            {
                Visible = true;
            }
            systempart(Control5079200; Links)
            {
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
                    Caption = 'Purchase Documents';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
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
                    Caption = 'Create Proposal';
                    Image = CalculateLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                    begin
                        OrderProposalMgt_LC.CreateOrderProposal(Rec);
                    end;
                }
                action("Create Purchase Documents")
                {
                    Caption = 'Create Purchase Documents';
                    Image = MakeOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                    begin
                        OrderProposalMgt_LC.CreateReplenishmentDoc(Rec);
                    end;
                }
            }
        }
    }
}

