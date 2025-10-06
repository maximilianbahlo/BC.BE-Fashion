/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232642 "BET FN Adv Txt Mgt Tabs Assgd"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Text Management Tables Categories Assigned';
    DataCaptionExpression = '';
    DataCaptionFields = "Source Table", "Category Code";
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Adv Txt Mgt Tab Cat";
    Extensible = true;
    Permissions = tabledata "BET FN Advanced Text Mgt Tab" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Category Code"; Rec."Category Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Section Type"; Rec."Section Type")
                {
                }
                field("Sales Quote"; Rec."Sales Quote")
                {
                    Visible = Sale_G;
                }
                field("Sales Order"; Rec."Sales Order")
                {
                    Visible = Sale_G;
                }
                field("Sales Invoice"; Rec."Sales Invoice")
                {
                    Visible = Sale_G;
                }
                field("Sales Credit Memo"; Rec."Sales Credit Memo")
                {
                    Visible = Sale_G;
                }
                field("Sales Blanket Order"; Rec."Sales Blanket Order")
                {
                    Visible = Sale_G;
                }
                field("Sales Return Order"; Rec."Sales Return Order")
                {
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Invoice"; Rec."Prepmt. Sales Invoice")
                {
                    Visible = Sale_G;
                }
                field("Prepmt. Sales Credit Memo"; Rec."Prepmt. Sales Credit Memo")
                {
                    Visible = Sale_G;
                }
                field("Purchase Quote"; Rec."Purchase Quote")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Order"; Rec."Purchase Order")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Invoice"; Rec."Purchase Invoice")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Credit Memo"; Rec."Purchase Credit Memo")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Blanket Order"; Rec."Purchase Blanket Order")
                {
                    Visible = Purchase_G;
                }
                field("Purchase Return Order"; Rec."Purchase Return Order")
                {
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Invoice"; Rec."Prepmt. Purchase Invoice")
                {
                    Visible = Purchase_G;
                }
                field("Prepmt. Purchase Credit Memo"; Rec."Prepmt. Purchase Credit Memo")
                {
                    Visible = Purchase_G;
                }
                field(Reminder; Rec.Reminder)
                {
                    Visible = Service_G;
                }
                field("Delivery Reminder"; Rec."Delivery Reminder")
                {
                    Visible = Service_G;
                }
                field("Finance Charge Memo"; Rec."Finance Charge Memo")
                {
                    Visible = Service_G;
                }
                field("Service Order"; Rec."Service Order")
                {
                    Visible = Service_G;
                }
                field("Service Quote"; Rec."Service Quote")
                {
                    Visible = Service_G;
                }
                field("Service Invoice"; Rec."Service Invoice")
                {
                    Visible = Service_G;
                }
                field("Service Credit Memo"; Rec."Service Credit Memo")
                {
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

