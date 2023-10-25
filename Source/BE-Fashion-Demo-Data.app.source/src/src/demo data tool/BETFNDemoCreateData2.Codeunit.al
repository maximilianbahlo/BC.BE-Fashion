codeunit 50501 "BET FN Demo Create Data 2"
{

    trigger OnRun()
    begin
        CreateFNDemoData(true);
    end;

    local procedure CreateFNDemoData(CheckStatus: Boolean)
    var
        Dialog: Dialog;
        CreateFNDemoData_Lbl: label 'Creating BE-terna Fashion Demo Data...';
    begin
        if not CheckStatus then
            exit;

        Dialog.Open(CreateFNDemoData_Lbl);

        Codeunit.Run(Codeunit::"BET FN Create Fashion Data");

        Codeunit.Run(Codeunit::"BET FN Create Unit of Measure");

        Codeunit.Run(Codeunit::"BET FN Create Fashion NoSeries");

        Codeunit.Run(Codeunit::"BET FN Create Cust. Price Gr.");

        Codeunit.Run(Codeunit::"BET FN Create Order Type");

        Codeunit.Run(Codeunit::"BET FN Create Posting");

        Codeunit.Run(Codeunit::"BET FN Create Location");

        Codeunit.Run(Codeunit::"BET FN Create Report Setup");

        Codeunit.Run(Codeunit::"BET FN Create Size");

        Codeunit.Run(Codeunit::"BET FN Create Colour");

        Codeunit.Run(Codeunit::"BET FN Create Brand");

        Codeunit.Run(Codeunit::"BET FN Create Season");

        Codeunit.Run(Codeunit::"BET FN Create Division");

        Codeunit.Run(Codeunit::"BET FN Create Main Waregroup");

        Codeunit.Run(Codeunit::"BET FN Create Item Category");

        Codeunit.Run(Codeunit::"BET FN Create Price Class Rng");

        Codeunit.Run(Codeunit::"BET FN Create Rounded Price");

        Codeunit.Run(Codeunit::"BET FN Create Sales Bonus");

        Codeunit.Run(Codeunit::"BET FN Create Label Type");

        Codeunit.Run(Codeunit::"BET FN Create Fashion Dim");

        Codeunit.Run(Codeunit::"BET FN Create Branch Ranking");

        Codeunit.Run(Codeunit::"BET FN Create Deficiency");

        Codeunit.Run(Codeunit::"BET FN Create Commission");

        Codeunit.Run(Codeunit::"BET FN Create Cancel Reason");

        Codeunit.Run(Codeunit::"BET FN Create Fashion Document");

        Codeunit.Run(Codeunit::"BET FN Create Country/Region");

        Codeunit.Run(Codeunit::"BET FN Create Shipment Method");

        Codeunit.Run(Codeunit::"BET FN Create SalesPn/Purch");

        Codeunit.Run(Codeunit::"BET FN Create Vendor");

        Codeunit.Run(Codeunit::"BET FN Create Vendor Colour");

        Codeunit.Run(Codeunit::"BET FN Create Agencies Assg");

        Codeunit.Run(Codeunit::"BET FN Create Factories Assg");

        Codeunit.Run(Codeunit::"BET FN Create Cust Block Rsn");

        Codeunit.Run(Codeunit::"BET FN Create EDI Partner");

        Codeunit.Run(Codeunit::"BET FN Create EDI Error Code");

        Codeunit.Run(Codeunit::"BET FN Create Customer");

        Codeunit.Run(Codeunit::"BET FN Create Suppl. Condition");

        Codeunit.Run(Codeunit::"BET FN Create Fashion Item");

        Codeunit.Run(Codeunit::"BET FN Create Item Variant");

        Codeunit.Run(Codeunit::"BET FN Crt Vend Colour Assign");

        Codeunit.Run(Codeunit::"BET FN Create Vendor Oversize");

        Codeunit.Run(Codeunit::"BET FN Create Season Colour");

        Codeunit.Run(Codeunit::"BET FN Create Shipping Unit");

        Codeunit.Run(Codeunit::"BET FN Create Shipping Cost");

        Codeunit.Run(Codeunit::"BET FN Create GLN");

        Codeunit.Run(Codeunit::"BET FN Create EAN");

        Dialog.Close();
    end;
}
