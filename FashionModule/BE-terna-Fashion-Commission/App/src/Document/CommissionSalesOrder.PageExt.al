namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;

pageextension 5595066 CommissionSalesOrder extends "Sales Order"
{
    actions
    {
        addlast("F&unctions")
        {
            action(BETFNUpdateCommission)
            {
                Caption = 'Update Commission';
                ToolTip = 'Create new Commission lines. Existing Lines would be deleted.';
                Image = RefreshLines;
                ApplicationArea = All;
                trigger OnAction()
                var
                    SalesHeaderFunctions: Codeunit CommSalesHeaderFunctions;
                begin
                    SalesHeaderFunctions.UpdateCommissionFromSalesOrder(Rec, true);
                end;
            }
        }
    }
}
