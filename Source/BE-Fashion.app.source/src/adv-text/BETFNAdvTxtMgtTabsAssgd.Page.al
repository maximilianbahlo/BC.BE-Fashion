/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232642 "BET FN Adv Txt Mgt Tabs Assgd"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Text Management Tables Categories Assigned';
    DataCaptionExpression = '';
    DataCaptionFields = "Source Table", "Category Code";
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Adv Txt Mgt Tab Cat";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Category Code"; Rec."Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Category Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Section Type"; Rec."Section Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Section Type.';
                }
                field("Sales Quote"; Rec."Sales Quote")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Sales Quote.';
                    Visible = Sale_G;
                }
                field("Sales Order"; Rec."Sales Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Sales Order.';
                    Visible = Sale_G;
                }
                field("Sales Invoice"; Rec."Sales Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Sales Credit Memo"; Rec."Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Sales Blanket Order"; Rec."Sales Blanket Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Sales Blanket Order.';
                    Visible = Sale_G;
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Sales Return Order.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Invoice"; Rec."Prepmt. Sales Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Prepayment Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Credit Memo"; Rec."Prepmt. Sales Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Prepayment Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Purchase Quote"; Rec."Purchase Quote")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Purchase Quote.';
                    Visible = Purchase_G;
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Purchase Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Invoice"; Rec."Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Purchase Credit Memo"; Rec."Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
                field("Purchase Blanket Order"; Rec."Purchase Blanket Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Purchase Blanket Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Return Order"; Rec."Purchase Return Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Purchase Return Order.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Invoice"; Rec."Prepmt. Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Prepayment Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Credit Memo"; Rec."Prepmt. Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Prepayment Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
                field(Reminder; Rec.Reminder)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Reminder.';
                    Visible = Service_G;
                }
                field("Delivery Reminder"; Rec."Delivery Reminder")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Delivery Reminder.';
                    Visible = Service_G;
                }
                field("Finance Charge Memo"; Rec."Finance Charge Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Finance Charge Memo.';
                    Visible = Service_G;
                }
                field("Service Order"; Rec."Service Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Service Order.';
                    Visible = Service_G;
                }
                field("Service Quote"; Rec."Service Quote")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Service Quote.';
                    Visible = Service_G;
                }
                field("Service Invoice"; Rec."Service Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Service Invoice.';
                    Visible = Service_G;
                }
                field("Service Credit Memo"; Rec."Service Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if text will be printed on a Service Credit Memo.';
                    Visible = Service_G;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079230; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079231; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    var
        SourceTable_G: Integer;
        Sale_G: Boolean;
        Purchase_G: Boolean;
        Service_G: Boolean;

    [Scope('OnPrem')]
    procedure ManageColumns()
    var
        AdvancedTextMgtTable_LT: Record "BET FN Advanced Text Mgt Tab";
    begin
        if not AdvancedTextMgtTable_LT.Get(SourceTable_G) then
            exit;

        Sale_G := AdvancedTextMgtTable_LT.Sale;
        Purchase_G := AdvancedTextMgtTable_LT.Purchase;
        Service_G := AdvancedTextMgtTable_LT.Service;
    end;

    [Scope('OnPrem')]
    procedure SetSourceTable(SourceTable_P: Integer)
    begin
        SourceTable_G := SourceTable_P;
    end;
}

