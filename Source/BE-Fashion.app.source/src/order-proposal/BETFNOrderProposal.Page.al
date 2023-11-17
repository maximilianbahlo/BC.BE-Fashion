/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232713 "BET FN Order Proposal"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Order Proposal';
    PageType = Document;
    SourceTable = "BET FN Order Proposal Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079228)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ToolTip = 'Specifies the No.';

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                    }
                    field(Status; Rec.Status)
                    {
                        ToolTip = 'Specifies the Status.';
                    }
                    field("Type of Calculation"; Rec."Type of Calculation")
                    {
                        ToolTip = 'Specifies the Type of Calculation.';
                    }
                    field("Sales Orders until Ship.-Date"; Rec."Sales Orders until Ship.-Date")
                    {
                        ToolTip = 'Specifies the Sales Orders until Ship.-Date.';
                    }
                    field("Purch.-Orders until Rcpt.-Date"; Rec."Purch.-Orders until Rcpt.-Date")
                    {
                        ToolTip = 'Specifies the Purch.-Orders until Rcpt.-Date.';
                    }
                    field("Purch.-Comp. until Provi.-Date"; Rec."Purch.-Comp. until Provi.-Date")
                    {
                        ToolTip = 'Specifies the Purch.-Comp. until Provi.-Date.';
                    }
                    field("Build Sum Lines"; Rec."Build Sum Lines")
                    {
                        ToolTip = 'Specifies the Build Sum Lines.';
                    }
                }
                group(Control5079221)
                {
                    ShowCaption = false;
                    field("Order Season Filter"; Rec."Order Season Filter")
                    {
                        ToolTip = 'Specifies the Order Season Filter.';
                    }
                    field("Item No. Filter"; Rec."Item No. Filter")
                    {
                        ToolTip = 'Specifies the Item No. Filter.';
                    }
                    field("Item No. 2 Filter"; Rec."Item No. 2 Filter")
                    {
                        ToolTip = 'Specifies the Item No. 2 Filter.';
                    }
                    field("Item Category Filter"; Rec."Item Category Filter")
                    {
                        ToolTip = 'Specifies the Item Category Filter.';
                    }
                    field("Location Group Filter"; Rec."Location Group Filter")
                    {
                        ToolTip = 'Specifies the Location Group Filter.';
                    }
                    field("Location Filter"; Rec."Location Filter")
                    {
                        ToolTip = 'Specifies the Location Filter.';
                    }
                    field("Vendor Filter"; Rec."Vendor Filter")
                    {
                        ToolTip = 'Specifies the Vendor Filter.';
                    }
                }
            }
            part(Sub; "BET FN Order Proposal Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Order Proposal No." = field("No.");
                SubPageView = sorting("Order Proposal No.", "Line No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                    Importance = Promoted;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Importance = Promoted;
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                    ToolTip = 'Specifies the Replenishment Qty.';
                    Importance = Promoted;
                }
            }
            group("Purchase Order")
            {
                Caption = 'Purchase Order';
                field("Replenishment Date"; Rec."Replenishment Date")
                {
                    ToolTip = 'Specifies the Replenishment Date.';
                    Importance = Promoted;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079204; "BET FN Item Picture Part")
            {
                Provider = Sub;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = Sub;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control5079203; "BET FN Model Assgd Colrs FactB")
            {
                Provider = Sub;
                SubPageLink = "Item No." = field("Item No.");
                Visible = true;
            }
            part(Control5079202; "BET FN Model Variants FactB")
            {
                Provider = Sub;
                SubPageLink = "No." = field("Item No.");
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
        area(Navigation)
        {
            group("Order Proposal")
            {
                Caption = 'Order Proposal';
                action("Purchase Documents")
                {
                    Caption = 'Purchase Documents';
                    ToolTip = 'Purchase Documents';
                    Image = View;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowOrders(Rec);
                    end;
                }
            }
        }
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("Create Proposal")
                {
                    Caption = 'Create Proposal';
                    ToolTip = 'Create Proposal';
                    Image = CalculateLines;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.CreateOrderProposal(Rec);
                    end;
                }
                action("Create Purchase Documents")
                {
                    Caption = 'Create Purchase Documents';
                    ToolTip = 'Create Purchase Documents';
                    Image = MakeOrder;

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.CreateReplenishmentDoc(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Create Proposal_Promoted"; "Create Proposal")
                {
                }
                actionref("Create Purchase Documents_Promoted"; "Create Purchase Documents")
                {
                }
                actionref("Purchase Documents_Promoted"; "Purchase Documents")
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
}

