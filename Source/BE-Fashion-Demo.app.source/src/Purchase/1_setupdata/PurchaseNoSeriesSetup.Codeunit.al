namespace BeTerna.Fashion.Demo.Purchase;

using Microsoft.Purchases.Setup;

codeunit 5240939 "Purchase No. Series Setup"
{
    Access = Internal;
    Permissions =
                    tabledata "Purchases & Payables Setup" = m;

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";

    trigger OnRun()

    begin
        PurchasesAndPayablesNoSeries();
    end;

    local procedure PurchasesAndPayablesNoSeries()

    begin
        PurchasesPayablesSetup.Validate("Order Nos.", 'P-ORD');
        PurchasesPayablesSetup.Validate("Price List Nos.", 'P-PL');
        PurchasesPayablesSetup.Validate("Posted Receipt Nos.", 'P-RCPT');
        PurchasesPayablesSetup.Validate("Invoice Nos.", 'P-INV');
        PurchasesPayablesSetup.Validate("Posted Invoice Nos.", 'P-INV+');
        PurchasesPayablesSetup.Validate("Vendor Nos.", 'KRED');

        PurchasesPayablesSetup.Modify();
    end;
}