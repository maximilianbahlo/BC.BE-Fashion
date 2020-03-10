codeunit 5138671 "Sales-Quote to Order Functions"
{
    // beterna SKe 22.05.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SalesQuoteToOrderYesNo_FN(var SalesHeader_PT: Record "Sales Header"; var IsHandled_P: Boolean)
    var
        SalesHeader2_LT: Record "Sales Header";
        SalesQuoteToOrder_LC: Codeunit "Sales-Quote to Order";
        OfficeMgt_LC: Codeunit "Office Management";
        FashionSalesOrder_LP: Page "Sales Order";
        OpenPage_L: Boolean;
        ConfirmConvertToOrderQst: Label 'Do you want to convert the quote to an order?';
        OpenNewInvoiceQst: Label 'The quote has been converted to order %1. Do you want to open the new order?', Comment = '%1 = No. of the new sales order document.';
    begin
        // beterna SKe 22.05.2019
        // Ersetzt COD83 "Sales-Quote to Order (Yes/No)" - Aufruf mit Fashion Sales Order
        IsHandled_P := true;

        with SalesHeader_PT do begin
            TestField("Document Type", "Document Type"::Quote);
            if GuiAllowed() then
                if not Confirm(ConfirmConvertToOrderQst, false) then
                    exit;

            if CheckCustomerCreated(true) then
                Get("Document Type"::Quote, "No.")
            else
                exit;

            SalesQuoteToOrder_LC.Run(SalesHeader_PT);
            SalesQuoteToOrder_LC.GetSalesOrderHeader(SalesHeader2_LT);
            Commit();

            if GuiAllowed() then
                if OfficeMgt_LC.AttachAvailable() then
                    OpenPage_L := true
                else
                    OpenPage_L := Confirm(StrSubstNo(OpenNewInvoiceQst, SalesHeader2_LT."No."), true);
            if OpenPage_L then begin
                Clear(FashionSalesOrder_LP);
                FashionSalesOrder_LP.CheckNotificationsOnce();
                SalesHeader2_LT.SetRecFilter();
                FashionSalesOrder_LP.SetTableView(SalesHeader2_LT);
                FashionSalesOrder_LP.Run();
            end;
        end;
    end;
}

