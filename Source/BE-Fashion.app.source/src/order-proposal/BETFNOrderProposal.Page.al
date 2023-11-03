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
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit(xRec) then
                                CurrPage.Update();
                        end;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                    }
                    field("Type of Calculation"; Rec."Type of Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Type of Calculation.';
                    }
                    field("Sales Orders until Ship.-Date"; Rec."Sales Orders until Ship.-Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sales Orders until Ship.-Date.';
                    }
                    field("Purch.-Orders until Rcpt.-Date"; Rec."Purch.-Orders until Rcpt.-Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch.-Orders until Rcpt.-Date.';
                    }
                    field("Purch.-Comp. until Provi.-Date"; Rec."Purch.-Comp. until Provi.-Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch.-Comp. until Provi.-Date.';
                    }
                    field("Build Sum Lines"; Rec."Build Sum Lines")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Build Sum Lines.';
                    }
                }
                group(Control5079221)
                {
                    ShowCaption = false;
                    field("Order Season Filter"; Rec."Order Season Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Season Filter.';
                    }
                    field("Item No. Filter"; Rec."Item No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. Filter.';
                    }
                    field("Item No. 2 Filter"; Rec."Item No. 2 Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No. 2 Filter.';
                    }
                    field("Item Category Filter"; Rec."Item Category Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Category Filter.';
                    }
                    field("Location Group Filter"; Rec."Location Group Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Group Filter.';
                    }
                    field("Location Filter"; Rec."Location Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Location Filter.';
                    }
                    field("Vendor Filter"; Rec."Vendor Filter")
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
                SubPageLink = "Order Proposal No." = field("No.");
                SubPageView = sorting("Order Proposal No.", "Line No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                    Importance = Promoted;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Importance = Promoted;
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment Qty.';
                    Importance = Promoted;
                }
            }
            group("Purchase Order")
            {
                Caption = 'Purchase Order';
                field("Replenishment Date"; Rec."Replenishment Date")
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
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = Sub;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control5079203; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                Provider = Sub;
                SubPageLink = "Item No." = field("Item No.");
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

