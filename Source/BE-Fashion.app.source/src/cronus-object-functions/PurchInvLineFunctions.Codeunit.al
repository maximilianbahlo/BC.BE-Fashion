codeunit 5232552 "Purch. Inv. Line Functions"
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure ValidateVendorItemNo_FN(var PurchInvLine_PT: Record "Purch. Inv. Line"; var xPurchInvLine_PT: Record "Purch. Inv. Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB123
        with PurchInvLine_PT do
            "Vendor Item No." := UpperCase("Vendor Item No.");
    end;
}

