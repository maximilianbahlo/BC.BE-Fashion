page 5079363 Replenishment
{
    // Fashion NOS
    // BEterna FL 10.04.18 - Verknüpfung zu dem Unlagerungsaufträgen, falscher Filter korrigiert

    Caption = 'Replenishment';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Print';
    SourceTable = "Replenishment Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                field("Type of Replenishment"; "Type of Replenishment")
                {

                    trigger OnValidate()
                    begin
                        SetFieldsForOrderEditable();
                    end;
                }
                field("Turnover Time Calc. Formula"; "Turnover Time Calc. Formula")
                {
                }
                field("Order Time Calc. Formula"; "Order Time Calc. Formula")
                {
                }
                field("Location Group Filter"; "Location Group Filter")
                {
                }
                field("Location Filter"; "Location Filter")
                {
                }
                field("Delete after Processing"; "Delete after Processing")
                {
                }
                group("New Purchase Order")
                {
                    Caption = 'New Purchase Order';
                    Editable = SetFieldsForOrderEditable_G;
                    field("Purchaser Code"; "Purchaser Code")
                    {
                    }
                    field("Order Date"; "Order Date")
                    {
                    }
                    field("Expected Receipt Date Order"; "Expected Receipt Date Order")
                    {
                    }
                    field("Purch. Order to Location"; "Purch. Order to Location")
                    {
                    }
                    field("Create Type of Purchase Order"; "Create Type of Purchase Order")
                    {
                    }
                }
            }
            part(Control5079209; "Replenishment Line Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                field("Create Date"; "Create Date")
                {
                    Editable = false;
                }
                field("Create Time"; "Create Time")
                {
                    Editable = false;
                }
                field("Create from User ID"; "Create from User ID")
                {
                    Editable = false;
                }
                field("Sales Datefilter Text"; "Sales Datefilter Text")
                {
                }
                field("Purch. Order Datefilter Text"; "Purch. Order Datefilter Text")
                {
                }
                field("Documents Created"; "Documents Created")
                {
                    Editable = false;
                }
                field("Documents Created From User"; "Documents Created From User")
                {
                    Editable = false;
                }
                field("Documents Created Date"; "Documents Created Date")
                {
                    Editable = false;
                }
                field("Documents Created Time"; "Documents Created Time")
                {
                    Enabled = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079231; "Item Picture Part")
            {
                Provider = Control5079209;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079233; "Model Assigned Colours FactBox")
            {
                Provider = Control5079209;
                SubPageLink = "Item No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079232; "Model Variants FactBox")
            {
                Provider = Control5079209;
                SubPageLink = "No." = FIELD("Item No.");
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
        area(navigation)
        {
            group(Replacement)
            {
                Caption = 'Replacement';
                action(Statistic)
                {
                    Caption = 'Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Replenishment Statistic";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                    Image = Document;
                    RunObject = Page "Purchase List";
                    RunPageLink = "Document Type" = CONST(Order),
                                  "Replenishment No." = FIELD("No.");
                    RunPageView = SORTING("Replenishment No.");
                }
                action("Transfer Orders")
                {
                    Caption = 'Transfer Orders';
                    Image = Document;
                    RunObject = Page "Transfer Orders";
                    RunPageLink = "Source Type" = CONST(5079396),
                                  "Source No." = FIELD("No.");
                    RunPageView = SORTING("Source No.", "Source Subtype", "Transfer-from Code", "Transfer-to Code", Status);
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
                    Caption = 'Calculate Proposal';
                    Image = Calculate;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
                    begin
                        Clear(ReplenishmentMgt_LC);
                        ReplenishmentMgt_LC.InitProcessing(Rec, true);
                    end;
                }
                action("Create Documents")
                {
                    Caption = 'Create Documents';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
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

