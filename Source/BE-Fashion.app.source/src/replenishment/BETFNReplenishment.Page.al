/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079363 "BET FN Replenishment"
{
    // Fashion NOS
    // BEterna FL 10.04.18 - Verknüpfung zu dem Unlagerungsaufträgen, falscher Filter korrigiert

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Replenishment';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Print';
    SourceTable = "BET FN Replenishment Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                field("Type of Replenishment"; "Type of Replenishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Replenishment.';

                    trigger OnValidate()
                    begin
                        SetFieldsForOrderEditable();
                    end;
                }
                field("Turnover Time Calc. Formula"; "Turnover Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Turnover Time Calculation Formula.';
                }
                field("Order Time Calc. Formula"; "Order Time Calc. Formula")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Time Calculation Formula.';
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
                field("Delete after Processing"; "Delete after Processing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the replenishment lines will be deleted after the documents are created.';
                }
                group("New Purchase Order")
                {
                    Caption = 'New Purchase Order';
                    Editable = SetFieldsForOrderEditable_G;
                    field("Purchaser Code"; "Purchaser Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchaser Code.';
                    }
                    field("Order Date"; "Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Order Date.';
                    }
                    field("Expected Receipt Date Order"; "Expected Receipt Date Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Expected Receipt Date Order.';
                    }
                    field("Purch. Order to Location"; "Purch. Order to Location")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order to Location.';
                    }
                    field("Create Type of Purchase Order"; "Create Type of Purchase Order")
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
                field("Create Date"; "Create Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Editable = false;
                }
                field("Create Time"; "Create Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation time.';
                    Editable = false;
                }
                field("Create from User ID"; "Create from User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID that has created the document.';
                    Editable = false;
                }
                field("Sales Datefilter Text"; "Sales Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Datefilter Text.';
                }
                field("Purch. Order Datefilter Text"; "Purch. Order Datefilter Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Order Datefilter Text.';
                }
                field("Documents Created"; "Documents Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created.';
                    Editable = false;
                }
                field("Documents Created From User"; "Documents Created From User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created From User.';
                    Editable = false;
                }
                field("Documents Created Date"; "Documents Created Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Documents Created Date.';
                    Editable = false;
                }
                field("Documents Created Time"; "Documents Created Time")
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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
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
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Calculate Proposal")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Proposal';
                    Tooltip = 'Calculate Proposal';
                    Image = Calculate;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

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
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
                    begin
                        ReplenishmentMgt_LC.CreateDocuments(Rec, true);
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        SetFieldsForOrderEditable();
    end;

    var
        SetFieldsForOrderEditable_G: Boolean;

    [Scope('OnPrem')]
    procedure SetFieldsForOrderEditable()
    begin
        SetFieldsForOrderEditable_G := "Type of Replenishment" = "Type of Replenishment"::"Create Purchase Order";
    end;
}

