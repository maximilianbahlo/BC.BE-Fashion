/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407549 "BET FN WS Availability Mgt"
{
    // Fashion [be-commerce]
    // BEDAV BC CW 11.05.15 WebshopChannel durchweg auf Code20


    trigger OnRun()
    begin
        CalcWebshopAvailability(true);
    end;

    [Scope('OnPrem')]
    procedure CalcWebshopAvailability(CalcFromNAS_P: Boolean)
    var
        Item_LT: Record Item;
        WebshopAvailability_LT: Record "BET FN WS Availability";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateAvailabilityTxt: Label 'Calculate Availability for E-Commerce';
    begin

        if CalcFromNAS_P then begin  // Wenn Tags über Bestands / Verfügbarkeitsbrechnungen erfolgen, dann werden diese mit alt und neuer Menge behalten und dem Webshop kommunziert, das sich was geändert hat.
            WebshopAvailability_LT.Reset();
            if not WebshopAvailability_LT.IsEmpty() then
                WebshopAvailability_LT.DeleteAll();
        end;

        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        if Item_LT.FindSet() then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(Item_LT.Count(), CalculateAvailabilityTxt);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                CalcSingleWebshopItemAvailability(Item_LT, false, CalcFromNAS_P, '');
            until Item_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure CalcSingleWebshopItemAvailability(Item_PT: Record Item; CalcSingleItem_P: Boolean; CalcFromNAS_P: Boolean; VariantCode_P: Code[10])
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        TempWebshopAvailability_LTT: Record "BET FN WS Availability" temporary;
        WebshopAvailability_LT: Record "BET FN WS Availability";
    begin
        if not Item_PT."BET FN WS Item" then
            exit;

        TempWebshopAvailability_LTT.Reset();
        TempWebshopAvailability_LTT.DeleteAll();

        if CalcSingleItem_P and CalcFromNAS_P then begin
            WebshopAvailability_LT.Reset();
            WebshopAvailability_LT.SetRange("Item No.", Item_PT."No.");
            if not WebshopAvailability_LT.IsEmpty() then
                WebshopAvailability_LT.DeleteAll();
        end;

        // Lagerortgruppe
        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter("Location Group Webshop", '<>%1', '');
        if WebshopChannel_LT.FindSet() then
            repeat
                CalcPerWebshopChannel(WebshopChannel_LT.Code, WebshopChannel_LT."Location Group Webshop", Item_PT, VariantCode_P, TempWebshopAvailability_LTT, CalcFromNAS_P);
            until WebshopChannel_LT.Next() = 0;

        // Filialgruppe
        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter(WebshopChannel_LT."Loc. Group Branch Inventory", '<>%1', '');
        if WebshopChannel_LT.FindSet() then
            repeat
                CalcPerWebshopChannel(WebshopChannel_LT.Code, WebshopChannel_LT."Loc. Group Branch Inventory", Item_PT, VariantCode_P, TempWebshopAvailability_LTT, CalcFromNAS_P);
            until WebshopChannel_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CalcPerWebshopChannel(WebshopChannelCode_P: Code[20]; LocationGroupCode_P: Code[10]; Item_PT: Record Item; VariantCode_P: Code[10]; var WebshopAvailability_PTT: Record "BET FN WS Availability" temporary; CalcFromNAS_P: Boolean)
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        LocationGroup_LT: Record "BET FN Location Group";
        Location_LT: Record Location;
        ItemVariant_LT: Record "Item Variant";
        WebshopAvailability_LT: Record "BET FN WS Availability";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        LocationFilter_L: Text[1024];
        Quantity_L: Decimal;
        QuantityChanged_L: Boolean;
    begin
        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetCurrentKey("Item No.", "Variant Code", "Webshop Channel Code");
        WebshopItemSelection_LT.SetRange("Item No.", Item_PT."No.");
        WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannelCode_P);
        WebshopItemSelection_LT.SetRange("Source Type", Database::"Item Variant");
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        WebshopItemSelection_LT.SetFilter("First Released Date", '<>%1', 0D);
        if VariantCode_P <> '' then
            WebshopItemSelection_LT.SetRange("Variant Code", VariantCode_P);

        if WebshopItemSelection_LT.FindSet() then begin

            LocationGroup_LT.Get(LocationGroupCode_P);
            Clear(LocationFilter_L);
            LocationFilter_L := LocationGroup_LT.GetLocationFilter(LocationGroup_LT.Code, CompanyName());

            repeat
                // für alle Lagerorte der Groupe
                Location_LT.Reset();
                Location_LT.SetFilter(Code, LocationFilter_L);
                if Location_LT.FindSet() then
                    repeat

                        // Pro Lageort-Artikel-Variante die Verfügbarkeit berechnen, damit diese nicht doppelt berechnet werden muss
                        if not WebshopAvailability_PTT.Get('',                                        // egal welcher Webshopchannel
                                                           WebshopItemSelection_LT."Item No.",
                                                           WebshopItemSelection_LT."Variant Code",
                                                           '',                                        // egal welche Lagerortgruppe
                                                           Location_LT.Code)
                        then begin

                            ItemVariant_LT.Get(WebshopItemSelection_LT."Item No.", WebshopItemSelection_LT."Variant Code");
                            WebshopAvailability_PTT.Init();
                            WebshopAvailability_PTT."Webshop Channel Code" := '';
                            WebshopAvailability_PTT."Item No." := WebshopItemSelection_LT."Item No.";
                            WebshopAvailability_PTT."Item Variant" := WebshopItemSelection_LT."Variant Code";
                            WebshopAvailability_PTT."Location Group" := '';
                            WebshopAvailability_PTT."Location Code" := Location_LT.Code;
                            Quantity_L := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_LT, WorkDate(), Location_LT.Code);

                            // negative verfügbarkeiten an Shop melden, wenn nicht gewünscht, dann wieder einkommentieren
                            /*
                            // wenn 2 Läger vorhanden und 1. Lager + 10 und 2. Lager - 5 würde aktuell 10 Teile Verfügbar anzeigen!
                            IF Quantity_L < 0 THEN
                              Quantity_L := 0;    ^
                            */

                            WebshopAvailability_PTT.Quantity := Quantity_L;
                            WebshopAvailability_PTT.Insert();
                        end;

                        // Nur Datensatz schreiben,wenn Verfügbarkeit > 0! -->derzeit deaktiviert
                        if not WebshopAvailability_LT.Get(WebshopChannelCode_P,
                                                          WebshopItemSelection_LT."Item No.",
                                                          WebshopItemSelection_LT."Variant Code",
                                                          LocationGroup_LT.Code,
                                                          Location_LT.Code)
                        // and (WebshopDailySalesPrice_LTT."Current Unit Price" > 0)
                        then begin
                            WebshopAvailability_LT.Init();
                            WebshopAvailability_LT."Webshop Channel Code" := WebshopItemSelection_LT."Webshop Channel Code";
                            WebshopAvailability_LT."Item No." := WebshopItemSelection_LT."Item No.";
                            WebshopAvailability_LT."Item No. 2" := WebshopItemSelection_LT."Item No. 2";
                            WebshopAvailability_LT."Item Variant" := WebshopItemSelection_LT."Variant Code";
                            WebshopAvailability_LT."Location Group" := LocationGroup_LT.Code;
                            WebshopAvailability_LT."Location Code" := Location_LT.Code;
                            WebshopAvailability_LT."Old Quantity" := WebshopAvailability_PTT.Quantity;    // im init OK
                            WebshopAvailability_LT.Quantity := WebshopAvailability_PTT.Quantity;
                            WebshopAvailability_LT."Size Run" := WebshopItemSelection_LT."Size Run";
                            WebshopAvailability_LT.Size := WebshopItemSelection_LT.Size;
                            WebshopAvailability_LT.Colour := WebshopItemSelection_LT.Colour;
                            WebshopAvailability_LT."Calculate Date" := WorkDate();
                            WebshopAvailability_LT."Calculate Time" := Time();
                            WebshopAvailability_LT.Insert();
                        end else begin
                            // Nur Datensatz schreiben,wenn Verfügbarkeit > 0! -->derzeit deaktiviert
                            // if (TempWebshopAvailability_LTT.Quantity > 0 ) then begin  // enn Menge 4 war, und nach der Berechnung 0, muss die 0 Tagsüber eingetragen werden, damit die Änderung dem Shop mitgeteilt werden kann!
                            WebshopAvailability_LT."Calculate Date" := WorkDate();
                            WebshopAvailability_LT."Calculate Time" := Time();
                            WebshopAvailability_LT."Old Quantity" := WebshopAvailability_LT.Quantity; // Alte Menge merken
                            WebshopAvailability_LT.Quantity := WebshopAvailability_PTT.Quantity;
                            WebshopAvailability_LT.Modify();
                            // end;
                        end;

                    until Location_LT.Next() = 0;
                if WebshopAvailability_LT.Quantity <> WebshopAvailability_LT."Old Quantity" then
                    QuantityChanged_L := true;

            until WebshopItemSelection_LT.Next() = 0;
        end;

        // Da der Webshopkanal drüber liegt und über deren zugeordneten Läger geht, reicht das Update hier aus!
        // Shop informieren, ob der Bestand sich geändert hat, aber nur wenn die Berechnung nicht vom NAS kommt!Da sonst zu viele Pings an den Shop gehen. ...
        // Auslösung der Berechnung außerhalb des NAS vom Auftrag, UA, Bestellung, da sich dann auch die Verfügbarkeit geändert haben kann und der Shop auch darbüber informiert werden muss
        // Nur aktiv, wenn Änderung manuell ausgelöst wird, aktuell nicht!
        if (not CalcFromNAS_P) and (QuantityChanged_L) then begin
            Clear(WebshopMgt_LC);
            WebshopMgt_LC.SetUpdateStockFromDocument(WebshopAvailability_LT);
        end;

    end;

    [Scope('OnPrem')]
    procedure IsLoctionWebshopChannelRelevant(Location_P: Code[10]; WebshopChannel_P: Code[20]): Boolean
    var
        Location_LT: Record Location;
        WebshopChannel_LT: Record "BET FN WS Channel";
        LocationGroup_LT: Record "BET FN Location Group";
        LocationFilter_L: Text;
        IsRelevant_L: Boolean;
    begin
        // Prüfung ob Berechnung des Bestandes auch Webshopreleavant ist!
        if not Location_LT.Get(Location_P) then
            exit(false);

        WebshopChannel_LT.Reset();
        if WebshopChannel_P <> '' then
            WebshopChannel_LT.SetRange(Code, WebshopChannel_P);

        WebshopChannel_LT.SetFilter("Location Group Webshop", '<>%1', '');
        if WebshopChannel_LT.IsEmpty() then
            exit(false);

        Clear(IsRelevant_L);
        WebshopChannel_LT.FindSet();
        repeat
            LocationGroup_LT.Get(WebshopChannel_LT."Location Group Webshop");
            LocationFilter_L := LocationGroup_LT.GetLocationFilter(LocationGroup_LT.Code, CompanyName());

            Location_LT.Reset();
            Location_LT.SetFilter(Code, LocationFilter_L);
            if Location_LT.FindSet() then
                repeat
                    if Location_P = Location_LT.Code then
                        IsRelevant_L := true;
                until (Location_LT.Next() = 0) or (IsRelevant_L);
        until (WebshopChannel_LT.Next() = 0) or (IsRelevant_L);

        exit(IsRelevant_L);
    end;

    [Scope('OnPrem')]
    procedure UpdateWebshopAvailability(SalesLine_PT: Record "Sales Line")
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        Item_LT: Record Item;
        WebshopAvailability_LT: Record "BET FN WS Availability";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // Prüfen von Auftrag, BE, UA ob die Variante für den Shop releavant ist, da sich eine Verfügbarkeit geändert haben könnte
        if not ((SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Order)
                and (SalesLine_PT.Type = SalesLine_PT.Type::Item)
                and (SalesLine_PT."Variant Code" <> '')) then
            exit;

        if SalesLine_PT."Location Code" = '' then
            exit;

        Item_LT.Get(SalesLine_PT."No.");
        if not Item_LT."BET FN WS Item" then
            exit;

        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter("Location Group Webshop", '<>%1', '');
        if WebshopChannel_LT.IsEmpty() then
            exit;

        WebshopChannel_LT.FindSet();
        repeat
            if IsLoctionWebshopChannelRelevant(SalesLine_PT."Location Code", WebshopChannel_LT.Code) then begin
                // Ping auslösen, wenn Artikelvariant im Webshop vorhanden
                WebshopItemSelection_LT.Reset();
                WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopChannel_LT.Code);
                WebshopItemSelection_LT.SetRange("Source Type", Database::"Item Variant");
                WebshopItemSelection_LT.SetRange("Source Code 1", SalesLine_PT."No.");
                WebshopItemSelection_LT.SetRange("Source Code 2", SalesLine_PT."Variant Code");
                WebshopItemSelection_LT.SetFilter("First Released Date", '>%1', 0D);
                if not WebshopItemSelection_LT.IsEmpty() then
                    if WebshopAvailability_LT.Get(WebshopChannel_LT.Code, SalesLine_PT."No.", SalesLine_PT."Variant Code") then begin
                        Clear(WebshopMgt_LC);
                        WebshopMgt_LC.SetUpdateStockFromDocument(WebshopAvailability_LT);
                    end;
            end;
        until WebshopChannel_LT.Next() = 0;
    end;
}

