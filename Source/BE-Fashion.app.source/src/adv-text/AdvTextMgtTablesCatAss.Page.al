page 5232642 "Adv. Text Mgt. Tables Cat. Ass"
{
    Caption = 'Text Management Tables Categories Assigned';
    DataCaptionExpression = '';
    DataCaptionFields = "Source Table", "Category Code";
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Adv. Text Mgt. Table Cat. Ass.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Category Code"; "Category Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Section Type"; "Section Type")
                {
                }
                field("Sales Quote"; "Sales Quote")
                {
                    Visible = Sale_G;
                }
                field("Sales Order"; "Sales Order")
                {
                    Visible = Sale_G;
                }
                field("Sales Invoice"; "Sales Invoice")
                {
                    Visible = Sale_G;
                }
                field("Sales Credit Memo"; "Sales Credit Memo")
                {
                    Visible = Sale_G;
                }
                field("Sales Blanket Order"; "Sales Blanket Order")
                {
                    Visible = Sale_G;
                }
                field("Sales Return Order"; "Sales Return Order")
                {
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Invoice"; "Prepmt. Sales Invoice")
                {
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Credit Memo"; "Prepmt. Sales Credit Memo")
                {
                    Visible = Sale_G;
                }
                field("Purchase Quote"; "Purchase Quote")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Order"; "Purchase Order")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Invoice"; "Purchase Invoice")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Credit Memo"; "Purchase Credit Memo")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Blanket Order"; "Purchase Blanket Order")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Return Order"; "Purchase Return Order")
                {
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Invoice"; "Prepmt. Purchase Invoice")
                {
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Credit Memo"; "Prepmt. Purchase Credit Memo")
                {
                    Visible = Purchase_G;
                }
                field(Reminder; Reminder)
                {
                    Visible = Service_G;
                }
                field("Delivery Reminder"; "Delivery Reminder")
                {
                    Visible = Service_G;
                }
                field("Finance Charge Memo"; "Finance Charge Memo")
                {
                    Visible = Service_G;
                }
                field("Service Order"; "Service Order")
                {
                    Visible = Service_G;
                }
                field("Service Quote"; "Service Quote")
                {
                    Visible = Service_G;
                }
                field("Service Invoice"; "Service Invoice")
                {
                    Visible = Service_G;
                }
                field("Service Credit Memo"; "Service Credit Memo")
                {
                    Visible = Service_G;
                }
            }
        }
        area(factboxes)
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
        SourceTable_G: Integer;
        Sale_G: Boolean;
        Purchase_G: Boolean;
        Service_G: Boolean;

    [Scope('OnPrem')]
    procedure ManageColumns()
    var
        AdvancedTextMgtTable_LT: Record "Advanced Text Mgt. Table";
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

