codeunit 5232551 "Purch. Inv. Header Functions"
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnAfterDelete_FN(var PurchInvHeader_PT: Record "Purch. Inv. Header"; RunTrigger_P: Boolean)
    var
        PurchInvHeaderExtended_LT: Record "Purch. Inv. Header Extended";
        FashionConsigInvEntry_LT: Record "Consignment Invoice Entry";
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB122 OnDelete().
        // beterna USC 04.05.2017 (#901)
        with PurchInvHeader_PT do begin
            if not PurchInvHeader_PT.IsTemporary() then
                PurchInvHeaderExtended_LT.DeletePurchInvHeaderExtFromPurchInvHeader(PurchInvHeader_PT);

            if "Purchase Type" = "Purchase Type"::"Consigned Goods" then begin
                FashionConsigInvEntry_LT.Reset();
                FashionConsigInvEntry_LT.SetRange("Document Type", FashionConsigInvEntry_LT."Document Type"::Invoice);
                FashionConsigInvEntry_LT.SetRange("Document No.", "Pre-Assigned No.");
                if not FashionConsigInvEntry_LT.IsEmpty() then
                    FashionConsigInvEntry_LT.DeleteAll();
            end;

            Modify();
        end;
    end;
}

