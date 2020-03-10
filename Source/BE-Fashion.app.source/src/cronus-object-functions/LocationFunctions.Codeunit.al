codeunit 5138712 "Location Functions"
{
    // beterna KWE 26.07.2019 - angelegt
    // beterna KWE 16.08.2019 - Fkt. "WebshopCallUpdateLocationFromLocation" aus CODCOD5407827 übernommen
    //                        - Fkt. "OnAfterDelete_FN" angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure ValidateShortcutDimCode_FN(var Location_PT: Record Location; FieldNumber_P: Integer; var ShortcutDimCode_P: Code[20])
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14
        // BEDAV THK 27.03.14
        DimMgt_LC.ValidateDimValueCode(FieldNumber_P, ShortcutDimCode_P);
        DimMgt_LC.SaveDefaultDim(Database::Location, Location_PT.Code, FieldNumber_P, ShortcutDimCode_P);
        Location_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CheckPostingNotAllowed(LocationCode_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14

        if not Location_LT.Get(LocationCode_P) then
            exit;

        Location_LT.TestField("Posting not allowed", false);
    end;

    [Scope('OnPrem')]
    procedure CheckCompanyLocation(Location_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14
        // Buchung nur für Lagerorte in dennen der gleiche Mandant wie der aktuell ausgewählte oder LEER (für IC Lagerorte) enhalten ist
        if Location_P = '' then
            exit;

        Location_LT.Get(Location_P);
        if Location_LT."Attached to Company" <> '' then
            Location_LT.TestField("Attached to Company", CompanyName());
    end;

    [Scope('OnPrem')]
    procedure CheckValueEntryWithoutCostAmount(ValueEntry_PT: Record "Value Entry")
    var
        Location_LT: Record Location;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemNo_L: Code[20];
        UnitCostZeroErr: Label 'Unit Cost for Item %1, Variant Code %2 ((%4 - %5 - %6 - %7) , Location Code %3 is Zero.', Comment = '%1 %2 %3 %4 %5 %6 %7';
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB14
        // BEDAV FL 20.04.16.
        // Kennzeichen je Lagerort
        // nur für den Notfall im Rahmen z. Bsp. des Go-Live um auch einmal im Ausnahmefall eine Buchung ohne Einstandspreis buchen zu können

        if ValueEntry_PT."Item Ledger Entry Quantity" <= 0 then
            exit;

        if ValueEntry_PT."Cost Amount (Actual)" + ValueEntry_PT."Cost Amount (Expected)" <> 0 then
            exit;

        if not Location_LT.Get(ValueEntry_PT."Location Code") then
            exit;

        if Location_LT."No Check Unit Cost necessary" then
            exit;

        // beterna USC 21.06.17 Prüfung Einstandspreis Umlagerung (#922)...
        if ValueEntry_PT."Item Ledger Entry Type" = ValueEntry_PT."Item Ledger Entry Type"::Transfer then
            exit;
        // ...beterna USC 21.06.17

        if not Item_LT.Get(ValueEntry_PT."Item No.") then
            Clear(Item_LT);

        // Fashion beterna SFI 11.06.18...
        if Item_LT."No Check Unit Cost necessary" then
            exit;
        // ... Fashion beterna SFI 11.06.18

        if not ItemVariant_LT.Get(ValueEntry_PT."Item No.", ValueEntry_PT."Variant Code") then
            Clear(ItemVariant_LT);
        ItemVariant_LT.CalcFields("Colour Description");

        if Item_LT."No. 2" <> '' then
            ItemNo_L := Item_LT."No. 2"
        else
            ItemNo_L := ValueEntry_PT."Item No.";

        Error(UnitCostZeroErr, ItemNo_L,
                        ValueEntry_PT."Variant Code",
                        ValueEntry_PT."Location Code",
                        ValueEntry_PT.Colour,
                        ItemVariant_LT."Colour Description",
                        ValueEntry_PT."Size Run",
                        ValueEntry_PT.Size);
    end;

    [Scope('OnPrem')]
    procedure WebshopCallUpdateLocationFromLocation(var Rec: Record Location; var xRec: Record Location)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus COD5407827.
        // beterna OST 12.01.18
        if Rec.IsTemporary() then
            exit;

        WebshopMgt_LC.CallUpdateLocationFromLocation(Rec, xRec, '');   // Fashion BE.Commerce
    end;

    [Scope('OnPrem')]
    procedure DeleteNOSCorrectionFactors(var Location_PT: Record Location)
    var
        NOSCorrectionFactor_LT: Record "NOS Correction Factor";
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB14 OnDelete().
        // NOS: Delete NOS Correction Factors
        with Location_PT do begin
            NOSCorrectionFactor_LT.Reset();
            NOSCorrectionFactor_LT.SetRange("Location Code", Code);
            NOSCorrectionFactor_LT.DeleteAll();
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteReplenishmentLocations(var Location_PT: Record Location)
    var
        ReplenishmentLocations_LT: Record "Replenishment Locations";
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB14 OnDelete().
        // NOS: Delete Replenishment Locations
        with Location_PT do begin
            ReplenishmentLocations_LT.Reset();
            ReplenishmentLocations_LT.SetRange("Location Code", Code);
            ReplenishmentLocations_LT.DeleteAll(true);
        end;
    end;
}

