/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079363 "BET FN Replenishment"
{
    // Fashion NOS
    // BEterna FL 10.04.18 - Verknüpfung zu dem Unlagerungsaufträgen, falscher Filter korrigiert

    Caption = 'Replenishment';
    PageType = Document;
    SourceTable = "BET FN Replenishment Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                field("Type of Replenishment"; Rec."Type of Replenishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Replenishment.';

                    trigger OnValidate()
                    begin
                        SetFieldsForOrderEditable();
                    end;
                }
                field("Turnover Time Calc. Formula"; Rec."Turnover Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Turnover Time Calculation Formula.';
                }
                field("Order Time Calc. Formula"; Rec."Order Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time Calculation Formula.';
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
                field("Delete after Processing"; Rec."Delete after Processing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the replenishment lines will be deleted after the documents are created.';
                }
                group("New Purchase Order")
                {
                    Caption = 'New Purchase Order';
                    Editable = SetFieldsForOrderEditable_G;
                    field("Purchaser Code"; Rec."Purchaser Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchaser Code.';
                    }
                    field("Order Date"; Rec."Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Date.';
                    }
                    field("Expected Receipt Date Order"; Rec."Expected Receipt Date Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Expected Receipt Date Order.';
                    }
                    field("Purch. Order to Location"; Rec."Purch. Order to Location")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order to Location.';
                    }
                    field("Create Type of Purchase Order"; Rec."Create Type of Purchase Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the order type of the purchase order.';
                    }
                }
            }
            part(Control5079209; "BET FN Replenishment Line Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("Create Date"; Rec."Create Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Editable = false;
                }
                field("Create Time"; Rec."Create Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation time.';
                    Editable = false;
                }
                field("Create from User ID"; Rec."Create from User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID that has created the document.';
                    Editable = false;
                }
                field("Sales Datefilter Text"; Rec."Sales Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Datefilter Text.';
                }
                field("Purch. Order Datefilter Text"; Rec."Purch. Order Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Datefilter Text.';
                }
                field("Documents Created"; Rec."Documents Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created.';
                    Editable = false;
                }
                field("Documents Created From User"; Rec."Documents Created From User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created From User.';
                    Editable = false;
                }
                field("Documents Created Date"; Rec."Documents Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created Date.';
                    Editable = false;
                }
                field("Documents Created Time"; Rec."Documents Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created Time.';
                    Enabled = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079231; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Control5079209;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = Control5079209;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field(Colour);
            }
            part(Control5079233; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                Provider = Control5079209;
                SubPageLink = "Item No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079232; "BET FN Model Variants FactB")
            {
                ApplicationArea = All;
                Provider = Control5079209;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control5079230; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control50001; Links)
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
            group(Replacement)
            {
                Caption = 'Replacement';
                action(Statistic)
                {
                    ApplicationArea = All;
                    Caption = 'Statistic';
                    Tooltip = 'Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Replenishment Statistic";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                action("Purchase Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
                    Image = Document;
                    RunObject = Page "Purchase List";
                    RunPageLink = "Document Type" = CONST(Order),
                                  "BET FN Replenishment No" = FIELD("No.");
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22079 Pending removal - action will be removed in future.';
                    ObsoleteTag = '21.1';
                }
                action("Purchase Orders - new")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Orders';
                    Tooltip = 'Purchase Orders';
                    Image = Document;
                    RunObject = Page "Purchase Order List";
                    RunPageLink = "Document Type" = CONST(Order),
                                  "BET FN Replenishment No" = FIELD("No.");
                }
                action("Transfer Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Orders';
                    Tooltip = 'Transfer Orders';
                    Image = Document;
                    RunObject = Page "Transfer Orders";
                    RunPageLink = "BET FN Source Type" = CONST(5079396),
                                  "BET FN Source No" = FIELD("No.");
                }
                action("Sales Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders';
                    Tooltip = 'Sales Orders';
                    Image = Document;
                    RunObject = Page "Sales Order List";
                    RunPageLink = "BET FN Source Type" = const(5079396),
                                  "BET FN Source No" = field("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Calculate Proposal")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Proposal';
                    Tooltip = 'Calculate Proposal';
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
                    ApplicationArea = All;
                    Caption = 'Create Documents';
                    Tooltip = 'Create Documents';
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

