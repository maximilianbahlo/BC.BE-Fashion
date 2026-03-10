/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232713 "BET FN Order Proposal"
{

    Caption = 'Order Proposal';
    PageType = Document;
    SourceTable = "BET FN Order Proposal Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r;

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
                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Description; Rec.Description)
                    {
                    }
                    field(Status; Rec.Status)
                    {
                    }
                    field("Type of Calculation"; Rec."Type of Calculation")
                    {
                    }
                    field("Sales Orders until Ship.-Date"; Rec."Sales Orders until Ship.-Date")
                    {
                    }
                    field("Purch.-Orders until Rcpt.-Date"; Rec."Purch.-Orders until Rcpt.-Date")
                    {
                    }
                    field("Purch.-Comp. until Provi.-Date"; Rec."Purch.-Comp. until Provi.-Date")
                    {
                    }
                    field("Build Sum Lines"; Rec."Build Sum Lines")
                    {
                    }
                }
                group(Control5079221)
                {
                    ShowCaption = false;
                    field("Order Season Filter"; Rec."Order Season Filter")
                    {
                    }
                    field("Item No. Filter"; Rec."Item No. Filter")
                    {
                    }
                    field("Item No. 2 Filter"; Rec."Item No. 2 Filter")
                    {
                    }
                    field("Item Category Filter"; Rec."Item Category Filter")
                    {
                    }
                    field("Location Group Filter"; Rec."Location Group Filter")
                    {
                    }
                    field("Location Filter"; Rec."Location Filter")
                    {
                    }
                    field("Vendor Filter"; Rec."Vendor Filter")
                    {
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
                    Importance = Promoted;
                }
                field("Creation Date"; Rec."SystemCreatedAt")
                {
                    ToolTip = 'Specifies the value of the Creation Date field.';
                    Importance = Promoted;
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
                    ObsoleteTag = '27.4';
                    Visible = false;
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                    Importance = Promoted;
                }
            }
            group("Purchase Order")
            {
                Caption = 'Purchase Order';
                field("Replenishment Date"; Rec."Replenishment Date")
                {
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

