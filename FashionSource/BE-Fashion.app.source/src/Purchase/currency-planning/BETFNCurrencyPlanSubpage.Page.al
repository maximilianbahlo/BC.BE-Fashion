/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407608 "BET FN Currency Plan Subpage"
{
    Caption = 'Lines';
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Currency Plan Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Currency Plan Line" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Editable = false;
                field(OrderNo; Rec."Order No.")
                {
                }
                field(OrderQuantity; Rec."Order Quantity")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Purchase Status"; Rec."Purchase Status")
                {
                }

                field(CurrencyCode; Rec."Currency Code")
                {
                }
                field(PlannedAmount; Rec."Planned Amount")
                {
                }
                field(ExpectedReceiptDate; Rec."Expected Receipt Date")
                {
                }
                field(ExpectedDueDate; Rec."Expected Due Date")
                {
                }
                field(ShipmentMethodCode; Rec."Shipment Method Code")
                {
                }
                field(Difference; Rec.Difference)
                {
                    Editable = false;
                }
                field(FirstAdviceNo; Rec."First Advice No.")
                {
                    Editable = false;
                }
                field(NoOfAdviceNo; Rec."No Of. Advice No")
                {
                    Editable = false;
                }
                field(VendorNo; Rec."Vendor No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(DeleteMarkedLines)
            {
                Caption = 'Delete Marked Lines';
                ToolTip = 'Executes the Delete Marked Lines action.';
                Image = DeleteRow;
                trigger OnAction()
                var
                    BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
                    BETFNCurrencyPlanMgt: Codeunit "BET FN Currency Plan Mgt";
                begin
                    CurrPage.SetSelectionFilter(BETFNCurrencyPlanLine);
                    Clear(BETFNCurrencyPlanMgt);
                    BETFNCurrencyPlanMgt.DeleteCurrencyPlanLines(BETFNCurrencyPlanLine);
                end;
            }
        }
    }
}

