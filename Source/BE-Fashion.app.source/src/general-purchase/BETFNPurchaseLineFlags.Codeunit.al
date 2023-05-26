/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
codeunit 5232637 "BET FN Purchase Line Flags"
{
    // Single Instance 
    // 
    // beterna SKe 27.01.2020 - erstellt.

    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    procedure SetWhseAllowOvership(WhseAllowOvership_P: Boolean)
    begin
        // replaces WareHouseAllowOvership_FN()
        WhseAllowOvership_G := WhseAllowOvership_P;
    end;

    procedure GetWhseAllowOvership(): Boolean
    begin
        exit(WhseAllowOvership_G);
    end;

    procedure SetFashNoPriceActualizing(FashNoPriceActualizing_P: Boolean)
    begin
        // replaces NonPriceActualization_FN()
        FashNoPriceActualizing_G := FashNoPriceActualizing_P;
    end;

    procedure GetFashNoPriceActualizing(): Boolean
    begin
        exit(FashNoPriceActualizing_G);
    end;

    procedure SetFashionWHAllowChangeQty(FashionWHAllowChangeQty_P: Boolean)
    begin
        // replaces WareHouseAllowChangeQty_FN
        FashionWHAllowChangeQty_G := FashionWHAllowChangeQty_P;
    end;

    procedure GetFashionWHAllowChangeQty(): Boolean
    begin
        exit(FashionWHAllowChangeQty_G);
    end;

    procedure SetSupressQuantityValidationCheck(SupressQuatityValidationCheck_P: Boolean)
    begin
        FashionSuprQuantityValidationCheck_G := SupressQuatityValidationCheck_P;
    end;

    procedure GetSupressQuantityValidationCheck(): Boolean
    begin
        exit(FashionSuprQuantityValidationCheck_G)
    end;

    var
        WhseAllowOvership_G: Boolean;
        FashNoPriceActualizing_G: Boolean;
        FashionWHAllowChangeQty_G: Boolean;
        FashionSuprQuantityValidationCheck_G: Boolean;
}
