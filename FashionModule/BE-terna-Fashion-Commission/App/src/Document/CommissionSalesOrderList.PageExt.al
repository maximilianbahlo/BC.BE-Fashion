namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;

pageextension 5595065 CommissionSalesOrderList extends "Sales Order List"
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
                    SalesHeader: Record "Sales Header";
                    SalesHeaderFunctions: Codeunit CommSalesHeaderFunctions;
                begin
                    CurrPage.SetSelectionFilter(SalesHeader);
                    SalesHeaderFunctions.UpdateCommissionFromSalesOrderList(SalesHeader, true);
                end;
            }
        }
    }
}
