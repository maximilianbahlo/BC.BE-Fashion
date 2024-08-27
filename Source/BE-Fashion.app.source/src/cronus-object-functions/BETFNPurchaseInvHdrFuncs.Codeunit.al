/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232551 "BET FN Purchase Inv Hdr Funcs"
{


    /// <summary>
    /// OnAfterDelete_FN.
    /// </summary>
    /// <param name="PurchInvHeader_PT">VAR Record "Purch. Inv. Header".</param>
    /// <param name="RunTrigger_P">Boolean.</param>
    procedure OnAfterDelete_FN(var PurchInvHeader_PT: Record "Purch. Inv. Header"; RunTrigger_P: Boolean)
    var
        FashionConsigInvEntry_LT: Record "BET FN Consignment Invoice Ent";
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB122 OnDelete().
        // beterna USC 04.05.2017 (#901)
        if PurchInvHeader_PT."BET FN Purchase Type" = PurchInvHeader_PT."BET FN Purchase Type"::"Consigned Goods" then begin
            FashionConsigInvEntry_LT.Reset();
            FashionConsigInvEntry_LT.SetRange("Document Type", FashionConsigInvEntry_LT."Document Type"::Invoice);
            FashionConsigInvEntry_LT.SetRange("Document No.", PurchInvHeader_PT."Pre-Assigned No.");
            if not FashionConsigInvEntry_LT.IsEmpty() then
                FashionConsigInvEntry_LT.DeleteAll();
        end;

        PurchInvHeader_PT.Modify();

    end;
}

