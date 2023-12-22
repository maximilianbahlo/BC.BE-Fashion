/// <summary>
/// [restacking]
/// </summary>
codeunit 5594111 "BET FN Restacking Mgt."
{


    var
        ChangeNotAllowed_Err: Label 'You can not change %1 %2 because %3 is present.', Comment = '%1 = RestackingInboundQuantity_PT.TableCaption; %2 = RestackingInboundQuantity_PT.GetPosition; %3 = RestackingScanRequest_LT.TableCaption';
        StatusNotPrepared_Err: Label 'Status not prepared or colour per Location calculated!';

    procedure GetItemColours(var RestackingHeader_PT: Record "BET FN Restacking Header")
    var
        ColourAssigned_LT: Record "BET FN Colours Assigned";
        KeepInStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        RestackingItemColour_LT: Record "BET FN Restacking Item Colour";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PullBackGetItem_LR: Report "BET FN Pull Back Get Item";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        AllowItemsWithKeepInStock_L: Boolean;
        AllowItemsWithNOS_L: Boolean;
        CanceledByUser_Err: Label 'Canceled by User!';
        DeleteExistingValues_Qst: Label 'Item Colours assigned. Would you like to delete the existing values?';
        GetItemColours_Lbl: Label 'Get Item Colours';
        GetItemColoursForDoc_Qst: Label 'Would you like to get item colours for the document?';
        InsertFilter_Err: Label 'Please insert a filter!';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        SeasonFilter_L: Text;
    begin
        RestackingHeader_PT."Keep in Stock Qty. Date" := WorkDate();
        if not (RestackingHeader_PT.Status in [RestackingHeader_PT.Status::Open, RestackingHeader_PT.Status::Prepared]) then
            Error(StatusNotOpenOrPrepared_Err);

        RestackingItemColour_LT.Reset();
        RestackingItemColour_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not RestackingItemColour_LT.IsEmpty() then
            if not ConfirmManagement.GetResponse(GetItemColoursForDoc_Qst, false) then
                exit;

        Item_LT.SetFilter("BET FN Colour Filter", '*');
        PullBackGetItem_LR.SetTableView(Item_LT);
        PullBackGetItem_LR.RunModal();
        if not PullBackGetItem_LR.GetItemFilter(Item_LT) then
            Error(CanceledByUser_Err);
        if Item_LT.GetFilters = '' then
            Error(InsertFilter_Err);

        AllowItemsWithNOS_L := PullBackGetItem_LR.AllowItemsWithNOS();
        AllowItemsWithKeepInStock_L := PullBackGetItem_LR.AllowItemsWithKeepInStock();

        SeasonFilter_L := Item_LT.GetFilter("BET FN Season Filter");
        Item_LT.SetRange("BET FN Season");

        RestackingItemColour_LT.Reset();
        RestackingItemColour_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not RestackingItemColour_LT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                Error(CanceledByUser_Err);
            RestackingItemColour_LT.DeleteAll(true);
        end;

        Dialog_LC.OpenDialog(Item_LT.Count(), GetItemColours_Lbl);
        Item_LT.SetRange(Blocked, false);
        if Item_LT.FindSet() then
            repeat
                if not Item_LT."BET FN NOS" or
                      AllowItemsWithNOS_L
                then begin
                    // keine NOS Artikel
                    ColourAssigned_LT.Reset();
                    ColourAssigned_LT.SetRange("Item No.", Item_LT."No.");
                    if Item_LT.GetFilter("BET FN Colour Filter") <> '' then
                        ColourAssigned_LT.SetFilter("Colour Code", Item_LT.GetFilter("BET FN Colour Filter"));
                    if ColourAssigned_LT.FindSet() then
                        repeat
                            // Artikel(Farbe) ohne Sollbestände NACH Datum X
                            KeepInStockQuantities_LT.Reset();
                            KeepInStockQuantities_LT.SetCurrentKey("Item No.", Colour, "Location Code");
                            KeepInStockQuantities_LT.SetRange("Item No.", ColourAssigned_LT."Item No.");
                            KeepInStockQuantities_LT.SetRange(Colour, ColourAssigned_LT."Colour Code");
                            // Startdatum nicht filtern, weil auch zukünftige Sollmengen als Ausschlußkriterium wirken sollen
                            KeepInStockQuantities_LT.SetFilter("Ending Date", '>=%1|%2', RestackingHeader_PT."Keep in Stock Qty. Date", 0D);
                            KeepInStockQuantities_LT.SetFilter("Keep in Stock Quantity", '>%1', 0);
                            if KeepInStockQuantities_LT.IsEmpty() or
                                  AllowItemsWithKeepInStock_L
                            then begin
                                ItemVariant_LT.Reset();
                                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                                ItemVariant_LT.SetRange("Item No.", ColourAssigned_LT."Item No.");
                                ItemVariant_LT.SetRange("BET FN Colour", ColourAssigned_LT."Colour Code");
                                if not ItemVariant_LT.IsEmpty() then begin
                                    RestackingItemColour_LT.Init();
                                    RestackingItemColour_LT."Document No." := RestackingHeader_PT."No.";
                                    RestackingItemColour_LT.Validate("Item No.", ColourAssigned_LT."Item No.");
                                    RestackingItemColour_LT.Validate(Colour, ColourAssigned_LT."Colour Code");
                                    RestackingItemColour_LT.Insert(true);
                                end;
                            end;

                        until ColourAssigned_LT.Next() = 0;
                end;
                Dialog_LC.UpdateDialog(0);
            until Item_LT.Next() = 0;

        Dialog_LC.CloseDialog();

        RestackingHeader_PT.Get(RestackingHeader_PT."No.");
        SetStatus(RestackingHeader_PT);
        RestackingHeader_PT."Item Colour Filtertext" := CopyStr(Item_LT.GetFilters, 1, MaxStrLen(RestackingHeader_PT."Item Colour Filtertext"));
        RestackingHeader_PT.Modify();

    end;

    procedure GetFromLocations(var RestackingHeader_PT: Record "BET FN Restacking Header"; GetLocationGroupFilterByList_P: Boolean)
    var
        LocationGroup_LT: Record "BET FN Location Group";
        FromLocation_LT: Record "BET FN Restacking From-Loc.";
        Location_LT: Record Location;
        PullBackGetLocations_LR: Report "BET FN Pull Back Get Locations";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        CanceledByUser_Err: Label 'Canceled by User!';
        DeleteExistingValues_Qst: Label 'From-Locations are assigned. Would you like to delete the existing values?';
        GetFromLocations_Lbl: Label 'Get From-Locations';
        GetFromLocationsForDoc_Qst: Label 'Would you like to get from-locations for the document?';
        InsertLocationFilter_Err: Label 'Please insert a location filter or location group!';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        LocationFilter_L: Text;
        LocationGroupFilter_L: Text;
    begin
        // Von-Lagerorte holen
        if not (RestackingHeader_PT.Status in [RestackingHeader_PT.Status::Open, RestackingHeader_PT.Status::Prepared]) then
            Error(StatusNotOpenOrPrepared_Err);

        FromLocation_LT.Reset();
        FromLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not FromLocation_LT.IsEmpty() then
            if not ConfirmManagement.GetResponse(GetFromLocationsForDoc_Qst, false) then
                exit;

        Clear(PullBackGetLocations_LR);
        Clear(Location_LT);
        Location_LT.SetRange("BET FN Active", true);
        Location_LT.SetRange(Location_LT."BET FN Posting Not Allowed", false);
        Location_LT.SetRange("BET FN Shop", true);

        PullBackGetLocations_LR.SetTableView(Location_LT);
        PullBackGetLocations_LR.RunModal();
        if not PullBackGetLocations_LR.GetLocationFilter(Location_LT) then
            Error(CanceledByUser_Err);
        PullBackGetLocations_LR.GetLocationGroupFilter(LocationGroupFilter_L);

        FromLocation_LT.Reset();
        FromLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not FromLocation_LT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                Error(CanceledByUser_Err);
            FromLocation_LT.DeleteAll(true);
        end;

        if (Location_LT.GetFilters = '') and (LocationGroupFilter_L = '') then
            Error(InsertLocationFilter_Err);

        if LocationGroupFilter_L <> '' then begin
            LocationFilter_L := LocationGroup_LT.GetLocationFilter(LocationGroupFilter_L, '');
            Location_LT.SetFilter(Code, LocationFilter_L);
        end;

        if not Location_LT.FindSet() then
            Location_LT.SetRange("BET FN Shop");

        Location_LT.FindSet();
        Dialog_LC.OpenDialog(Location_LT.Count, GetFromLocations_Lbl);
        repeat
            FromLocation_LT.Init();
            FromLocation_LT."Document No." := RestackingHeader_PT."No.";
            FromLocation_LT.Validate("From-Location Code", Location_LT.Code);
            FromLocation_LT.Insert(true);
            Dialog_LC.UpdateDialog(0);
        until Location_LT.Next() = 0;
        Dialog_LC.CloseDialog();

        RestackingHeader_PT.Get(RestackingHeader_PT."No.");
        SetStatus(RestackingHeader_PT);
        RestackingHeader_PT."From-Location Filtertext" := CopyStr(Location_LT.GetFilters, 1, MaxStrLen(RestackingHeader_PT."From-Location Filtertext"));
        RestackingHeader_PT."From-Locationgroup Filter" := LocationGroupFilter_L;
        RestackingHeader_PT.Modify();

    end;

    procedure GetToLocations(var RestackingHeader_PT: Record "BET FN Restacking Header"; GetLocationGroupFilterByList_P: Boolean)
    var
        LocationGroup_LT: Record "BET FN Location Group";
        RestackingLocation_LT: Record "BET FN Restacking To-Loc.";
        Location_LT: Record Location;
        PullBackGetLocations_LR: Report "BET FN Pull Back Get Locations";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        CanceledByUser_Err: Label 'Canceled by User!';
        DeleteExistingValues_Qst: Label 'To-Locations are assigned. Would you like to delete the existing values?';
        GetFromLocationsForDoc_Qst: Label 'Would you like to get to-locations for the document?';
        GetToLocations_Lbl: Label 'Get To-Locations';
        InsertLocationFilter_Err: Label 'Please insert a location filter or location group!';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        LocationGroupFilter_L: Text;
        LocationFilter_L: Text[1024];
    begin
        // Nach-Lagerorte holen
        if not (RestackingHeader_PT.Status in [RestackingHeader_PT.Status::Open, RestackingHeader_PT.Status::Prepared]) then
            Error(StatusNotOpenOrPrepared_Err);

        RestackingLocation_LT.Reset();
        RestackingLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not RestackingLocation_LT.IsEmpty() then
            if not ConfirmManagement.GetResponse(GetFromLocationsForDoc_Qst, false) then
                exit;

        Clear(PullBackGetLocations_LR);
        Clear(Location_LT);
        Location_LT.SetRange("BET FN Active", true);
        Location_LT.SetRange("BET FN Posting Not Allowed", false);
        Location_LT.SetRange("BET FN Shop", true);

        PullBackGetLocations_LR.SetTableView(Location_LT);
        PullBackGetLocations_LR.RunModal();
        if not PullBackGetLocations_LR.GetLocationFilter(Location_LT) then
            Error(CanceledByUser_Err);
        PullBackGetLocations_LR.GetLocationGroupFilter(LocationGroupFilter_L);

        RestackingLocation_LT.Reset();
        RestackingLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not RestackingLocation_LT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                Error(CanceledByUser_Err);
            RestackingLocation_LT.DeleteAll(true);
        end;

        if (Location_LT.GetFilters = '') and (LocationGroupFilter_L = '') then
            Error(InsertLocationFilter_Err);

        if LocationGroupFilter_L <> '' then begin
            LocationFilter_L := LocationGroup_LT.GetLocationFilter(LocationGroupFilter_L, '');
            Location_LT.SetFilter(Code, LocationFilter_L);
        end;

        if not Location_LT.FindSet() then
            Location_LT.SetRange("BET FN Shop");

        Location_LT.FindSet();
        Dialog_LC.OpenDialog(Location_LT.Count(), GetToLocations_Lbl);
        repeat
            RestackingLocation_LT.Init();
            RestackingLocation_LT."Document No." := RestackingHeader_PT."No.";
            RestackingLocation_LT.Validate("To-Location Code", Location_LT.Code);
            RestackingLocation_LT.Insert(true);
            Dialog_LC.UpdateDialog(0);
        until Location_LT.Next() = 0;
        Dialog_LC.CloseDialog();

        RestackingHeader_PT.Get(RestackingHeader_PT."No.");
        SetStatus(RestackingHeader_PT);
        RestackingHeader_PT."To-Location Filtertext" := CopyStr(Location_LT.GetFilters, 1, MaxStrLen(RestackingHeader_PT."From-Location Filtertext"));
        RestackingHeader_PT."To-Locationgroup Filter" := LocationGroupFilter_L;
        RestackingHeader_PT.Modify();

    end;

    procedure WriteColourFromLocation(var RestackingHeader_PT: Record "BET FN Restacking Header")
    var
        FromLocation_LT: Record "BET FN Restacking From-Loc.";
        RestackingItemColour_LT: Record "BET FN Restacking Item Colour";
        BETFNRestackingOutbound2: Record "BET FN Restacking Outbound";
        OutboundQuantity_LT: Record "BET FN Restacking Outbound";
        ItemVariant: Record "Item Variant";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        RestackingCalcLoop_LQ: Query "BET FN Restacking Calc Loop";
        VariantsFound_L: Boolean;
        DistrQty_L: Decimal;
        LineNo_L: Integer;
        CalcColoursPerLocation_Lbl: Label 'Calculate colours per Location';
        CalcColoursPerLocation_Qst: Label 'Would you like to calculate the colours per location?';
        CalcSortingSequence_Lbl: Label 'Calculate sorting of sequence...\';
        StatusNotPrepared_Lbl: Label 'Status not prepared or colours per Location calculated!';
    begin
        if RestackingHeader_PT."Ending Date Sales Rate" = 0D then
            RestackingHeader_PT."Ending Date Sales Rate" := WorkDate();
        if RestackingHeader_PT."Starting Date Sales Rate" = 0D then
            RestackingHeader_PT."Starting Date Sales Rate" := RestackingHeader_PT."Ending Date Sales Rate" - 30;

        if not ConfirmManagement.GetResponse(CalcColoursPerLocation_Qst, false) then
            exit;

        if RestackingHeader_PT.Status in [RestackingHeader_PT.Status::Open, RestackingHeader_PT.Status::Prepared] then
            SetStatus(RestackingHeader_PT);

        if RestackingHeader_PT.Status <> RestackingHeader_PT.Status::Prepared then
            Error(StatusNotPrepared_Lbl);

        OutboundQuantity_LT.Reset();
        OutboundQuantity_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not OutboundQuantity_LT.IsEmpty() then
            OutboundQuantity_LT.DeleteAll(true);

        RestackingItemColour_LT.Reset();
        RestackingItemColour_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        FromLocation_LT.Reset();
        FromLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        DialogMgt_LC.OpenQueryDialog(CalcColoursPerLocation_Lbl);
        Clear(OutboundQuantity_LT);
        RestackingCalcLoop_LQ.SetRange(DocumentNo_Filter, RestackingHeader_PT."No.");
        RestackingCalcLoop_LQ.Open();
        while RestackingCalcLoop_LQ.Read() do begin
            LineNo_L += 10000;
            VariantsFound_L := false;

            OutboundQuantity_LT.Init();
            OutboundQuantity_LT."Document No." := RestackingHeader_PT."No.";
            OutboundQuantity_LT."Line No." := LineNo_L;
            OutboundQuantity_LT."Item No." := RestackingCalcLoop_LQ.Item_No;
            OutboundQuantity_LT."Item No. 2" := RestackingCalcLoop_LQ.Item_No_2;
            OutboundQuantity_LT."Vendor No." := RestackingCalcLoop_LQ.Vendor_No;
            OutboundQuantity_LT.Colour := RestackingCalcLoop_LQ.Colour;
            OutboundQuantity_LT."From-Location Code" := RestackingCalcLoop_LQ.From_Location_Code;
            OutboundQuantity_LT."From-Company" := RestackingCalcLoop_LQ.Attached_to_Company;
            OutboundQuantity_LT."Cust. Price Group" := RestackingCalcLoop_LQ.Customer_Price_Group;
            OutboundQuantity_LT."To Ignore" := not UpdateColourFromLocation(OutboundQuantity_LT, RestackingHeader_PT);
            OutboundQuantity_LT.Size := '';
            OutboundQuantity_LT."Size Run" := '';
            OutboundQuantity_LT.Indentation := 0;   // colour is top level
            OutboundQuantity_LT."Variant Code" := '';

            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
            ItemVariant.SetRange("Item No.", OutboundQuantity_LT."Item No.");
            ItemVariant.SetRange("BET FN Colour", OutboundQuantity_LT.Colour);

            if ItemVariant.FindSet(false) then begin
                VariantsFound_L := true;

                repeat
                    LineNo_L := LineNo_L + 10000;

                    Clear(BETFNRestackingOutbound2);
                    BETFNRestackingOutbound2."Document No." := RestackingHeader_PT."No.";
                    BETFNRestackingOutbound2."Line No." := LineNo_L;
                    BETFNRestackingOutbound2."Item No." := RestackingCalcLoop_LQ.Item_No;
                    BETFNRestackingOutbound2."Item No. 2" := RestackingCalcLoop_LQ.Item_No_2;
                    BETFNRestackingOutbound2."Vendor No." := RestackingCalcLoop_LQ.Vendor_No;
                    BETFNRestackingOutbound2.Colour := RestackingCalcLoop_LQ.Colour;
                    BETFNRestackingOutbound2.Size := ItemVariant."BET FN Size";
                    BETFNRestackingOutbound2."Size Run" := ItemVariant."BET FN Size Run";
                    BETFNRestackingOutbound2."Variant Code" := ItemVariant.Code;
                    BETFNRestackingOutbound2."From-Location Code" := RestackingCalcLoop_LQ.From_Location_Code;
                    BETFNRestackingOutbound2."From-Company" := RestackingCalcLoop_LQ.Attached_to_Company;
                    BETFNRestackingOutbound2."Cust. Price Group" := RestackingCalcLoop_LQ.Customer_Price_Group;
                    BETFNRestackingOutbound2."To Ignore" := OutboundQuantity_LT."To Ignore";
                    BETFNRestackingOutbound2.Indentation := 1;   // size is sub level
                    UpdateColourFromLocation(BETFNRestackingOutbound2, RestackingHeader_PT);

                    if BETFNRestackingOutbound2.Inventory <> 0 then
                        BETFNRestackingOutbound2.Insert();
                until ItemVariant.Next() = 0;
            end;

            if (OutboundQuantity_LT.Inventory <> 0) and VariantsFound_L then
                OutboundQuantity_LT.Insert();

            DialogMgt_LC.UpdateQueryDialogAsDonut(100);
        end;
        DialogMgt_LC.CloseQueryDialog();

        OutboundQuantity_LT.Reset();
        OutboundQuantity_LT.SetCurrentKey("Document No.", "Sales Rate Colour From-Loc.");
        OutboundQuantity_LT.Ascending(true);
        OutboundQuantity_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        OutboundQuantity_LT.SetRange("Variant Code", '');    // only colours
        if OutboundQuantity_LT.FindSet(true) then begin
            LineNo_L := 10;
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(OutboundQuantity_LT.Count(), CalcSortingSequence_Lbl);
            repeat
                if OutboundQuantity_LT."From-Location Code" <> FromLocation_LT."From-Location Code" then
                    FromLocation_LT.Get(RestackingHeader_PT."No.", OutboundQuantity_LT."From-Location Code");
                DistrQty_L := GetOutboundQty(FromLocation_LT, OutboundQuantity_LT);
                // Abgabemenge berechnen
                OutboundQuantity_LT.Validate("Qty. to distribute", DistrQty_L);
                OutboundQuantity_LT."Sorting of Sequence" := LineNo_L;
                // Absortierreihenfolge initalisieren
                OutboundQuantity_LT.Modify();

                // modify all sizes of the colour
                BETFNRestackingOutbound2.Reset();
                BETFNRestackingOutbound2.SetRange("Document No.", OutboundQuantity_LT."Document No.");
                BETFNRestackingOutbound2.SetRange("Item No.", OutboundQuantity_LT."Item No.");
                BETFNRestackingOutbound2.SetRange(Colour, OutboundQuantity_LT.Colour);
                BETFNRestackingOutbound2.SetRange("From-Location Code", OutboundQuantity_LT."From-Location Code");
                BETFNRestackingOutbound2.SetFilter("Variant Code", '<>%1', '');

                if BETFNRestackingOutbound2.FindSet(true) then
                    repeat
                        DistrQty_L := GetOutboundQty(FromLocation_LT, BETFNRestackingOutbound2);
                        BETFNRestackingOutbound2.Validate("Qty. to distribute", DistrQty_L);
                        BETFNRestackingOutbound2."Sorting of Sequence" := LineNo_L;
                        BETFNRestackingOutbound2.Modify();
                    until BETFNRestackingOutbound2.Next() = 0;

                if OutboundQuantity_LT.Inventory > 0 then
                    LineNo_L += 10;

                DialogMgt_LC.UpdateDialog(0);
            until OutboundQuantity_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        RestackingHeader_PT.Get(RestackingHeader_PT."No.");
        RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::"Outbound Qty. calc.");
        RestackingHeader_PT.Modify();

    end;

    procedure UpdateColourFromLocation(var ColourFromLocation_PT: Record "BET FN Restacking Outbound"; RestackingHeader_PT: Record "BET FN Restacking Header") Return: Boolean
    var
        FirstReceiptDate_LT: Record "BET FN First Receipt Date";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        SalesLine_LT: Record "Sales Line";
        TransferLine_LT: Record "Transfer Line";
        PurchPriceCalcFunctions_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        MaxQtyOk_L: Boolean;
        MinQtyOk_L: Boolean;
        AvqEndDate_L: Date;
    begin
        Return := true;
        ColourFromLocation_PT.TestField(ColourFromLocation_PT."Cust. Price Group");
        // Bestand
        ColourFromLocation_PT.Inventory := GetInventoryQty(ColourFromLocation_PT."From-Company",
                                     // Mandant
                                     ColourFromLocation_PT."Item No.",
                                     // Artikel Nr.
                                     ColourFromLocation_PT."Variant Code",
                                     // Variantcode
                                     ColourFromLocation_PT.Colour,
                                     // Farbe
                                     ColourFromLocation_PT."Size Run",
                                     // Größengang
                                     ColourFromLocation_PT.Size,
                                     // Größe
                                     ColourFromLocation_PT."From-Location Code",
                                     // Lagerort
                                     false,
                                     // SetItemLederEntryTypeFilter_P (Boolean)
                                     '',
                                     // ItemLederEntryTypeFilter_P (Text1024)
                                     false,
                                     // SetIsICSaleFilter_P (Boolean)
                                     false,
                                     // IsICSale_P (Boolean)
                                     0D,
                                     // StartDate_P (Date)
                                     WorkDate(),
                                     // EndDate_P (Date)
                                     // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                     '',
                                     // Kreditor Nr.
                                     '',
                                     // Externe PO ID
                                     '',
                                     // Reservierungsnummer LVS
                                     '',
                                     // Qualität Artikel
                                     '',
                                     // Aufmachung
                                     ''
                                     // Alt/Neu
                                     );
        // Datum
        TransferLine_LT.ChangeCompany(ColourFromLocation_PT."From-Company");
        // Rest-Menge in Umlagerung
        TransferLine_LT.SetFilter("Transfer-from Code", ColourFromLocation_PT."From-Location Code");
        TransferLine_LT.SetRange("Item No.", ColourFromLocation_PT."Item No.");
        TransferLine_LT.SetRange("BET FN Colour", ColourFromLocation_PT.Colour);

        if ColourFromLocation_PT."Variant Code" <> '' then
            TransferLine_LT.SetRange("Variant Code", ColourFromLocation_PT."Variant Code");

        TransferLine_LT.CalcSums("Outstanding Qty. (Base)");
        ColourFromLocation_PT."Qty. in Transfer" := TransferLine_LT."Outstanding Qty. (Base)";

        ColourFromLocation_PT."Outbound Qty. (calc.)" := ColourFromLocation_PT.Inventory - ColourFromLocation_PT."Qty. in Transfer";
        // Menge zu verteilen
        if ColourFromLocation_PT."Outbound Qty. (calc.)" < 0 then
            ColourFromLocation_PT."Outbound Qty. (calc.)" := 0;
        if ColourFromLocation_PT."Outbound Qty. (calc.)" <= 0 then
            Return := false;

        case true of
            // min. und max. Absortiermenge prüfen
            (RestackingHeader_PT."Item Colour Inv. lower then" > 0) and
            (RestackingHeader_PT."Item Colour Inv. greater then" = 0):
                begin
                    MinQtyOk_L := ColourFromLocation_PT."Outbound Qty. (calc.)" < RestackingHeader_PT."Item Colour Inv. lower then";
                    MaxQtyOk_L := false;
                end;
            (RestackingHeader_PT."Item Colour Inv. lower then" = 0) and
            (RestackingHeader_PT."Item Colour Inv. greater then" > 0):
                begin
                    MinQtyOk_L := false;
                    MaxQtyOk_L := ColourFromLocation_PT."Outbound Qty. (calc.)" > RestackingHeader_PT."Item Colour Inv. greater then";
                end;
            (RestackingHeader_PT."Item Colour Inv. lower then" > 0) and
            (RestackingHeader_PT."Item Colour Inv. greater then" > 0):
                if RestackingHeader_PT."Item Colour Inv. lower then" <=
                      RestackingHeader_PT."Item Colour Inv. greater then" then begin
                    MinQtyOk_L := ColourFromLocation_PT."Outbound Qty. (calc.)" < RestackingHeader_PT."Item Colour Inv. lower then";
                    MaxQtyOk_L := ColourFromLocation_PT."Outbound Qty. (calc.)" > RestackingHeader_PT."Item Colour Inv. greater then";
                end else begin
                    MinQtyOk_L := (ColourFromLocation_PT."Outbound Qty. (calc.)" < RestackingHeader_PT."Item Colour Inv. lower then") and
                                                (ColourFromLocation_PT."Outbound Qty. (calc.)" > RestackingHeader_PT."Item Colour Inv. greater then");
                    MaxQtyOk_L := MinQtyOk_L;
                end;
            else
                MinQtyOk_L := true;
                MaxQtyOk_L := true;
        end;
        if (MinQtyOk_L = false) and (MaxQtyOk_L = false) then
            Return := false;

        FirstReceiptDate_LT.Reset();
        FirstReceiptDate_LT.SetRange("Item No.", ColourFromLocation_PT."Item No.");
        FirstReceiptDate_LT.SetRange("Colour Code", ColourFromLocation_PT.Colour);
        FirstReceiptDate_LT.SetRange("Location Code", ColourFromLocation_PT."From-Location Code");
        if FirstReceiptDate_LT.FindFirst() then
            ColourFromLocation_PT."First Receipt Date" := FirstReceiptDate_LT."First Receipt Date"
        else
            ColourFromLocation_PT."First Receipt Date" := 0D;
        if ColourFromLocation_PT."First Receipt Date" <> 0D then begin
            if (RestackingHeader_PT."Receipt before Date" <> 0D) and
                  (ColourFromLocation_PT."First Receipt Date" >= RestackingHeader_PT."Receipt before Date") then
                Return := false;
            ColourFromLocation_PT."No. of Weeks First Reeipt" := Round((WorkDate() - ColourFromLocation_PT."First Receipt Date") / 7, 1);
        end;

        AvqEndDate_L := RestackingHeader_PT."Ending Date Sales Rate";
        // AVQ der Farbe
        if AvqEndDate_L = 0D then
            AvqEndDate_L := WorkDate();
        ColourFromLocation_PT."Sales Rate Colour From-Loc." :=
            CalcAVQ(ColourFromLocation_PT."From-Company",
                    // Mandant
                    ColourFromLocation_PT."Item No.",
                    // Artikel Nr.
                    ColourFromLocation_PT.Colour,
                    // Farbcode
                    ColourFromLocation_PT."Size Run",
                    // Größengang
                    ColourFromLocation_PT.Size,
                    // Größe
                    ColourFromLocation_PT."From-Location Code",
                    // Lagerort
                    false,
                    // Is IC Sale Filter Ja/Nein
                    false,
                    // Is IC Sale Filter
                    RestackingHeader_PT."Starting Date Sales Rate",
                    // Startdatum
                    AvqEndDate_L,
                    // Enddatum
                    // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                    '',
                    // Kreditor Nr.
                    '',
                    // Externe PO ID
                    '',
                    // Reservierungsnummer LVS
                    '',
                    // Qualität Artikel
                    '',
                    // Aufmachung
                    '',
                    // Alt/Neu
                    false);
        if (ColourFromLocation_PT."Sales Rate Colour From-Loc." >= RestackingHeader_PT."Minimum Sales Rate lower then") and
              (RestackingHeader_PT."Minimum Sales Rate lower then" <> 0) then
            Return := false;

        Item_LT.Get(ColourFromLocation_PT."Item No.");
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
        // erste Variante der Farbe für Preisberechnung
        ItemVariant_LT.SetRange("Item No.", ColourFromLocation_PT."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", ColourFromLocation_PT.Colour);

        if ColourFromLocation_PT."Variant Code" <> '' then
            ItemVariant_LT.SetRange(Code, ColourFromLocation_PT."Variant Code");

        ItemVariant_LT.FindFirst();

        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LT,
                                                    // VK anhand Preisgruppe
                                                    '',
                                                    // Debitor Nr.
                                                    Item_LT."No.",
                                                    ItemVariant_LT,
                                                    '',
                                                    // UOM
                                                    '',
                                                    // Currency Code
                                                    '',
                                                    // Saison
                                                    ColourFromLocation_PT."Cust. Price Group",
                                                    WorkDate());
        ColourFromLocation_PT."Gross Sales Price" := SalesLine_LT."Unit Price";

        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchaseLine_LTT,
                                                    // EK
                                                    Item_LT."Vendor No.",
                                                    ColourFromLocation_PT."Item No.",
                                                    ItemVariant_LT,
                                                    '',
                                                    WorkDate(),
                                                    '',
                                                    // Basiseinheit
                                                    '');
        // Saison
        ColourFromLocation_PT."Direct Unit Cost" := TempPurchaseLine_LTT."Direct Unit Cost";
        if ColourFromLocation_PT."Direct Unit Cost" = 0 then
            ColourFromLocation_PT."Direct Unit Cost" := Item_LT."Unit Cost";

        if ColourFromLocation_PT."Gross Sales Price" <> 0 then
            // Spanne VK
            ColourFromLocation_PT."Sales Margin" := (ColourFromLocation_PT."Gross Sales Price" - ColourFromLocation_PT."Direct Unit Cost") / ColourFromLocation_PT."Gross Sales Price";

        ColourFromLocation_PT."Sales Margin %" := ColourFromLocation_PT."Sales Margin" * 100;

        if RestackingHeader_PT."Central Warehouse" <> '' then
            // Menge Zentrallager (Lagerort im Kopf)
            ColourFromLocation_PT."Qty. Central Whse." :=
                GetInventoryQty('',
                                // Mandant
                                ColourFromLocation_PT."Item No.",
                                // Artikel Nr.
                                ColourFromLocation_PT."Variant Code",
                                // Variantcode
                                ColourFromLocation_PT.Colour,
                                // Farbe
                                ColourFromLocation_PT."Size Run",
                                // Größengang
                                ColourFromLocation_PT.Size,
                                // Größe
                                RestackingHeader_PT."Central Warehouse",
                                // Lagerort
                                false,
                                // SetItemLederEntryTypeFilter_P (Boolean)
                                '',
                                // ItemLederEntryTypeFilter_P (Text1024)
                                false,
                                // SetIsICSaleFilter_P (Boolean)
                                false,
                                // IsICSale_P (Boolean)
                                0D,
                                // StartDate_P (Date)
                                WorkDate(),
                                // EndDate_P (Date)
                                // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                '',
                                // Kreditor Nr.
                                '',
                                // Externe PO ID
                                '',
                                // Reservierungsnummer LVS
                                '',
                                // Qualität Artikel
                                '',
                                // Aufmachung
                                ''
                                // Alt/Neu
                                )
        else
            ColourFromLocation_PT."Qty. Central Whse." := 0;

    end;

    [Obsolete('obsolete, use WriteColourToLocationEx instead', '21.4')]
    procedure WriteColourToLocationLine(RestackingHeader_PT: Record "BET FN Restacking Header"; RestToLoc_PT: Record "BET FN Restacking To-Loc."; RestItemColour_PT: Record "BET FN Restacking Item Colour")
    var
        FirstReceiptDate_LT: Record "BET FN First Receipt Date";
        ColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        SalesLine_LT: Record "Sales Line";
        PurchPriceCalcFunctions_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        LineNo_L: Integer;
    begin
        RestToLoc_PT.TestField("Customer Price Group");
        ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", RestackingHeader_PT."No.");
        if ColourToLocation_LT.FindLast() then
            LineNo_L := ColourToLocation_LT."Line No.";
        LineNo_L += 10000;
        ColourToLocation_LT.Reset();
        ColourToLocation_LT.Init();
        ColourToLocation_LT."Document No." := RestackingHeader_PT."No.";
        ColourToLocation_LT."Line No." := LineNo_L;
        ColourToLocation_LT."Item No." := RestItemColour_PT."Item No.";
        ColourToLocation_LT."Item No. 2" := RestItemColour_PT."Item No. 2";
        ColourToLocation_LT."Vendor No." := RestItemColour_PT."Vendor No.";
        ColourToLocation_LT.Colour := RestItemColour_PT.Colour;
        ColourToLocation_LT."To-Location Code" := RestToLoc_PT."To-Location Code";
        ColourToLocation_LT."To-Company" := RestToLoc_PT."Attached to Company";
        ColourToLocation_LT."Cust. Price Group" := RestToLoc_PT."Customer Price Group";
        // Bestand berechnen
        ColourToLocation_LT.Inventory := GetInventoryQty(ColourToLocation_LT."To-Company",
                                     // Mandant
                                     ColourToLocation_LT."Item No.",
                                     // Artikel Nr.
                                     '',
                                     // Variantcode
                                     ColourToLocation_LT.Colour,
                                     // Farbe
                                     ColourToLocation_LT."Size Run",
                                     // Größengang
                                     '',
                                     // Größe
                                     ColourToLocation_LT."To-Location Code",
                                     // Lagerort
                                     false,
                                     // SetItemLederEntryTypeFilter_P (Boolean)
                                     '',
                                     // ItemLederEntryTypeFilter_P (Text1024)
                                     false,
                                     // SetIsICSaleFilter_P (Boolean)
                                     false,
                                     // IsICSale_P (Boolean)
                                     0D,
                                     // StartDate_P (Date)
                                     WorkDate(),
                                     // EndDate_P (Date)
                                     // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                     '',
                                     // Kreditor Nr.
                                     '',
                                     // Externe PO ID
                                     '',
                                     // Reservierungsnummer LVS
                                     '',
                                     // Qualität Artikel
                                     '',
                                     // Aufmachung
                                     ''
                                     // Alt/Neu
                                     );
        // Datum
        FirstReceiptDate_LT.Reset();
        FirstReceiptDate_LT.SetRange("Item No.", ColourToLocation_LT."Item No.");
        FirstReceiptDate_LT.SetRange("Colour Code", ColourToLocation_LT.Colour);
        FirstReceiptDate_LT.SetRange("Location Code", ColourToLocation_LT."To-Location Code");
        if FirstReceiptDate_LT.FindFirst() then
            ColourToLocation_LT."First Receipt Date" := FirstReceiptDate_LT."First Receipt Date"
        else
            ColourToLocation_LT."First Receipt Date" := 0D;
        if ColourToLocation_LT."First Receipt Date" <> 0D then
            ColourToLocation_LT."No. of Weeks First Receipt" := Round((WorkDate() - ColourToLocation_LT."First Receipt Date") / 7, 1);

        ColourToLocation_LT."Starting Date Sales Rate" := RestackingHeader_PT."Starting Date Sales Rate";
        ColourToLocation_LT."Ending Date Sales Rate" := RestackingHeader_PT."Ending Date Sales Rate";
        // AVQ der Farbe
        if ColourToLocation_LT."Ending Date Sales Rate" = 0D then
            ColourToLocation_LT."Ending Date Sales Rate" := WorkDate();
        ColourToLocation_LT."Sales Rate Colour To-Loc." :=
            CalcAVQ(ColourToLocation_LT."To-Company",
                    // Mandant
                    ColourToLocation_LT."Item No.",
                    // Artikel Nr.
                    ColourToLocation_LT.Colour,
                    // Farbcode
                    '',
                    // Größengang
                    '',
                    // Größe
                    ColourToLocation_LT."To-Location Code",
                    // Lagerort
                    false,
                    // Is IC Sale Filter Ja/Nein
                    false,
                    // Is IC Sale Filter
                    ColourToLocation_LT."Starting Date Sales Rate",
                    // Startdatum
                    ColourToLocation_LT."Ending Date Sales Rate",
                    // Enddatum
                    // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                    '',
                    // Kreditor Nr.
                    '',
                    // Externe PO ID
                    '',
                    // Reservierungsnummer LVS
                    '',
                    // Qualität Artikel
                    '',
                    // Aufmachung
                    '',
                    // Alt/Neu
                    false);

        Item_LT.Get(ColourToLocation_LT."Item No.");
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
        // erste Variante der Farbe für Preisberechnung
        ItemVariant_LT.SetRange("Item No.", ColourToLocation_LT."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", ColourToLocation_LT.Colour);
        ItemVariant_LT.FindFirst();

        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LT,
                                                    // VK anhand Preisgruppe im Kopf
                                                    '',
                                                    // Debitor Nr.
                                                    Item_LT."No.",
                                                    ItemVariant_LT,
                                                    '',
                                                    // UOM
                                                    '',
                                                    // Currency Code
                                                    '',
                                                    // Saison
                                                    ColourToLocation_LT."Cust. Price Group",
                                                    WorkDate());
        ColourToLocation_LT."Gross Sales Price" := SalesLine_LT."Unit Price";

        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchaseLine_LTT,
                                                    // EK
                                                    Item_LT."Vendor No.",
                                                    ColourToLocation_LT."Item No.",
                                                    ItemVariant_LT,
                                                    '',
                                                    WorkDate(),
                                                    '',
                                                    // Basiseinheit
                                                    '');
        // Saison
        ColourToLocation_LT."Direct Unit Cost" := TempPurchaseLine_LTT."Direct Unit Cost";
        if ColourToLocation_LT."Direct Unit Cost" = 0 then
            ColourToLocation_LT."Direct Unit Cost" := Item_LT."Unit Cost";

        if ColourToLocation_LT."Gross Sales Price" <> 0 then
            // Spanne VK
            ColourToLocation_LT."Sales Margin" := (ColourToLocation_LT."Gross Sales Price" - ColourToLocation_LT."Direct Unit Cost") / ColourToLocation_LT."Gross Sales Price";

        if RestackingHeader_PT."Central Warehouse" <> '' then
            // Menge Zentrallager (Lagerort im Kopf)
            ColourToLocation_LT."Qty. Central Whse." :=
                GetInventoryQty('',
                                // Mandant
                                ColourToLocation_LT."Item No.",
                                // Artikel Nr.
                                '',
                                // Variantcode
                                ColourToLocation_LT.Colour,
                                // Farbe
                                ColourToLocation_LT."Size Run",
                                // Größengang
                                '',
                                // Größe
                                RestackingHeader_PT."Central Warehouse",
                                // Lagerort
                                false,
                                // SetItemLederEntryTypeFilter_P (Boolean)
                                '',
                                // ItemLederEntryTypeFilter_P (Text1024)
                                false,
                                // SetIsICSaleFilter_P (Boolean)
                                false,
                                // IsICSale_P (Boolean)
                                0D,
                                // StartDate_P (Date)
                                WorkDate(),
                                // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                '',
                                // Kreditor Nr.
                                '',
                                // Externe PO ID
                                '',
                                // Reservierungsnummer LVS
                                '',
                                // Qualität Artikel
                                '',
                                // Aufmachung
                                ''
                                // Alt/Neu
                                )
        else
            ColourToLocation_LT."Qty. Central Whse." := 0;
        ColourToLocation_LT.Insert();

    end;

    procedure WriteColourToLocationLineEx(RestackingHeader_PT: Record "BET FN Restacking Header"; RestToLoc_PT: Record "BET FN Restacking To-Loc."; RestItemColour_PT: Record "BET FN Restacking Item Colour"; SizeRun_P: Code[10]; Size_P: Code[10]; VariantCode_P: Code[10])
    var
        FirstReceiptDate_LT: Record "BET FN First Receipt Date";
        ColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        SalesLine_LT: Record "Sales Line";
        PurchPriceCalcFunctions_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        LineNo_L: Integer;
    begin
        RestToLoc_PT.TestField("Customer Price Group");
        ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", RestackingHeader_PT."No.");
        if ColourToLocation_LT.FindLast() then
            LineNo_L := ColourToLocation_LT."Line No.";
        LineNo_L += 10000;
        ColourToLocation_LT.Reset();
        ColourToLocation_LT.Init();
        ColourToLocation_LT."Document No." := RestackingHeader_PT."No.";
        ColourToLocation_LT."Line No." := LineNo_L;
        ColourToLocation_LT."Item No." := RestItemColour_PT."Item No.";
        ColourToLocation_LT."Item No. 2" := RestItemColour_PT."Item No. 2";
        ColourToLocation_LT."Vendor No." := RestItemColour_PT."Vendor No.";
        ColourToLocation_LT.Colour := RestItemColour_PT.Colour;
        ColourToLocation_LT."To-Location Code" := RestToLoc_PT."To-Location Code";
        ColourToLocation_LT."To-Company" := RestToLoc_PT."Attached to Company";
        ColourToLocation_LT."Cust. Price Group" := RestToLoc_PT."Customer Price Group";
        ColourToLocation_LT."Size Run" := SizeRun_P;
        ColourToLocation_LT.Size := Size_P;
        ColourToLocation_LT."Variant Code" := VariantCode_P;
        if VariantCode_P <> '' then
            ColourToLocation_LT.Indentation := 1
        else
            ColourToLocation_LT.Indentation := 0;
        // Bestand berechnen
        ColourToLocation_LT.Inventory := GetInventoryQty(ColourToLocation_LT."To-Company",
                                     // Mandant
                                     ColourToLocation_LT."Item No.",
                                     // Artikel Nr.
                                     ColourToLocation_LT."Variant Code",
                                     // Variantcode
                                     ColourToLocation_LT.Colour,
                                     // Farbe
                                     ColourToLocation_LT."Size Run",
                                     // Größengang
                                     ColourToLocation_LT.Size,
                                     // Größe
                                     ColourToLocation_LT."To-Location Code",
                                     // Lagerort
                                     false,
                                     // SetItemLederEntryTypeFilter_P (Boolean)
                                     '',
                                     // ItemLederEntryTypeFilter_P (Text1024)
                                     false,
                                     // SetIsICSaleFilter_P (Boolean)
                                     false,
                                     // IsICSale_P (Boolean)
                                     0D,
                                     // StartDate_P (Date)
                                     WorkDate(),
                                     // EndDate_P (Date)
                                     // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                     '',
                                     // Kreditor Nr.
                                     '',
                                     // Externe PO ID
                                     '',
                                     // Reservierungsnummer LVS
                                     '',
                                     // Qualität Artikel
                                     '',
                                     // Aufmachung
                                     ''
                                     // Alt/Neu
                                     );
        // Datum
        FirstReceiptDate_LT.Reset();
        FirstReceiptDate_LT.SetRange("Item No.", ColourToLocation_LT."Item No.");
        FirstReceiptDate_LT.SetRange("Colour Code", ColourToLocation_LT.Colour);
        FirstReceiptDate_LT.SetRange("Location Code", ColourToLocation_LT."To-Location Code");
        if FirstReceiptDate_LT.FindFirst() then
            ColourToLocation_LT."First Receipt Date" := FirstReceiptDate_LT."First Receipt Date"
        else
            ColourToLocation_LT."First Receipt Date" := 0D;
        if ColourToLocation_LT."First Receipt Date" <> 0D then
            ColourToLocation_LT."No. of Weeks First Receipt" := Round((WorkDate() - ColourToLocation_LT."First Receipt Date") / 7, 1);

        ColourToLocation_LT."Starting Date Sales Rate" := RestackingHeader_PT."Starting Date Sales Rate";
        ColourToLocation_LT."Ending Date Sales Rate" := RestackingHeader_PT."Ending Date Sales Rate";
        // AVQ der Farbe
        if ColourToLocation_LT."Ending Date Sales Rate" = 0D then
            ColourToLocation_LT."Ending Date Sales Rate" := WorkDate();
        ColourToLocation_LT."Sales Rate Colour To-Loc." :=
            CalcAVQ(ColourToLocation_LT."To-Company",
                    // Mandant
                    ColourToLocation_LT."Item No.",
                    // Artikel Nr.
                    ColourToLocation_LT.Colour,
                    // Farbcode
                    ColourToLocation_LT."Size Run",
                    // Größengang
                    ColourToLocation_LT.Size,
                    // Größe
                    ColourToLocation_LT."To-Location Code",
                    // Lagerort
                    false,
                    // Is IC Sale Filter Ja/Nein
                    false,
                    // Is IC Sale Filter
                    ColourToLocation_LT."Starting Date Sales Rate",
                    // Startdatum
                    ColourToLocation_LT."Ending Date Sales Rate",
                    // Enddatum
                    // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                    '',
                    // Kreditor Nr.
                    '',
                    // Externe PO ID
                    '',
                    // Reservierungsnummer LVS
                    '',
                    // Qualität Artikel
                    '',
                    // Aufmachung
                    '',
                    // Alt/Neu
                    false);

        Item_LT.Get(ColourToLocation_LT."Item No.");
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
        // erste Variante der Farbe für Preisberechnung
        ItemVariant_LT.SetRange("Item No.", ColourToLocation_LT."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", ColourToLocation_LT.Colour);

        if ColourToLocation_LT."Variant Code" <> '' then
            ItemVariant_LT.SetRange(Code, ColourToLocation_LT."Variant Code");

        ItemVariant_LT.FindFirst();

        SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LT,
                                                    // VK anhand Preisgruppe im Kopf
                                                    '',
                                                    // Debitor Nr.
                                                    Item_LT."No.",
                                                    ItemVariant_LT,
                                                    '',
                                                    // UOM
                                                    '',
                                                    // Currency Code
                                                    '',
                                                    // Saison
                                                    ColourToLocation_LT."Cust. Price Group",
                                                    WorkDate());
        ColourToLocation_LT."Gross Sales Price" := SalesLine_LT."Unit Price";

        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchaseLine_LTT,
                                                    // EK
                                                    Item_LT."Vendor No.",
                                                    ColourToLocation_LT."Item No.",
                                                    ItemVariant_LT,
                                                    '',
                                                    WorkDate(),
                                                    '',
                                                    // Basiseinheit
                                                    '');
        // Saison
        ColourToLocation_LT."Direct Unit Cost" := TempPurchaseLine_LTT."Direct Unit Cost";
        if ColourToLocation_LT."Direct Unit Cost" = 0 then
            ColourToLocation_LT."Direct Unit Cost" := Item_LT."Unit Cost";

        if ColourToLocation_LT."Gross Sales Price" <> 0 then
            // Spanne VK
            ColourToLocation_LT."Sales Margin" := (ColourToLocation_LT."Gross Sales Price" - ColourToLocation_LT."Direct Unit Cost") / ColourToLocation_LT."Gross Sales Price";

        if RestackingHeader_PT."Central Warehouse" <> '' then
            // Menge Zentrallager (Lagerort im Kopf)
            ColourToLocation_LT."Qty. Central Whse." :=
                GetInventoryQty('',
                                // Mandant
                                ColourToLocation_LT."Item No.",
                                // Artikel Nr.
                                ColourToLocation_LT."Variant Code",
                                // Variantcode
                                ColourToLocation_LT.Colour,
                                // Farbe
                                ColourToLocation_LT."Size Run",
                                // Größengang
                                ColourToLocation_LT.Size,
                                // Größe
                                RestackingHeader_PT."Central Warehouse",
                                // Lagerort
                                false,
                                // SetItemLederEntryTypeFilter_P (Boolean)
                                '',
                                // ItemLederEntryTypeFilter_P (Text1024)
                                false,
                                // SetIsICSaleFilter_P (Boolean)
                                false,
                                // IsICSale_P (Boolean)
                                0D,
                                // StartDate_P (Date)
                                WorkDate(),
                                // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                '',
                                // Kreditor Nr.
                                '',
                                // Externe PO ID
                                '',
                                // Reservierungsnummer LVS
                                '',
                                // Qualität Artikel
                                '',
                                // Aufmachung
                                ''
                                // Alt/Neu
                                )
        else
            ColourToLocation_LT."Qty. Central Whse." := 0;
        ColourToLocation_LT.Insert();

        if VariantCode_P <> '' then
            exit;

        ColourToLocation_LT.TestField("Item No.");
        ColourToLocation_LT.TestField(Colour);

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Sequence", "BET FN Sequence Size");
        ItemVariant_LT.SetRange("Item No.", ColourToLocation_LT."Item No.");
        ItemVariant_LT.SetRange("BET FN Colour", ColourToLocation_LT.Colour);

        if not ItemVariant_LT.FindSet(false) then
            exit;

        repeat
            WriteColourToLocationLineEx(RestackingHeader_PT, RestToLoc_PT, RestItemColour_PT, ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size", ItemVariant_LT.Code);
        until ItemVariant_LT.Next() = 0;
    end;

    procedure UpdateColourToLocation(var RestToLoc_PT: Record "BET FN Restacking To-Loc."; var RestItemColour_PT: Record "BET FN Restacking Item Colour"; InsertColour_P: Boolean; InsertLocation_P: Boolean)
    var
        ColourToLocation2_LT: Record "BET FN Restacking Col. To-Loc.";
        ColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
        RestackingHeader_LT: Record "BET FN Restacking Header";
        Seqence_L: Integer;
    begin
        if InsertColour_P then begin
            RestackingHeader_LT.Get(RestItemColour_PT."Document No.");
            if InsertLocation_P then
                WriteColourToLocationLineEx(RestackingHeader_LT, RestToLoc_PT, RestItemColour_PT, '', '', '')
            else
                if RestToLoc_PT.FindSet() then
                    repeat
                        RestToLoc_PT.TestField("Document No.", RestackingHeader_LT."No.");
                        if (InsertColour_P = false) and (InsertLocation_P = false) then begin
                            ColourToLocation_LT.SetCurrentKey(ColourToLocation_LT."To-Location Code");
                            ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", RestToLoc_PT."Document No.");
                            ColourToLocation_LT.SetRange(ColourToLocation_LT."To-Location Code", RestToLoc_PT."To-Location Code");
                            ColourToLocation_LT.SetRange(ColourToLocation_LT."Item No.", RestItemColour_PT."Item No.");
                            ColourToLocation_LT.SetRange(ColourToLocation_LT.Colour, RestItemColour_PT.Colour);

                            if ColourToLocation_LT.FindSet(true) then
                                repeat
                                    ColourToLocation2_LT := ColourToLocation_LT;
                                    ColourToLocation2_LT.Delete(true);
                                until ColourToLocation_LT.Next() = 0
                        end else
                            WriteColourToLocationLineEx(RestackingHeader_LT, RestToLoc_PT, RestItemColour_PT, '', '', '');
                    until RestToLoc_PT.Next() = 0;
        end else
            if RestItemColour_PT.FindSet() then begin
                RestackingHeader_LT.Get(RestItemColour_PT."Document No.");

                repeat
                    RestItemColour_PT.TestField("Document No.", RestackingHeader_LT."No.");

                    if InsertLocation_P then
                        WriteColourToLocationLineEx(RestackingHeader_LT, RestToLoc_PT, RestItemColour_PT, '', '', '')
                    else
                        if RestToLoc_PT.FindSet() then
                            repeat
                                RestToLoc_PT.TestField("Document No.", RestackingHeader_LT."No.");

                                if (InsertColour_P = false) and (InsertLocation_P = false) then begin
                                    ColourToLocation_LT.SetCurrentKey(ColourToLocation_LT."To-Location Code");
                                    ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", RestToLoc_PT."Document No.");
                                    ColourToLocation_LT.SetRange(ColourToLocation_LT."To-Location Code", RestToLoc_PT."To-Location Code");
                                    ColourToLocation_LT.SetRange(ColourToLocation_LT."Item No.", RestItemColour_PT."Item No.");
                                    ColourToLocation_LT.SetRange(ColourToLocation_LT.Colour, RestItemColour_PT.Colour);

                                    if ColourToLocation_LT.FindSet(true) then
                                        repeat
                                            ColourToLocation2_LT := ColourToLocation_LT;
                                            ColourToLocation2_LT.Delete(true);
                                        until ColourToLocation_LT.Next() = 0
                                end else
                                    WriteColourToLocationLineEx(RestackingHeader_LT, RestToLoc_PT, RestItemColour_PT, '', '', '');
                            until RestToLoc_PT.Next() = 0;
                until RestItemColour_PT.Next() = 0;
            end;

        if (InsertColour_P = false) and (InsertLocation_P = false) then begin
            ColourToLocation_LT.Reset();
            ColourToLocation_LT.SetCurrentKey(ColourToLocation_LT."Sales Rate Colour To-Loc.");
            ColourToLocation_LT.Ascending(false);
            ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", RestackingHeader_LT."No.");
            ColourToLocation_LT.SetRange("Variant Code", '');    // only colour lines here
            if ColourToLocation_LT.FindSet(true) then
                repeat
                    Seqence_L += 10;
                    ColourToLocation_LT.Sequence := Seqence_L;
                    ColourToLocation_LT.Modify();

                    ColourToLocation2_LT.Reset();
                    ColourToLocation2_LT.SetRange("Document No.", ColourToLocation_LT."Document No.");
                    ColourToLocation2_LT.SetRange("Item No.", ColourToLocation_LT."Item No.");
                    ColourToLocation2_LT.SetRange(Colour, ColourToLocation_LT.Colour);
                    ColourToLocation2_LT.SetRange("To-Location Code", ColourToLocation_LT."To-Location Code");
                    ColourToLocation2_LT.SetFilter("Variant Code", '<>%1', '');

                    ColourToLocation2_LT.ModifyAll(Sequence, ColourToLocation_LT.Sequence);
                until ColourToLocation_LT.Next() = 0;
        end;

    end;

    procedure CalcInboundQty(var RestackingHeader_PT: Record "BET FN Restacking Header")
    var
        ColourToLocation2_LT: Record "BET FN Restacking Col. To-Loc.";
        ColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
        InboundQuantity_LT: Record "BET FN Restacking Inbound";
        BETFNRestackingOutbound: Record "BET FN Restacking Outbound";
        OutboundQuantity_LT: Record "BET FN Restacking Outbound";
        RestackToLocation_LT: Record "BET FN Restacking To-Loc.";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        MaxInboundOk_L: Boolean;
        LineNo_L: Integer;
        CalcRestacking_Lbl: Label 'Calculate restacking...\';
        CalcTransferQuantities_Qst: Label 'Do you want to calculate the transfer quantities?';
        NoColourPerlOcationLines_Err: Label 'No lines existing!';
        NoLinesExisting_Err: Label 'No lines "%1" existing!', Comment = '%1 = RestackToLocation_LT.TableCaption';
    begin
        if not ConfirmManagement.GetResponse(CalcTransferQuantities_Qst, true) then
            exit;

        if RestackingHeader_PT.Status <> RestackingHeader_PT.Status::"Outbound Qty. calc." then
            Error(StatusNotPrepared_Err);

        RestackToLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if RestackToLocation_LT.IsEmpty() then
            Error(NoLinesExisting_Err, RestackToLocation_LT.TableCaption());

        OutboundQuantity_LT.Reset();
        // Von-Artikelfarben
        OutboundQuantity_LT.SetCurrentKey("Sorting of Sequence");
        OutboundQuantity_LT.Ascending(false);
        OutboundQuantity_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if OutboundQuantity_LT.IsEmpty() then
            Error(NoLinesExisting_Err, OutboundQuantity_LT.TableCaption());

        OutboundQuantity_LT.SetRange("To Ignore", false);
        OutboundQuantity_LT.SetRange("To distribute", true);
        OutboundQuantity_LT.SetRange("Variant Code", '');    // only colour lines here

        if OutboundQuantity_LT.FindSet() then begin
            InboundQuantity_LT.Reset();
            InboundQuantity_LT.SetRange("Document No.", RestackingHeader_PT."No.");
            if not InboundQuantity_LT.IsEmpty() then
                InboundQuantity_LT.DeleteAll(true);
            // alte Umlagerungsmengen löschen
            DialogMgt_LC.OpenDialog(OutboundQuantity_LT.Count(), CalcRestacking_Lbl);
            repeat
                UpdateToSeq_OutQty(RestackingHeader_PT, OutboundQuantity_LT);

                ColourToLocation_LT.Reset();
                ColourToLocation_LT.SetCurrentKey("Item No.", Colour, Sequence);
                ColourToLocation_LT.SetRange("Document No.", OutboundQuantity_LT."Document No.");
                ColourToLocation_LT.SetRange("Item No.", OutboundQuantity_LT."Item No.");
                ColourToLocation_LT.SetRange(Colour, OutboundQuantity_LT.Colour);
                ColourToLocation_LT.SetFilter("Sales Rate Colour To-Loc.", '>%1', RestackingHeader_PT."Mini. Sales Rate greater then");
                ColourToLocation_LT.SetRange("Variant Code", OutboundQuantity_LT."Variant Code");
                ColourToLocation_LT.SetFilter("To-Location Code", '<>%1', OutboundQuantity_LT."From-Location Code");
                if ColourToLocation_LT.FindSet() then
                    repeat
                        RestackToLocation_LT.Get(RestackingHeader_PT."No.", ColourToLocation_LT."To-Location Code");
                        if RestackToLocation_LT."Max. inbound Qty." > 0 then begin
                            RestackToLocation_LT.CalcFields("Inbound Qty.");
                            MaxInboundOk_L :=
                                (RestackToLocation_LT."Inbound Qty." + OutboundQuantity_LT."Qty. to distribute")
                                //+ GetCurrentInventory(OutboundQuantity_LT."Item No.", RestackToLocation_LT."To-Location Code", ''))
                                <= RestackToLocation_LT."Max. inbound Qty.";
                        end else
                            MaxInboundOk_L := true;

                        if MaxInboundOk_L and (RestackToLocation_LT."Max. Qty. per Colour" > 0) then begin
                            ColourToLocation_LT.CalcFields("Qty. to distribute");
                            MaxInboundOk_L :=
                                (ColourToLocation_LT."Qty. to distribute" + OutboundQuantity_LT."Qty. to distribute")
                                //+ GetCurrentInventory(ColourToLocation_LT."Item No.", ColourToLocation_LT."To-Location Code", ColourToLocation_LT.Colour))
                                < RestackToLocation_LT."Max. Qty. per Colour";
                        end;

                        if MaxInboundOk_L then begin
                            LineNo_L += 10000;
                            InboundQuantity_LT.Init();
                            InboundQuantity_LT."Document No." := RestackingHeader_PT."No.";
                            InboundQuantity_LT."Line No." := LineNo_L;
                            InboundQuantity_LT."Split Line No." := InboundQuantity_LT."Line No.";
                            InboundQuantity_LT."From-Location Code" := OutboundQuantity_LT."From-Location Code";
                            InboundQuantity_LT."To-Location Code" := RestackToLocation_LT."To-Location Code";
                            InboundQuantity_LT."Item No." := OutboundQuantity_LT."Item No.";
                            InboundQuantity_LT."Item No. 2" := OutboundQuantity_LT."Item No. 2";
                            InboundQuantity_LT."Size Run" := OutboundQuantity_LT."Size Run";
                            InboundQuantity_LT.Colour := OutboundQuantity_LT.Colour;
                            InboundQuantity_LT."Quantity (calc.)" := OutboundQuantity_LT."Qty. to distribute";
                            InboundQuantity_LT.Quantity := OutboundQuantity_LT."Qty. to distribute";
                            InboundQuantity_LT.Size := OutboundQuantity_LT.Size;
                            InboundQuantity_LT."Variant Code" := OutboundQuantity_LT."Variant Code";
                            InboundQuantity_LT."Sales Rate Colour To-Loc." := ColourToLocation_LT."Sales Rate Colour To-Loc.";
                            InboundQuantity_LT.Indentation := 0;    // colour is top level
                            InboundQuantity_LT.Insert();

                            ColourToLocation2_LT.Reset();
                            ColourToLocation2_LT.SetRange("Document No.", ColourToLocation_LT."Document No.");
                            ColourToLocation2_LT.SetRange("Item No.", ColourToLocation_LT."Item No.");
                            ColourToLocation2_LT.SetRange("To-Location Code", ColourToLocation_LT."To-Location Code");

                            BETFNRestackingOutbound.Reset();
                            BETFNRestackingOutbound.SetRange("Document No.", OutboundQuantity_LT."Document No.");
                            BETFNRestackingOutbound.SetRange("Item No.", OutboundQuantity_LT."Item No.");
                            BETFNRestackingOutbound.SetRange(Colour, OutboundQuantity_LT.Colour);
                            BETFNRestackingOutbound.SetRange("From-Location Code", OutboundQuantity_LT."From-Location Code");
                            BETFNRestackingOutbound.SetFilter("Variant Code", '<>%1', '');

                            BETFNRestackingOutbound.FindSet(false);   // must exist

                            repeat
                                ColourToLocation2_LT.SetRange("Variant Code", BETFNRestackingOutbound."Variant Code");
                                ColourToLocation2_LT.FindFirst();
                                LineNo_L += 10000;
                                Clear(InboundQuantity_LT);
                                InboundQuantity_LT."Document No." := RestackingHeader_PT."No.";
                                InboundQuantity_LT."Line No." := LineNo_L;
                                InboundQuantity_LT."Split Line No." := InboundQuantity_LT."Line No.";
                                InboundQuantity_LT."From-Location Code" := BETFNRestackingOutbound."From-Location Code";
                                InboundQuantity_LT."To-Location Code" := RestackToLocation_LT."To-Location Code";
                                InboundQuantity_LT."Item No." := BETFNRestackingOutbound."Item No.";
                                InboundQuantity_LT."Item No. 2" := BETFNRestackingOutbound."Item No. 2";
                                InboundQuantity_LT."Size Run" := BETFNRestackingOutbound."Size Run";
                                InboundQuantity_LT.Colour := BETFNRestackingOutbound.Colour;
                                InboundQuantity_LT."Quantity (calc.)" := BETFNRestackingOutbound."Qty. to distribute";
                                InboundQuantity_LT.Quantity := BETFNRestackingOutbound."Qty. to distribute";
                                InboundQuantity_LT.Size := BETFNRestackingOutbound.Size;
                                InboundQuantity_LT."Variant Code" := BETFNRestackingOutbound."Variant Code";
                                InboundQuantity_LT."Sales Rate Colour To-Loc." := ColourToLocation2_LT."Sales Rate Colour To-Loc.";
                                InboundQuantity_LT.Indentation := 1;    // size is second level
                                InboundQuantity_LT.Insert();
                            until BETFNRestackingOutbound.Next() = 0;
                        end;
                    until (ColourToLocation_LT.Next() = 0) or MaxInboundOk_L;
                DialogMgt_LC.UpdateDialog(0);
            until OutboundQuantity_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();

            RestackToLocation_LT.Reset();
            RestackToLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
            RestackToLocation_LT.FindSet();
            repeat
                if RestackToLocation_LT."Min. inbound Qty." > 0 then begin
                    RestackToLocation_LT.CalcFields("Inbound Qty.");
                    if RestackToLocation_LT."Inbound Qty." < RestackToLocation_LT."Min. inbound Qty." then begin
                        InboundQuantity_LT.Reset();
                        InboundQuantity_LT.SetCurrentKey("To-Location Code");
                        InboundQuantity_LT.SetRange("Document No.", RestackToLocation_LT."Document No.");
                        InboundQuantity_LT.SetRange("To-Location Code", RestackToLocation_LT."To-Location Code");
                        if InboundQuantity_LT.FindSet(true) then
                            repeat
                                InboundQuantity_LT.Validate("To Ignore", true);
                                InboundQuantity_LT.Modify();
                            until InboundQuantity_LT.Next() = 0;
                    end;
                end;
            until RestackToLocation_LT.Next() = 0;
        end else
            Error(NoColourPerlOcationLines_Err);

        RestackingHeader_PT.Get(RestackingHeader_PT."No.");
        RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::"Inbound Qty. calc.");
        RestackingHeader_PT.Modify();

    end;

    procedure ReleaseForScan(var RestackingHeader_PT: Record "BET FN Restacking Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        TransferQty_LT: Record "BET FN Restacking Inbound";
        ScanRequest2_LT: Record "BET FN Restacking Scan Request";
        ScanRequest_LT: Record "BET FN Restacking Scan Request";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        CreateScanRequests_Lbl: Label 'Create Scan Requests';
        ReleaseDocForScan_Qst: Label 'Would you like to release the document for scan?';
        ScanRequestsExist_Err: Label 'Scan requests exists!';
    begin
        if not ConfirmManagement.GetResponse(ReleaseDocForScan_Qst, false) then
            exit;

        RestackingHeader_PT.TestField(RestackingHeader_PT.Status, RestackingHeader_PT.Status::"Inbound Qty. calc.");

        ScanRequest_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        if not ScanRequest_LT.IsEmpty() then
            Error(ScanRequestsExist_Err);

        FashionSetup_LT.Get();
        if FashionSetup_LT."Restacking Scan Nos." = '' then
            BETFNHelpersSetup.TestFashionSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Restacking Scan Nos."));

        TransferQty_LT.Reset();
        TransferQty_LT.SetRange("Document No.", RestackingHeader_PT."No.");
        TransferQty_LT.SetRange("To Ignore", false);
        TransferQty_LT.SetFilter("Variant Code", '');    // only sizes
        TransferQty_LT.FindSet();

        DialogMgt_LC.OpenDialog(TransferQty_LT.Count(), CreateScanRequests_Lbl);

        repeat
            // da hier verschiedene Lagerorte an verschiedene Lagerorte schicken können
            if not ScanRequest_LT.Get(TransferQty_LT."Document No.",
                                      TransferQty_LT."From-Location Code",
                                      TransferQty_LT."To-Location Code") then begin

                ScanRequest_LT.Init();
                ScanRequest_LT."Document No." := RestackingHeader_PT."No.";
                ScanRequest_LT.Validate("From Location Code", TransferQty_LT."From-Location Code");
                ScanRequest_LT.Validate("To Location Code", TransferQty_LT."To-Location Code");

                ScanRequest2_LT.Reset();
                // Teilbelegnr. finden
                ScanRequest2_LT.Init();
                ScanRequest2_LT."No. Series" := FashionSetup_LT."Restacking Scan Nos.";
                NoSeriesMgt_LC.InitSeries(ScanRequest2_LT."No. Series",
                                          ScanRequest2_LT."No. Series",
                                          WorkDate(),
                                          ScanRequest2_LT."Sub Document No.",
                                          ScanRequest2_LT."No. Series");

                ScanRequest_LT."No. Series" := ScanRequest2_LT."No. Series";
                ScanRequest_LT."Sub Document No." := ScanRequest2_LT."Sub Document No.";
                ScanRequest_LT.Insert(true);

            end;

            DialogMgt_LC.UpdateDialog(0);
        until TransferQty_LT.Next() = 0;

        DialogMgt_LC.CloseDialog();

        RestackingHeader_PT.Get(RestackingHeader_PT."No.");
        RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::Released);
        RestackingHeader_PT.Modify();

    end;

    procedure FinishDocument(var RestackingHeader_PT: Record "BET FN Restacking Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        FinishDoc_Qst: Label 'Would you like to finish the document?';
    begin
        if not ConfirmManagement.GetResponse(FinishDoc_Qst, false) then
            exit;
        RestackingHeader_PT.TestField(RestackingHeader_PT.Status, RestackingHeader_PT.Status::Released);
        RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::Finished);
        RestackingHeader_PT.Modify();

    end;

    procedure GetFromLocationFilter(DocumentNo_P: Code[20]) LocationFilter_R: Text[1024]
    var
        RestackingLocation_LT: Record "BET FN Restacking From-Loc.";
    begin
        RestackingLocation_LT.Reset();
        RestackingLocation_LT.SetRange(RestackingLocation_LT."Document No.", DocumentNo_P);
        if RestackingLocation_LT.FindSet() then
            repeat
                if StrLen(LocationFilter_R) + StrLen(RestackingLocation_LT."From-Location Code") + 1 < 1024 then
                    LocationFilter_R := LocationFilter_R + RestackingLocation_LT."From-Location Code" + '|'
                else
                    RestackingLocation_LT.Find('+');
            until RestackingLocation_LT.Next() = 0;

        if StrLen(LocationFilter_R) > 0 then
            LocationFilter_R := CopyStr(LocationFilter_R, 1, StrLen(LocationFilter_R) - 1);

    end;

    procedure CalcValues_FromLoc(var RestFromLoc_PT: Record "BET FN Restacking From-Loc."; CalcDate_P: Date)
    begin
        if RestFromLoc_PT."From-Location Code" <> '' then begin
            RestFromLoc_PT."Sales Qty. last 10 Days" := -GetSalesQty(RestFromLoc_PT, CalcDate_P - 10, CalcDate_P);
            RestFromLoc_PT."Sales Qty. last 20 Days" := -GetSalesQty(RestFromLoc_PT, CalcDate_P - 20, CalcDate_P);
            RestFromLoc_PT."Sales Qty. last 30 Days" := -GetSalesQty(RestFromLoc_PT, CalcDate_P - 30, CalcDate_P);
        end else begin
            RestFromLoc_PT."Sales Qty. last 10 Days" := 0;
            RestFromLoc_PT."Sales Qty. last 20 Days" := 0;
            RestFromLoc_PT."Sales Qty. last 30 Days" := 0;
        end;
        CalcSalesMargin(RestFromLoc_PT, CalcDate_P - 30, CalcDate_P, false);

    end;

    procedure GetSalesQty(RestFromLoc_PT: Record "BET FN Restacking From-Loc."; StartDate_P: Date; EndDate_P: Date) Return: Decimal
    var
        BETFNRestackingItemColour: Record "BET FN Restacking Item Colour";
        ValueEntry_LT: Record "Value Entry";
    begin
        RestFromLoc_PT.CalcFields("Attached to Company");
        Return := GetInventoryQty(RestFromLoc_PT."Attached to Company",                  // CompanyName_P
                                  '',                                                    // ItemNo_P
                                  '',                                                    // VariantCode_P
                                  '',                                                    // ColourCode_P
                                  '',                                                    // SizeRun_P
                                  '',                                                    // Size_P
                                  RestFromLoc_PT."From-Location Code",                   // LocationCode_P
                                  true,                                                  // SetItemLederEntryTypeFilter_P
                                  Format(ValueEntry_LT."Item Ledger Entry Type"::Sale),  // ItemLederEntryTypeFilter_P
                                  false,                                                 // SetIsICSaleFilter_P
                                  false,                                                 // IsICSale_P
                                  StartDate_P,                                           // StartDate_P
                                  EndDate_P,                                             // EndDate_P
                                                                                         // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                  '',     // Kreditor Nr.
                                  '',     // Externe PO ID
                                  '',     // Reservierungsnummer LVS
                                  '',     // Qualität Artikel
                                  '',     // Aufmachung
                                  ''      // Alt/Neu
                                  );

        BETFNRestackingItemColour.Reset();
        BETFNRestackingItemColour.SetRange("Document No.", RestFromLoc_PT."Document No.");
        BETFNRestackingItemColour.FindSet(false);
        // Abverkaufszahlen
        repeat
            Return += GetInventoryQty(RestFromLoc_PT."Attached to Company",                  // CompanyName_P
                                    BETFNRestackingItemColour."Item No.",                   // ItemNo_P
                                    '',                                                    // VariantCode_P
                                    BETFNRestackingItemColour.Colour,                      // ColourCode_P
                                    '',                                                    // SizeRun_P
                                    '',                                                    // Size_P
                                    RestFromLoc_PT."From-Location Code",                   // LocationCode_P
                                    true,                                                  // SetItemLederEntryTypeFilter_P
                                    Format(ValueEntry_LT."Item Ledger Entry Type"::Sale),  // ItemLederEntryTypeFilter_P
                                    false,                                                 // SetIsICSaleFilter_P
                                    false,                                                 // IsICSale_P
                                    StartDate_P,                                           // StartDate_P
                                    EndDate_P,                                             // EndDate_P
                                                                                           // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                                    '',     // Kreditor Nr.
                                    '',     // Externe PO ID
                                    '',     // Reservierungsnummer LVS
                                    '',     // Qualität Artikel
                                    '',     // Aufmachung
                                    ''      // Alt/Neu
                                    );
            OnAfterGetInventoryQty(RestFromLoc_PT."From-Location Code", BETFNRestackingItemColour, StartDate_P, EndDate_P, Return);
        until BETFNRestackingItemColour.Next() = 0;

        if Return > 0 then   //Retouren
            Return := 0;
    end;

    procedure CalcSalesMargin(var RestFromLoc_PT: Record "BET FN Restacking From-Loc."; StartDate_P: Date; EndDate_P: Date; ShowMessage_P: Boolean)
    var
        ValueEntry_LT: Record "Value Entry";
        PurchValue_P: Decimal;
        SalesValue_P: Decimal;
        SalesMargin_Lbl: Label 'Sales Margin last 30 Days =\(Sales Value - Purch. Value) / Sales Value * 100\%1 = (%2 - %3) / %2 * 100\\From Date: %4\To Date: %5', Comment = '%1 = "Sales Margin last 30 Days"; %2 = SalesValue_P; %3 = PurchValue_P; %4 = StartDate_P; %5 = EndDate_P';
    begin
        // Handelsspanne der letzten 30 Tage
        RestFromLoc_PT.CalcFields(RestFromLoc_PT."Attached to Company");
        RestFromLoc_PT."Sales Margin last 30 Days" := 0;

        SalesValue_P := 0;
        ValueEntry_LT.Reset();
        ValueEntry_LT.ChangeCompany(RestFromLoc_PT."Attached to Company");
        ValueEntry_LT.SetCurrentKey("Item No.", "BET FN Colour", "Location Code", "Item Ledger Entry Type", "Posting Date", "BET FN Size Run", "BET FN Size", "BET FN Is Intercompany Sale");
        ValueEntry_LT.SetFilter("Location Code", RestFromLoc_PT."From-Location Code");
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
        ValueEntry_LT.SetRange("Posting Date", StartDate_P, EndDate_P);
        ValueEntry_LT.SetRange("BET FN Is Intercompany Sale", false);
        if not ValueEntry_LT.IsEmpty() then begin
            ValueEntry_LT.FindSet();
            repeat
                SalesValue_P += ValueEntry_LT."Sales Amount (Expected)" + ValueEntry_LT."Sales Amount (Actual)";
            until ValueEntry_LT.Next() = 0;
        end;

        ValueEntry_LT.Reset();
        ValueEntry_LT.ChangeCompany(RestFromLoc_PT."Attached to Company");
        ValueEntry_LT.SetCurrentKey("Item No.", "BET FN Colour", "Location Code", "Item Ledger Entry Type", "Posting Date", "BET FN Size Run", "BET FN Size", "BET FN Is Intercompany Sale");
        ValueEntry_LT.SetFilter("Location Code", RestFromLoc_PT."From-Location Code");
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Purchase);
        ValueEntry_LT.SetRange("Posting Date", StartDate_P, EndDate_P);
        ValueEntry_LT.SetRange("BET FN Is Intercompany Sale", false);
        if not ValueEntry_LT.IsEmpty() then begin
            ValueEntry_LT.CalcSums("Cost Amount (Actual)", "Cost Amount (Expected)");
            PurchValue_P := ValueEntry_LT."Cost Amount (Actual)" + ValueEntry_LT."Cost Amount (Expected)";
        end;

        if SalesValue_P > 0 then
            RestFromLoc_PT."Sales Margin last 30 Days" := (SalesValue_P - PurchValue_P) / SalesValue_P * 100;

        if RestFromLoc_PT."Sales Margin last 30 Days" < 0 then
            RestFromLoc_PT."Sales Margin last 30 Days" := 0;

        if ShowMessage_P then
            Message(SalesMargin_Lbl, RestFromLoc_PT."Sales Margin last 30 Days", SalesValue_P, PurchValue_P, StartDate_P, EndDate_P);

    end;

    procedure SplitInboundQty(var RestackingInboundQuantity_PT: Record "BET FN Restacking Inbound")
    var
        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
        RestackingInboundQuantity2_LT: Record "BET FN Restacking Inbound";
        RestackingInboundQuantity3_LT: Record "BET FN Restacking Inbound";
        RestackingInboundQuantity_LT: Record "BET FN Restacking Inbound";
        SaveRecPos_LT: Record "BET FN Restacking Inbound";
        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
        ConfirmManagement: Codeunit "Confirm Management";
        LineNo_L: Integer;
        SplitTransferQty_Qst: Label 'Do you want to split the transfer quantities for %1?', Comment = '%1 = RestackingInboundQuantity_PT."Document No."';
    begin
        SaveRecPos_LT := RestackingInboundQuantity_PT;
        RestackingInboundQuantity_PT.TestField("Document No.");

        if not ConfirmManagement.GetResponse(StrSubstNo(SplitTransferQty_Qst, RestackingInboundQuantity_PT."Document No."), true) then
            exit;

        RestackingScanRequest_LT.SetRange("Document No.", RestackingInboundQuantity_PT."Document No.");
        if not RestackingScanRequest_LT.IsEmpty() then
            Error(ChangeNotAllowed_Err, RestackingInboundQuantity_PT.TableCaption(), RestackingInboundQuantity_PT.GetPosition(), RestackingScanRequest_LT.TableCaption);

        RestackingInboundQuantity_LT.Reset();
        RestackingInboundQuantity_LT.SetRange("Document No.", RestackingInboundQuantity_PT."Document No.");
        RestackingInboundQuantity_LT.SetRange("Variant Code", '');  // only colour lines here

        if RestackingInboundQuantity_LT.FindSet(true) then begin
            RestackingInboundQuantity2_LT.SetRange("Document No.", RestackingInboundQuantity_PT."Document No.");

            if RestackingInboundQuantity2_LT.FindLast() then
                LineNo_L := RestackingInboundQuantity2_LT."Line No.";

            repeat
                if (RestackingInboundQuantity_LT."Add. To-Location Code" <> '') and
                      (RestackingInboundQuantity_LT."To Ignore" = false) and
                      (RestackingInboundQuantity_PT.Quantity > 1) then begin
                    LineNo_L += 10000;
                    RestackingInboundQuantity2_LT := RestackingInboundQuantity_LT;
                    RestackingInboundQuantity2_LT."Line No." := LineNo_L;
                    RestackingInboundQuantity2_LT."To-Location Code" := RestackingInboundQuantity_LT."Add. To-Location Code";
                    RestackingInboundQuantity2_LT."Add. To-Location Code" := '';
                    RestackingInboundQuantity2_LT.Comment := '';

                    if RestackingInboundQuantity2_LT."Split Line No." = 0 then
                        RestackingInboundQuantity2_LT."Split Line No." := RestackingInboundQuantity_LT."Line No.";

                    RestackingInboundQuantity2_LT.Insert();

                    RestackingInboundQuantity3_LT := RestackingInboundQuantity_LT;
                    RestackingInboundQuantity3_LT."Add. To-Location Code" := '';
                    RestackingInboundQuantity3_LT.Validate("To Ignore", false);
                    RestackingInboundQuantity3_LT.Modify();

                    BETFNRestackingInbound.Reset();
                    BETFNRestackingInbound.SetRange("Document No.", RestackingInboundQuantity_LT."Document No.");
                    BETFNRestackingInbound.SetRange("Item No.", RestackingInboundQuantity_LT."Item No.");
                    BETFNRestackingInbound.SetRange(Colour, RestackingInboundQuantity_LT.Colour);
                    BETFNRestackingInbound.SetRange("From-Location Code", RestackingInboundQuantity_LT."From-Location Code");
                    BETFNRestackingInbound.SetRange("To-Location Code", RestackingInboundQuantity_LT."To-Location Code");
                    BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', '');

                    BETFNRestackingInbound.FindSet(true); // must exist

                    repeat
                        if (BETFNRestackingInbound."To Ignore" = false) and (BETFNRestackingInbound.Quantity > 1) then begin
                            LineNo_L += 10000;
                            RestackingInboundQuantity2_LT := BETFNRestackingInbound;
                            RestackingInboundQuantity2_LT."Line No." := LineNo_L;
                            RestackingInboundQuantity2_LT."To-Location Code" := RestackingInboundQuantity_LT."Add. To-Location Code";
                            RestackingInboundQuantity2_LT."Add. To-Location Code" := '';
                            RestackingInboundQuantity2_LT.Comment := '';

                            if RestackingInboundQuantity2_LT."Split Line No." = 0 then
                                RestackingInboundQuantity2_LT."Split Line No." := BETFNRestackingInbound."Line No.";

                            RestackingInboundQuantity2_LT.Insert();

                            RestackingInboundQuantity3_LT := BETFNRestackingInbound;
                            RestackingInboundQuantity3_LT.Validate("To Ignore", false);
                            RestackingInboundQuantity3_LT.Modify();
                        end;
                    until BETFNRestackingInbound.Next() = 0;
                end;

                RestackingInboundQuantity2_LT.Get(RestackingInboundQuantity_LT."Document No.", RestackingInboundQuantity_LT."Line No.");
                if RestackingInboundQuantity2_LT."Add. To-Location Code" <> '' then begin
                    RestackingInboundQuantity2_LT."Add. To-Location Code" := '';
                    RestackingInboundQuantity2_LT.Modify();
                end;
            until RestackingInboundQuantity_LT.Next() = 0;
        end;

        RestackingInboundQuantity_PT.Get(SaveRecPos_LT."Document No.", SaveRecPos_LT."Line No.");
    end;

    procedure ChangeInboundLocation(var RestackingInboundQuantity_PT: Record "BET FN Restacking Inbound")
    var
        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
        BETFNRestackingInbound2: Record "BET FN Restacking Inbound";
        RestackingInboundQuantity_LT: Record "BET FN Restacking Inbound";
        SaveRecPos_LT: Record "BET FN Restacking Inbound";
        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
        ConfirmManagement: Codeunit "Confirm Management";
        ChangeInboundLocation_Qst: Label 'Do you want to change the inbound locations for %1?', Comment = '%1 = RestackingInboundQuantity_PT."Document No."';
    begin
        SaveRecPos_LT := RestackingInboundQuantity_PT;
        RestackingInboundQuantity_PT.TestField(RestackingInboundQuantity_PT."Document No.");
        if not ConfirmManagement.GetResponse(StrSubstNo(ChangeInboundLocation_Qst, RestackingInboundQuantity_PT."Document No."), true) then
            exit;

        RestackingScanRequest_LT.Reset();
        RestackingScanRequest_LT.SetRange("Document No.", RestackingInboundQuantity_PT."Document No.");

        if not RestackingScanRequest_LT.IsEmpty() then
            Error(ChangeNotAllowed_Err, RestackingInboundQuantity_PT.TableCaption(), RestackingInboundQuantity_PT.GetPosition(), RestackingScanRequest_LT.TableCaption);

        RestackingInboundQuantity_LT.Reset();
        RestackingInboundQuantity_LT.SetRange("Document No.", RestackingInboundQuantity_PT."Document No.");
        RestackingInboundQuantity_LT.SetRange("Variant Code", '');   // only colour lines here

        if RestackingInboundQuantity_LT.FindSet(true) then
            repeat
                if (RestackingInboundQuantity_LT."Add. To-Location Code" <> '') and (RestackingInboundQuantity_LT."To Ignore" = false) then begin
                    BETFNRestackingInbound := RestackingInboundQuantity_LT;
                    BETFNRestackingInbound.Validate("To-Location Code", RestackingInboundQuantity_LT."Add. To-Location Code");
                    BETFNRestackingInbound."Add. To-Location Code" := '';
                    BETFNRestackingInbound.Modify();

                    BETFNRestackingInbound.Reset();
                    BETFNRestackingInbound.SetRange("Document No.", RestackingInboundQuantity_LT."Document No.");
                    BETFNRestackingInbound.SetRange("Item No.", RestackingInboundQuantity_LT."Item No.");
                    BETFNRestackingInbound.SetRange(Colour, RestackingInboundQuantity_LT.Colour);
                    BETFNRestackingInbound.SetRange("From-Location Code", RestackingInboundQuantity_LT."From-Location Code");
                    BETFNRestackingInbound.SetRange("To-Location Code", RestackingInboundQuantity_LT."To-Location Code");
                    BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', '');

                    BETFNRestackingInbound.FindSet(true); // must exist

                    repeat
                        if BETFNRestackingInbound."To Ignore" = false then begin
                            BETFNRestackingInbound2 := BETFNRestackingInbound;
                            BETFNRestackingInbound2.Validate("To-Location Code", RestackingInboundQuantity_LT."Add. To-Location Code");
                            BETFNRestackingInbound2."Add. To-Location Code" := '';
                            BETFNRestackingInbound2.Modify();
                        end;
                    until BETFNRestackingInbound.Next() = 0;

                end;
            until RestackingInboundQuantity_LT.Next() = 0;

        RestackingInboundQuantity_PT.Get(SaveRecPos_LT."Document No.", SaveRecPos_LT."Line No.");
    end;

    procedure UpdateAvqToLocation(RestackingHeader_PT: Record "BET FN Restacking Header"; ColourToLocation_PT: Record "BET FN Restacking Col. To-Loc.")
    begin
        if (ColourToLocation_PT."Starting Date Sales Rate" <> RestackingHeader_PT."Starting Date Sales Rate") or
                  (ColourToLocation_PT."Ending Date Sales Rate" <> RestackingHeader_PT."Ending Date Sales Rate") then begin
            ColourToLocation_PT."Starting Date Sales Rate" := RestackingHeader_PT."Starting Date Sales Rate";
            ColourToLocation_PT."Ending Date Sales Rate" := RestackingHeader_PT."Ending Date Sales Rate";
            // AVQ der Farbe
            if ColourToLocation_PT."Ending Date Sales Rate" = 0D then
                ColourToLocation_PT."Ending Date Sales Rate" := WorkDate();

            ColourToLocation_PT."Sales Rate Colour To-Loc." :=
                CalcAVQ(ColourToLocation_PT."To-Company",
                        // Mandant
                        ColourToLocation_PT."Item No.",
                        // Artikel Nr.
                        ColourToLocation_PT.Colour,
                        // Farbcode
                        ColourToLocation_PT."Size Run",
                        // Größengang
                        ColourToLocation_PT.Size,
                        // Größe
                        ColourToLocation_PT."To-Location Code",
                        // Lagerort
                        false,
                        // Is IC Sale Filter Ja/Nein
                        false,
                        // Is IC Sale Filter
                        ColourToLocation_PT."Starting Date Sales Rate",
                        // Startdatum
                        ColourToLocation_PT."Ending Date Sales Rate",
                        // Enddatum
                        // - aktuell ausschließlich Retail Fkt., so dass hier nur leere Parameter übergeben werden können
                        '',
                        // Kreditor Nr.
                        '',
                        // Externe PO ID
                        '',
                        // Reservierungsnummer LVS
                        '',
                        // Qualität Artikel
                        '',
                        // Aufmachung
                        '',
                        // Alt/Neu
                        false);
            ColourToLocation_PT.Modify();

        end;
    end;

    procedure UpdateToSeq_OutQty(RestackingHeader_PT: Record "BET FN Restacking Header"; OutboundQuantity_PT: Record "BET FN Restacking Outbound")
    var
        BETFNRestackingColToLoc: Record "BET FN Restacking Col. To-Loc.";
        ColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
        Seqence_L: Integer;
    begin
        ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", OutboundQuantity_PT."Document No.");
        ColourToLocation_LT.SetRange(ColourToLocation_LT."Item No.", OutboundQuantity_PT."Item No.");
        ColourToLocation_LT.SetRange(ColourToLocation_LT.Colour, OutboundQuantity_PT.Colour);
        if ColourToLocation_LT.FindSet() then
            repeat
                UpdateAvqToLocation(RestackingHeader_PT, ColourToLocation_LT);
            until ColourToLocation_LT.Next() = 0;

        ColourToLocation_LT.SetCurrentKey(ColourToLocation_LT."Sales Rate Colour To-Loc.");
        ColourToLocation_LT.SetRange("Variant Code", '');    // only colour lines here
        ColourToLocation_LT.Ascending(false);

        if ColourToLocation_LT.FindSet(true) then
            repeat
                Seqence_L += 10;
                ColourToLocation_LT.Sequence := Seqence_L;
                ColourToLocation_LT.Modify();

                BETFNRestackingColToLoc.Reset();
                BETFNRestackingColToLoc.SetRange("Document No.", ColourToLocation_LT."Document No.");
                BETFNRestackingColToLoc.SetRange("Item No.", ColourToLocation_LT."Item No.");
                BETFNRestackingColToLoc.SetRange(Colour, ColourToLocation_LT.Colour);
                BETFNRestackingColToLoc.SetRange("To-Location Code", ColourToLocation_LT."To-Location Code");
                BETFNRestackingColToLoc.SetFilter("Variant Code", '<>%1', '');
                BETFNRestackingColToLoc.ModifyAll(Sequence, ColourToLocation_LT.Sequence);
            until ColourToLocation_LT.Next() = 0;
    end;

    procedure UpdateToSeq_AllLines(RestackingHeader_PT: Record "BET FN Restacking Header"; ShowDialog_P: Boolean)
    var
        BETFNRestackingColToLoc: Record "BET FN Restacking Col. To-Loc.";
        ColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        Count_L: Integer;
        Seqence_L: Integer;
        CalcSalesQuote_Lbl: Label 'Calculate sales quote...\';
        CalcSequence_Lbl: Label 'Calculate sequence...\';
    begin
        ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", RestackingHeader_PT."No.");
        if ColourToLocation_LT.FindSet() then begin
            if ShowDialog_P then begin
                Count_L := ColourToLocation_LT.Count();
                Dialog_LC.OpenDialog(Count_L, CalcSalesQuote_Lbl);
            end;
            repeat
                if ShowDialog_P then
                    Dialog_LC.UpdateDialog(0);
                UpdateAvqToLocation(RestackingHeader_PT, ColourToLocation_LT);
            until ColourToLocation_LT.Next() = 0;
            if ShowDialog_P then
                Dialog_LC.CloseDialog();
        end;

        ColourToLocation_LT.Reset();
        ColourToLocation_LT.SetCurrentKey(ColourToLocation_LT."Sales Rate Colour To-Loc.");
        ColourToLocation_LT.Ascending(false);
        ColourToLocation_LT.SetRange(ColourToLocation_LT."Document No.", RestackingHeader_PT."No.");
        ColourToLocation_LT.SetRange("Variant Code", '');    // only colours
        if ColourToLocation_LT.FindSet(true) then begin
            if ShowDialog_P then
                Dialog_LC.OpenDialog(Count_L, CalcSequence_Lbl);
            repeat
                if ShowDialog_P then
                    Dialog_LC.UpdateDialog(0);
                Seqence_L += 10;
                ColourToLocation_LT.Sequence := Seqence_L;
                ColourToLocation_LT.Modify();

                BETFNRestackingColToLoc.Reset();
                BETFNRestackingColToLoc.SetRange("Document No.", ColourToLocation_LT."Document No.");
                BETFNRestackingColToLoc.SetRange("Item No.", ColourToLocation_LT."Item No.");
                BETFNRestackingColToLoc.SetRange(Colour, ColourToLocation_LT.Colour);
                BETFNRestackingColToLoc.SetRange("To-Location Code", ColourToLocation_LT."To-Location Code");
                BETFNRestackingColToLoc.SetFilter("Variant Code", '<>%1', '');

                BETFNRestackingColToLoc.ModifyAll(Sequence, ColourToLocation_LT.Sequence);
            until ColourToLocation_LT.Next() = 0;
            if ShowDialog_P then
                Dialog_LC.CloseDialog();
        end;

    end;

    procedure GetOutboundQty(FromLocation_PT: Record "BET FN Restacking From-Loc."; OutboundQuantity_PT: Record "BET FN Restacking Outbound") DistrQty_R: Decimal
    begin
        FromLocation_PT.TestField("Document No.");
        FromLocation_PT.TestField("From-Location Code");
        DistrQty_R := OutboundQuantity_PT."Outbound Qty. (calc.)";
        if FromLocation_PT."Max. outbound Qty." > 0 then begin                                // max. Abgabemenge beachten
            FromLocation_PT.CalcFields("Outbound Qty.");
            if (FromLocation_PT."Outbound Qty." - OutboundQuantity_PT."Qty. to distribute") < FromLocation_PT."Max. outbound Qty." then begin
                if (FromLocation_PT."Outbound Qty." + DistrQty_R - OutboundQuantity_PT."Qty. to distribute") > FromLocation_PT."Max. outbound Qty." then
                    DistrQty_R := FromLocation_PT."Max. outbound Qty." - FromLocation_PT."Outbound Qty." + OutboundQuantity_PT."Qty. to distribute";
            end else
                DistrQty_R := 0;
        end;
    end;

    procedure GetInventoryQty(Company_P: Text[30]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; ColourCode_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]; LocationFilter_P: Text[1024]; SetItemLederEntryTypeFilter_P: Boolean; ItemLederEntryTypeFilter_P: Text[1024]; SetIsICSaleFilter_P: Boolean; IsICSale_P: Boolean; StartDate_P: Date; EndDate_P: Date; ForVendorNo_P: Code[20]; ForPOID_P: Code[20]; ForReservationNoLVS_P: Code[20]; ForQuality_P: Code[10]; ForConditioning_P: Code[20]; ForOldNew_P: Code[10]) Quantity_RP: Decimal
    var
        ValueEntry_LT: Record "Value Entry";
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
    begin
        if Company_P in ['', CompanyName()] then begin
            // Query um Bestand aus diesem Mandanten rechnen zu können
            Clear(InventoryPerLocation_LQ);

            InventoryPerLocation_LQ.SetRange(Item_No_QF, ItemNo_P);
            if VariantCode_P <> '' then
                InventoryPerLocation_LQ.SetRange(Variant_Code_QF, VariantCode_P)
            else begin
                if ColourCode_P <> '' then InventoryPerLocation_LQ.SetRange(Colour_QF, ColourCode_P);
                if SizeRun_P <> '' then InventoryPerLocation_LQ.SetRange(Size_Run_QF, SizeRun_P);
                if Size_P <> '' then InventoryPerLocation_LQ.SetRange(Size_QF, Size_P);
            end;

            InventoryPerLocation_LQ.SetFilter(Location_Code_QF, LocationFilter_P);

            if SetItemLederEntryTypeFilter_P then
                InventoryPerLocation_LQ.SetFilter(Item_Ledger_Entry_Type_QF, ItemLederEntryTypeFilter_P);

            case true of
                (StartDate_P <> 0D) and (EndDate_P <> 0D):
                    InventoryPerLocation_LQ.SetRange(Date_Filter, StartDate_P, EndDate_P);
                (StartDate_P = 0D) and (EndDate_P <> 0D):
                    InventoryPerLocation_LQ.SetFilter(Date_Filter, '..%1', EndDate_P);
                (StartDate_P <> 0D) and (EndDate_P = 0D):
                    InventoryPerLocation_LQ.SetFilter(Date_Filter, '%1..', StartDate_P);
            end;

            InventoryPerLocation_LQ.Open();
            while InventoryPerLocation_LQ.Read() do
                Quantity_RP += InventoryPerLocation_LQ.InventoryQty_Sum;

            InventoryPerLocation_LQ.Close();
        end else begin
            // Wertposten u. keine Query u. Bestand aus anderen Mandanten rechnen zu können
            ValueEntry_LT.Reset();
            ValueEntry_LT.ChangeCompany(Company_P);
            ValueEntry_LT.SetRange(ValueEntry_LT."Item No.", ItemNo_P);

            if VariantCode_P <> '' then
                ValueEntry_LT.SetRange(ValueEntry_LT."Variant Code", VariantCode_P)
            else begin
                if ColourCode_P <> '' then ValueEntry_LT.SetRange(ValueEntry_LT."BET FN Colour", ColourCode_P);
                if SizeRun_P <> '' then ValueEntry_LT.SetRange(ValueEntry_LT."BET FN Size Run", SizeRun_P);
                if Size_P <> '' then ValueEntry_LT.SetRange(ValueEntry_LT."BET FN Size", Size_P);
            end;
            ValueEntry_LT.SetFilter(ValueEntry_LT."Location Code", LocationFilter_P);

            if SetItemLederEntryTypeFilter_P then
                ValueEntry_LT.SetFilter(ValueEntry_LT."Item Ledger Entry Type", ItemLederEntryTypeFilter_P);


            if SetIsICSaleFilter_P then
                ValueEntry_LT.SetRange(ValueEntry_LT."BET FN Is Intercompany Sale", IsICSale_P);

            case true of
                (StartDate_P <> 0D) and (EndDate_P <> 0D):
                    ValueEntry_LT.SetRange(ValueEntry_LT."Posting Date", StartDate_P, EndDate_P);
                (StartDate_P = 0D) and (EndDate_P <> 0D):
                    ValueEntry_LT.SetFilter(ValueEntry_LT."Posting Date", '..%1', EndDate_P);
                (StartDate_P <> 0D) and (EndDate_P = 0D):
                    ValueEntry_LT.SetFilter(ValueEntry_LT."Posting Date", '%1..', StartDate_P);
            end;

            if not ValueEntry_LT.IsEmpty() then
                ValueEntry_LT.CalcSums(ValueEntry_LT."Item Ledger Entry Quantity");

            Quantity_RP := ValueEntry_LT."Item Ledger Entry Quantity";
        end;
    end;

    procedure CalcAVQ(CompanyName_P: Text[30]; ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]; LocationCode_P: Text[1024]; SetIsICSaleFilter_P: Boolean; IsICSale_P: Boolean; StartDate_P: Date; EndDate_P: Date; ForVendorNo_P: Code[20]; ForPOID_P: Code[20]; ForReservationNoLVS_P: Code[20]; ForQuality_P: Code[10]; ForConditioning_P: Code[20]; ForOldNew_P: Code[10]; SuspendRound_P: Boolean): Decimal
    var
        ItemVariant: Record "Item Variant";
        ValueEntry_LT: Record "Value Entry";
        AVQ_L: Decimal;
        Inventory_L: Decimal;
        Sale_L: Decimal;
    begin
        AVQ_L := 0;
        //Verkauf Menge
        Sale_L := 0;

        if Size_P <> '' then begin
            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", ItemNo_P);
            ItemVariant.SetRange("BET FN Colour", ColourCode_P);
            ItemVariant.SetRange("BET FN Size Run", SizeRun_P);
            ItemVariant.SetRange("BET FN Size", Size_P);
            ItemVariant.FindFirst();    // must exist
        end else
            Clear(ItemVariant);

        Sale_L := -GetInventoryQty(CompanyName_P,                                          // CompanyName_P (Text30)
                                   ItemNo_P,                                               // ItemNo_P (Code20)
                                   ItemVariant.Code,                                       // VariantCode (Code10)
                                   ColourCode_P,                                           // ColourCode_P (Code10)
                                   SizeRun_P,                                              // SizeRun_P (Code10)
                                   Size_P,                                                 // Size_P (Code10)
                                   LocationCode_P,                                         // LocationCode_P (Text1024)
                                   true,                                                   // SetItemLederEntryTypeFilter_P (Boolean)
                                   Format(ValueEntry_LT."Item Ledger Entry Type"::Sale),   // ItemLederEntryTypeFilter_P (Text1024)
                                   false,                                                  // SetIsICSaleFilter_P (Boolean)
                                   false,                                                  // IsICSale_P (Boolean)
                                   StartDate_P,                                            // StartDate_P (Date)
                                   EndDate_P,                                              // EndDate_P (Date)
                                   ForVendorNo_P,
                                   ForPOID_P,
                                   ForReservationNoLVS_P,
                                   ForQuality_P,
                                   ForConditioning_P,
                                   ForOldNew_P);

        //Bestand zum Datumsende! der Periode
        Inventory_L := 0;
        Inventory_L := GetInventoryQty(CompanyName_P,
                                       ItemNo_P,
                                       ItemVariant.Code,
                                       ColourCode_P,
                                       SizeRun_P,
                                       Size_P,
                                       LocationCode_P,
                                       false,                                             // SetItemLederEntryTypeFilter_P (Boolean)
                                       '',                                                // ItemLederEntryTypeFilter_P (Text1024)
                                       false,                                             // SetIsICSaleFilter_P (Boolean)
                                       false,                                             // IsICSale_P (Boolean)
                                       0D,                                                // StartDate_P (Date)
                                       EndDate_P,
                                       ForVendorNo_P,
                                       ForPOID_P,
                                       ForReservationNoLVS_P,
                                       ForQuality_P,
                                       ForConditioning_P,
                                       ForOldNew_P);

        if (Inventory_L + Sale_L) > 0 then
            AVQ_L := Sale_L / (Sale_L + Inventory_L);

        if not SuspendRound_P then
            AVQ_L := Round(AVQ_L, 0.01);

        exit(AVQ_L);
    end;

    procedure "---Status---"()
    begin
    end;

    procedure ResetStatus(var RestackingHeader_PT: Record "BET FN Restacking Header")
    var
        TransferQty_LT: Record "BET FN Restacking Inbound";
        ColourFromLocation_LT: Record "BET FN Restacking Outbound";
        RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
        ConfirmManagement: Codeunit "Confirm Management";
        CanceledByUser_Err: Label 'Canceled by User!';
        DeleteExistingScanRequests_Qst: Label 'Scan Request exists. Would you like to delete the existing values?';
        DeleteExistingTransferProposals_Qst: Label 'Transfer Proposals exists. Would you like to delete the existing values?';
        ResetStatus_Qst: Label 'Would you like to reset the status?';
        ResetStatusNotAllowed_Err: Label 'Reset Status not allowed.';
    begin
        if RestackingHeader_PT.Status = RestackingHeader_PT.Status::Open then
            exit;

        if not ConfirmManagement.GetResponse(ResetStatus_Qst, false) then
            exit;

        case RestackingHeader_PT.Status of
            RestackingHeader_PT.Status::Prepared:
                /*
                RestackingItemColour_LT.Reset();
                RestackingItemColour_LT.SetRange("Document No.", "No.");
                RestackingItemColour_LT.DeleteAll(true);

                FromLocation_LT.Reset();
                FromLocation_LT.SetRange("Document No.", "No.");
                FromLocation_LT.DeleteAll(true);

                ToLocation_LT.Reset();
                ToLocation_LT.SetRange("Document No.", "No.");
                ToLocation_LT.DeleteAll(true);
                */
                if SetStatus(RestackingHeader_PT) then
                    RestackingHeader_PT.Modify();
            RestackingHeader_PT.Status::"Outbound Qty. calc.":
                begin
                    ColourFromLocation_LT.Reset();
                    ColourFromLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    ColourFromLocation_LT.DeleteAll();

                    RestackingHeader_PT."Update outbound Qty. Date" := 0D;
                    RestackingHeader_PT."Update outbound Qty. Time" := 0T;
                    RestackingHeader_PT."Update outbound by user" := '';

                    RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::Prepared);
                    RestackingHeader_PT.Modify();
                end;
            RestackingHeader_PT.Status::"Inbound Qty. calc.":
                begin
                    if not ConfirmManagement.GetResponse(DeleteExistingTransferProposals_Qst, false) then
                        Error(CanceledByUser_Err);

                    TransferQty_LT.Reset();
                    TransferQty_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    TransferQty_LT.DeleteAll(true);

                    RestackingHeader_PT."Update inbound Qty. Date" := 0D;
                    RestackingHeader_PT."Update inbound Qty. Time" := 0T;
                    RestackingHeader_PT."Update inbound by user" := '';

                    RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::"Outbound Qty. calc.");
                    RestackingHeader_PT.Modify();
                end;
            RestackingHeader_PT.Status::Released:
                begin
                    if not ConfirmManagement.GetResponse(DeleteExistingScanRequests_Qst, false) then
                        Error(CanceledByUser_Err);

                    RestackingScanRequest_LT.Reset();
                    RestackingScanRequest_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    RestackingScanRequest_LT.SetRange("Requestlist Printed", true);
                    if not RestackingScanRequest_LT.IsEmpty() then
                        Error(ResetStatusNotAllowed_Err);

                    RestackingScanRequest_LT.SetRange("Requestlist Printed");
                    RestackingScanRequest_LT.DeleteAll(true);

                    RestackingHeader_PT."Released Date" := 0D;
                    RestackingHeader_PT."Released Time" := 0T;
                    RestackingHeader_PT."Released by user" := '';

                    RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::"Inbound Qty. calc.");
                    RestackingHeader_PT.Modify();
                end;
            RestackingHeader_PT.Status::Finished:
                begin
                    RestackingScanRequest_LT.Reset();
                    RestackingScanRequest_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    RestackingScanRequest_LT.ModifyAll("Document finished", false);

                    RestackingHeader_PT."Finished Date" := 0D;
                    RestackingHeader_PT."Finished Time" := 0T;
                    RestackingHeader_PT."Finished by user" := '';

                    RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::Released);
                    RestackingHeader_PT.Modify();
                end;
            else
                Error(ResetStatusNotAllowed_Err);
        end;

    end;

    procedure SetStatus(var RestackingHeader_PT: Record "BET FN Restacking Header"): Boolean
    var
        RestackingFromLocation_LT: Record "BET FN Restacking From-Loc.";
        RestackingItemColour_LT: Record "BET FN Restacking Item Colour";
        RestackingToLocation_LT: Record "BET FN Restacking To-Loc.";
    begin
        case RestackingHeader_PT.Status of
            RestackingHeader_PT.Status::Open:
                begin
                    RestackingItemColour_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    RestackingFromLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    RestackingToLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    if (not RestackingItemColour_LT.IsEmpty()) and
                          (not RestackingFromLocation_LT.IsEmpty()) and
                          (not RestackingToLocation_LT.IsEmpty())
                    then begin
                        RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::Prepared);
                        exit(true);
                    end;
                end;
            RestackingHeader_PT.Status::Prepared:
                begin
                    RestackingItemColour_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    RestackingFromLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    RestackingToLocation_LT.SetRange("Document No.", RestackingHeader_PT."No.");
                    if (RestackingItemColour_LT.IsEmpty()) or
                          (RestackingFromLocation_LT.IsEmpty()) or
                          (RestackingToLocation_LT.IsEmpty())
                    then begin
                        RestackingHeader_PT.Validate(RestackingHeader_PT.Status, RestackingHeader_PT.Status::Open);
                        exit(true);
                    end;
                end;
            else
                ;
        end;
    end;

    procedure CalcFinishedPercent(RestackingHeader_PT: Record "BET FN Restacking Header"): Decimal
    begin
        RestackingHeader_PT.CalcFields(RestackingHeader_PT."No. of Loc. To Scan");
        RestackingHeader_PT.CalcFields(RestackingHeader_PT."No. of Loc. Scan finished");
        if RestackingHeader_PT."No. of Loc. To Scan" > 0 then
            exit(RestackingHeader_PT."No. of Loc. Scan finished" / RestackingHeader_PT."No. of Loc. To Scan" * 10000);

    end;

    local procedure GetCurrentInventory(ItemNo_P: Code[20]; LocationCode_P: Code[10]; ColourCode_P: Code[35]): Decimal
    var
        Item_LT: Record Item;
    begin
        if not Item_LT.Get(ItemNo_P) then
            exit(0);

        Item_LT.SetRange("Location Filter", LocationCode_P);
        if ColourCode_P <> '' then
            Item_LT.SetRange("BET FN Colour Filter", ColourCode_P);
        Item_LT.CalcFields(Inventory);
        exit(Item_LT.Inventory);
    end;

    procedure AddTransferLines(BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; var TransferHeader: Record "Transfer Header")
    var
        BETFNRestackingHeader: Record "BET FN Restacking Header";
        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
        TransferLine: Record "Transfer Line";
        LineNo: Integer;
    begin
        BETFNRestackingScanRequest.TestField("Document No.");
        BETFNRestackingScanRequest.TestField("Sub Document No.");
        BETFNRestackingScanRequest.TestField("From Location Code");
        BETFNRestackingScanRequest.TestField("To Location Code");

        TransferHeader.TestField("No.");
        TransferHeader.TestField("Transfer-from Code", BETFNRestackingScanRequest."From Location Code");
        TransferHeader.TestField("Transfer-to Code", BETFNRestackingScanRequest."To Location Code");
        TransferHeader.TestField(Status, TransferHeader.Status::Open);

        BETFNRestackingHeader.Get(BETFNRestackingScanRequest."Document No.");   // must exist

        if BETFNRestackingHeader."No Item and Quantity Check" then
            exit;

        BETFNRestackingInbound.Reset();
        BETFNRestackingInbound.SetRange("Document No.", BETFNRestackingScanRequest."Document No.");
        BETFNRestackingInbound.SetRange("From-Location Code", BETFNRestackingScanRequest."From Location Code");
        BETFNRestackingInbound.SetRange("To-Location Code", BETFNRestackingScanRequest."To Location Code");
        BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', '');
        BETFNRestackingInbound.SetRange("To Ignore", false);
        BETFNRestackingInbound.SetFilter(Quantity, '<>%1', 0);
        BETFNRestackingInbound.FindSet(false);    // must exist

        LineNo := 10000;

        repeat
            Clear(TransferLine);
            TransferLine."Document No." := TransferHeader."No.";
            TransferLine."Line No." := LineNo;
            TransferLine.Validate("Item No.", BETFNRestackingInbound."Item No.");
            TransferLine.Validate("Variant Code", BETFNRestackingInbound."Variant Code");
            TransferLine.Validate(Quantity, BETFNRestackingInbound.Quantity);
            TransferLine.Validate("Qty. to Ship", 0);    // 0 here, since we want to scan into this field
            TransferLine."BET FN Source Type" := TransferHeader."BET FN Source Type";
            TransferLine."BET FN Source Subtype" := TransferHeader."BET FN Source Type";
            TransferLine."BET FN Source No" := TransferHeader."BET FN Source No";
            TransferLine.Insert(true);

            LineNo := LineNo + 10000;
        until BETFNRestackingInbound.Next() = 0;
    end;

    [Obsolete('#26273 Pending removal - replaced by Scan Process in Scan Check Mgt', '22.1')]
    procedure ScanIntoTransferQtytoShip(var TransferHeader: Record "Transfer Header"; ItemNo: Code[20]; VariantCode: Code[10]; IsCancel: Boolean): Boolean
    var
        TransferLine: Record "Transfer Line";
        LineDoesNotExistErr: Label 'There is no transfer line with Item No. %1 and Variant Code %2 in the transfer document %3.';
        QtyToShipIsZeroErr: Label 'The minimum Qty. to Ship is 0.';
        QtyToShipTooHigh: Label 'The maximum Qty. to Ship is %1.';
    begin
        if not TransferHeader."BET FN Scan into Qty. to Ship" then
            exit(false);

        TransferHeader.TestField("No.");

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Item No.", ItemNo);
        TransferLine.SetRange("Variant Code", VariantCode);
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.LockTable();

        if not TransferLine.FindFirst() then
            Error(LineDoesNotExistErr, ItemNo, VariantCode, TransferHeader."No.");

        if IsCancel then begin
            if TransferLine."Qty. to Ship" <= 0 then
                Error(QtyToShipIsZeroErr);

            TransferLine.Validate("Qty. to Ship", TransferLine."Qty. to Ship" - 1);
        end else begin
            if TransferLine."Qty. to Ship" >= TransferLine."Outstanding Quantity" then
                Error(QtyToShipTooHigh, TransferLine."Outstanding Quantity");

            TransferLine.Validate("Qty. to Ship", TransferLine."Qty. to Ship" + 1);
        end;

        TransferLine.Modify();
        exit(true);
    end;

    [Obsolete('#26273 Pending removal - replaced by the Scan Process in Scan Check Mgt', '22.1')]
    procedure AdjustTransferOrderQuantities(var TransferHeader: Record "Transfer Header")
    var
        TransferLine: Record "Transfer Line";
    begin
        TransferHeader.TestField("No.");

        if not TransferHeader."BET FN Scan into Qty. to Ship" then
            exit;

        TransferHeader.TestField(Status, TransferHeader.Status::Open);

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);

        if not TransferLine.FindSet(true) then
            exit;

        repeat
            if TransferLine."Qty. to Ship" < TransferLine."Outstanding Quantity" then begin
                TransferLine.Validate(Quantity, TransferLine."Qty. to Ship" + TransferLine."Quantity Shipped");
                TransferLine.Validate("Qty. to Ship", TransferLine.Quantity - TransferLine."Quantity Shipped");
                TransferLine.TestField("Outstanding Quantity", TransferLine."Qty. to Ship");
                TransferLine.Modify();
            end;
        until TransferLine.Next() = 0;
    end;

    /// <summary>
    /// Will finish the scan request if something is scanned and partly posting is NOT allowed.
    /// </summary>
    /// <param name="BETFNRestackingScanRequest"></param>
    procedure CheckPartlyPostingAllowed(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request")
    var
        BETFNRestackingHeader: Record "BET FN Restacking Header";
    begin
        BETFNRestackingHeader.Get(BETFNRestackingScanRequest."Document No.");

        if not BETFNRestackingHeader."Allow partly posting" then
            if BETFNRestackingScanRequest."Shipped Quantity" > 0 then
                FinishScan(BETFNRestackingScanRequest, false)
    end;

    procedure FinishScan(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; ShowConfirm: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        FinishRestackingScanQst: Label 'Do you really want to finish the scan process for the restacking %1?', Comment = '%1="Document No."';
        IsHandled: Boolean;
    begin
        OnBeforeFinishScan(BETFNRestackingScanRequest, ShowConfirm, IsHandled);
        if IsHandled then
            exit;

        if ShowConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(FinishRestackingScanQst, BETFNRestackingScanRequest."Document No."), false) then
                exit;

        if not BETFNRestackingScanRequest."Scan started" then
            BETFNRestackingScanRequest.Validate("Scan started", true);

        BETFNRestackingScanRequest.Validate("Scan finished", true);
        BETFNRestackingScanRequest.Modify();
    end;

    procedure StartTransferScan(BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request")
    var
        TransferHeader: Record "Transfer Header";
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        NoTransferDocumentErr: Label 'No Transfer Document was created.';
        SourceDocumentType: Option " ","Pull Back Document","Restacking Document";
    begin
        BETFNRestackingScanRequest.TestField("Document No.");
        BETFNRestackingScanRequest.TestField("Sub Document No.");

        BETFNPullBackMgt.CreateTransferOrderToPullBackOrRestackingDocument(SourceDocumentType::"Restacking Document", BETFNRestackingScanRequest."Document No.", BETFNRestackingScanRequest."From Location Code", BETFNRestackingScanRequest."To Location Code", TransferHeader, false);

        if TransferHeader."No." <> '' then
            BETFNScanCheckMgt.CreateScanDocument(TransferHeader, true)
        else
            Error(NoTransferDocumentErr);
    end;

    procedure FinishScan(TransferHeader: Record "Transfer Header")
    var
        BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request";
        PullBackMgt: Codeunit "BET FN Pull Back Mgt.";
        SourceDocumentType: Option " ","Pull Back Document","Restacking Document";
    begin
        TransferHeader.TestField("No.");

        if TransferHeader."BET FN Source Type" <> Database::"BET FN Restacking Scan Request" then
            exit;

        TransferHeader.TestField("BET FN Source No");

        BETFNRestackingScanRequest.Reset();
        BETFNRestackingScanRequest.SetCurrentKey("Sub Document No.");
        BETFNRestackingScanRequest.SetRange("Sub Document No.", TransferHeader."BET FN Source No");
        BETFNRestackingScanRequest.LockTable();
        BETFNRestackingScanRequest.FindFirst(); // must exist

        TransferHeader.TestField("Transfer-from Code", BETFNRestackingScanRequest."From Location Code");
        TransferHeader.TestField("Transfer-to Code", BETFNRestackingScanRequest."To Location Code");

        PullBackMgt.FinishPullBackOrRestackingDocument(SourceDocumentType::"Restacking Document", BETFNRestackingScanRequest."Sub Document No.", BETFNRestackingScanRequest."From Location Code", BETFNRestackingScanRequest."To Location Code", false, false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetInventoryQty(var RestFromLoc_P: Code[10]; var BETFNRestackingItemColour_PT: Record "BET FN Restacking Item Colour"; var StartDate_P: Date; var EndDate_P: Date; var Return: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishScan(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; ShowConfirm: Boolean; var IsHandled: Boolean)
    begin
    end;
}

