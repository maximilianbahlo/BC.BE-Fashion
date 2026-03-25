/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079363 "BET FN Replenishment"
{
    // Fashion NOS

    Caption = 'Replenishment';
    PageType = Document;
    SourceTable = "BET FN Replenishment Header";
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
                field("Type of Replenishment"; Rec."Type of Replenishment")
                {
                    trigger OnValidate()
                    begin
                        SetFieldsForOrderEditable();
                    end;
                }
                field("Consider Availability"; Rec."Consider Availability")
                {
                }
                field("Turnover Time Calc. Formula"; Rec."Turnover Time Calc. Formula")
                {
                }
                field("Order Time Calc. Formula"; Rec."Order Time Calc. Formula")
                {
                }
                field("Location Group Filter"; Rec."Location Group Filter")
                {
                }
                field("Location Filter"; Rec."Location Filter")
                {
                }
                field("Item No. Filter"; Rec."Item No. Filter")
                {
                }
                field("Colour Filter"; Rec."Colour Filter")
                {
                }
                field("Delete after Processing"; Rec."Delete after Processing")
                {
                }
                group("New Purchase Order")
                {
                    Caption = 'New Purchase Order';
                    Editable = SetFieldsForOrderEditable_G;
                    field("Purchaser Code"; Rec."Purchaser Code")
                    {
                    }
                    field("Order Date"; Rec."Order Date")
                    {
                    }
                    field("Expected Receipt Date Order"; Rec."Expected Receipt Date Order")
                    {
                    }
                    field("Purch. Order to Location"; Rec."Purch. Order to Location")
                    {
                    }
                    field("Create Type of Purchase Order"; Rec."Create Type of Purchase Order")
                    {
                    }
                }
            }
            part(Control5079209; "BET FN Replenishment Line Subp")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("Create Date"; Rec."Create Date")
                {
                    Editable = false;
                }
                field("Create Time"; Rec."Create Time")
                {
                    Editable = false;
                }
                field("Create from User ID"; Rec."Create from User ID")
                {
                    Editable = false;
                }
                field("Sales Datefilter Text"; Rec."Sales Datefilter Text")
                {
                }
                field("Purch. Order Datefilter Text"; Rec."Purch. Order Datefilter Text")
                {
                }
                field("Documents Created"; Rec."Documents Created")
                {
                    Editable = false;
                }
                field("Documents Created From User"; Rec."Documents Created From User")
                {
                    Editable = false;
                }
                field("Documents Created Date"; Rec."Documents Created Date")
                {
                    Editable = false;
                }
                field("Documents Created Time"; Rec."Documents Created Time")
                {
                    Enabled = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079231; "BET FN Item Picture Part")
            {
                Provider = Control5079209;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = Control5079209;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control5079233; "BET FN Model Assgd Colrs FactB")
            {
                Provider = Control5079209;
                SubPageLink = "Item No." = field("Item No.");
                Visible = true;
            }
            part(Control5079232; "BET FN Model Variants FactB")
            {
                Provider = Control5079209;
                SubPageLink = "No." = field("Item No.");
                Visible = true;
            }
            systempart(Control5079230; Notes)
            {
                Visible = true;
            }
            systempart(Control50001; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Replacement)
            {
                Caption = 'Replacement';
                action(Statistic)
                {
                    Caption = 'Statistic';
                    ToolTip = 'Statistic';
                    Image = Statistics;
                    RunObject = page "BET FN Replenishment Statistic";
                    RunPageLink = "No." = field("No.");
                    ShortcutKey = 'F7';
                }
                action("Purchase Orders - new")
                {
                    Caption = 'Purchase Orders';
                    ToolTip = 'Purchase Orders';
                    Image = Document;
                    RunObject = page "Purchase Order List";
                    RunPageLink = "Document Type" = const(Order),
                                  "BET FN Replenishment No" = field("No.");
                }
                action("Transfer Orders")
                {
                    Caption = 'Transfer Orders';
                    ToolTip = 'Transfer Orders';
                    Image = Document;
                    RunObject = page "Transfer Orders";
                    RunPageLink = "BET FN Source Type" = const(5079396),
                                  "BET FN Source No" = field("No.");
                }
                action("Sales Orders")
                {
                    Caption = 'Sales Orders';
                    ToolTip = 'Sales Orders';
                    Image = Document;
                    RunObject = page "Sales Order List";
                    RunPageLink = "BET FN Source Type" = const(5079396),
                                  "BET FN Source No" = field("No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Calculate Proposal")
                {
                    Caption = 'Calculate Proposal';
                    ToolTip = 'Calculate Proposal';
                    Image = Calculate;

                    trigger OnAction()
                    var
                        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
                    begin
                        Clear(ReplenishmentMgt_LC);
                        ReplenishmentMgt_LC.InitProcessing(Rec, true);
                    end;
                }
                action("Create Documents")
                {
                    Caption = 'Create Documents';
                    ToolTip = 'Create Documents';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
                    begin
                        ReplenishmentMgt_LC.CreateDocuments(Rec, true);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Calculate Proposal_Promoted"; "Calculate Proposal")
                {
                }
                actionref("Create Documents_Promoted"; "Create Documents")
                {
                }
                actionref(Statistic_Promoted; Statistic)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Print', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        SetFieldsForOrderEditable();

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        SetFieldsForOrderEditable_G: Boolean;
        UseAssignedColours: Boolean;

    procedure SetFieldsForOrderEditable()
    begin
        SetFieldsForOrderEditable_G := Rec."Type of Replenishment" = Rec."Type of Replenishment"::"Create Purchase Order";
    end;
}

