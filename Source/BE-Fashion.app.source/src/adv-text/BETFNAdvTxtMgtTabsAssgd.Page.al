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
        area(Content)
        {
            repeater(Group)
            {
                field("Category Code"; Rec."Category Code")
                {
                    ToolTip = 'Specifies the Category Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Section Type"; Rec."Section Type")
                {
                    ToolTip = 'Specifies the Section Type.';
                }
                field("Sales Quote"; Rec."Sales Quote")
                {
                    ToolTip = 'Specifies if text will be printed on a Sales Quote.';
                    Visible = Sale_G;
                }
                field("Sales Order"; Rec."Sales Order")
                {
                    ToolTip = 'Specifies if text will be printed on a Sales Order.';
                    Visible = Sale_G;
                }
                field("Sales Invoice"; Rec."Sales Invoice")
                {
                    ToolTip = 'Specifies if text will be printed on a Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Sales Credit Memo"; Rec."Sales Credit Memo")
                {
                    ToolTip = 'Specifies if text will be printed on a Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Sales Blanket Order"; Rec."Sales Blanket Order")
                {
                    ToolTip = 'Specifies if text will be printed on a Sales Blanket Order.';
                    Visible = Sale_G;
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                    ToolTip = 'Specifies if text will be printed on a Sales Return Order.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Invoice"; Rec."Prepmt. Sales Invoice")
                {
                    ToolTip = 'Specifies if text will be printed on a Prepayment Sales Invoice.';
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Credit Memo"; Rec."Prepmt. Sales Credit Memo")
                {
                    ToolTip = 'Specifies if text will be printed on a Prepayment Sales Credit Memo.';
                    Visible = Sale_G;
                }
                field("Purchase Quote"; Rec."Purchase Quote")
                {
                    ToolTip = 'Specifies if text will be printed on a Purchase Quote.';
                    Visible = Purchase_G;
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    ToolTip = 'Specifies if text will be printed on a Purchase Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Invoice"; Rec."Purchase Invoice")
                {
                    ToolTip = 'Specifies if text will be printed on a Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Purchase Credit Memo"; Rec."Purchase Credit Memo")
                {
                    ToolTip = 'Specifies if text will be printed on a Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
                field("Purchase Blanket Order"; Rec."Purchase Blanket Order")
                {
                    ToolTip = 'Specifies if text will be printed on a Purchase Blanket Order.';
                    Visible = Purchase_G;
                }
                field("Purchase Return Order"; Rec."Purchase Return Order")
                {
                    ToolTip = 'Specifies if text will be printed on a Purchase Return Order.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Invoice"; Rec."Prepmt. Purchase Invoice")
                {
                    ToolTip = 'Specifies if text will be printed on a Prepayment Purchase Invoice.';
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Credit Memo"; Rec."Prepmt. Purchase Credit Memo")
                {
                    ToolTip = 'Specifies if text will be printed on a Prepayment Purchase Credit Memo.';
                    Visible = Purchase_G;
                }
                field(Reminder; Rec.Reminder)
                {
                    ToolTip = 'Specifies if text will be printed on a Reminder.';
                    Visible = Service_G;
                }
                field("Delivery Reminder"; Rec."Delivery Reminder")
                {
                    ToolTip = 'Specifies if text will be printed on a Delivery Reminder.';
                    Visible = Service_G;
                }
                field("Finance Charge Memo"; Rec."Finance Charge Memo")
                {
                    ToolTip = 'Specifies if text will be printed on a Finance Charge Memo.';
                    Visible = Service_G;
                }
                field("Service Order"; Rec."Service Order")
                {
                    ToolTip = 'Specifies if text will be printed on a Service Order.';
                    Visible = Service_G;
                }
                field("Service Quote"; Rec."Service Quote")
                {
                    ToolTip = 'Specifies if text will be printed on a Service Quote.';
                    Visible = Service_G;
                }
                field("Service Invoice"; Rec."Service Invoice")
                {
                    ToolTip = 'Specifies if text will be printed on a Service Invoice.';
                    Visible = Service_G;
                }
                field("Service Credit Memo"; Rec."Service Credit Memo")
                {
                    ToolTip = 'Specifies if text will be printed on a Service Credit Memo.';
                    Visible = Service_G;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079230; Links)
            {
            }
            systempart(Control5079231; Notes)
            {
            }
        }
    }

    actions
    {
    }

    var
        Purchase_G: Boolean;
        Sale_G: Boolean;
        Service_G: Boolean;
        SourceTable_G: Integer;

    /// <summary>
    /// Manage Columns.
    /// </summary>
    procedure ManageColumns()
    var
        BETFNAdvancedTextMgtTab: Record "BET FN Advanced Text Mgt Tab";
    begin
        if not BETFNAdvancedTextMgtTab.Get(SourceTable_G) then
            exit;

        Sale_G := BETFNAdvancedTextMgtTab.Sale;
        Purchase_G := BETFNAdvancedTextMgtTab.Purchase;
        Service_G := BETFNAdvancedTextMgtTab.Service;
    end;

    /// <summary>
    /// Set Source Table.
    /// </summary>
    /// <param name="SourceTable">Integer.</param>
    procedure SetSourceTable(SourceTable: Integer)
    begin
        SourceTable_G := SourceTable;
    end;
}

