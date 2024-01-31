/// <summary>
/// [pullback]
/// </summary>
codeunit 5594100 "BET FN Pull Back Mgt."
{


    #region get functions

    procedure GetItems(var PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        ColourAssigned_LT: Record "BET FN Colours Assigned";
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PullBackGetItem_LR: Report "BET FN Pull Back Get Item";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        Canceled_Err: Label 'Canceled.';
        DeleteExistingValues_Qst: Label 'Item Colours assigned. Would you like to delete the existing values?';
        GetItemColoursForDoc_Qst: Label 'Would you like to get item colours for the document?';
        GetItems_Lbl: Label 'Get Items...\';
        InsertFilter_Err: Label 'Please insert a filter!';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
    begin
        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared]) then
            Error(StatusNotOpenOrPrepared_Err);

        PullBackItemColour_LT.CheckHeaderStatus(PullBackHeader_PT); // div. Prüfungen

        if not ConfirmManagement.GetResponse(GetItemColoursForDoc_Qst, true) then
            exit;

        PullBackItemColour_LT.Reset();
        PullBackItemColour_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        if not PullBackItemColour_LT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                Error('');
            PullBackItemColour_LT.DeleteAll(true);
            Commit();
        end;

        PullBackGetItem_LR.SetTableView(Item_LT);
        PullBackGetItem_LR.RunModal();

        if not PullBackGetItem_LR.GetItemFilter(Item_LT) then
            Error(Canceled_Err);

        if Item_LT.GetFilters = '' then
            Error(InsertFilter_Err);

        Dialog_LC.OpenDialog(Item_LT.Count(), GetItems_Lbl);
        if Item_LT.FindSet() then
            repeat
                Dialog_LC.UpdateDialog(0);
                ColourAssigned_LT.Reset();
                ColourAssigned_LT.SetRange("Item No.", Item_LT."No.");
                if Item_LT.GetFilter("BET FN Colour Filter") <> '' then
                    ColourAssigned_LT.SetFilter("Colour Code", Item_LT.GetFilter("BET FN Colour Filter"));
                if ColourAssigned_LT.FindSet() then
                    repeat
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                        ItemVariant_LT.SetRange("Item No.", ColourAssigned_LT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Colour", ColourAssigned_LT."Colour Code");
                        if not ItemVariant_LT.IsEmpty() then begin
                            PullBackItemColour_LT.Init();
                            PullBackItemColour_LT."Document No." := PullBackHeader_PT."No.";
                            PullBackItemColour_LT.Validate("Item No.", ColourAssigned_LT."Item No.");
                            PullBackItemColour_LT.Validate("Colour Code", ColourAssigned_LT."Colour Code");
                            PullBackItemColour_LT.Validate("Vendor No.", PullBackHeader_PT."Pullback to Vendor No.");
                            PullBackItemColour_LT.Insert(true);
                        end;
                    until ColourAssigned_LT.Next() = 0;
            until Item_LT.Next() = 0;

        Dialog_LC.CloseDialog();

        PullBackHeader_PT.Get(PullBackHeader_PT."No.");
        PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Prepared);
        PullBackHeader_PT."Item Colour Filtertext" :=
            CopyStr(Item_LT.GetFilters, 1, MaxStrLen(PullBackHeader_PT."Item Colour Filtertext"));
        PullBackHeader_PT.Modify();
    end;

    procedure GetItemColours(var PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        ItemVariant_LT: Record "Item Variant";
        PullBackGetItemColour_LR: Report "BET FN Pull Back Get Item Col.";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        DeleteExistingValues_Qst: Label 'Item Colours assigned. Would you like to delete the existing values?';
        GetItemColours_Lbl: Label 'Get Item Colours';
        GetItemColoursForDoc_Qst: Label 'Would you like to get item colours for the document?';
        InsertFilter_Err: Label 'Please insert a filter!';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
    begin
        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared]) then
            Error(StatusNotOpenOrPrepared_Err);

        if not ConfirmManagement.GetResponse(GetItemColoursForDoc_Qst, true) then
            exit;

        Clear(PullBackGetItemColour_LR);
        Clear(ColoursAssigned_LT);

        PullBackGetItemColour_LR.SetTableView(ColoursAssigned_LT);
        PullBackGetItemColour_LR.RunModal();
        PullBackGetItemColour_LR.GetItemColourFilter(ColoursAssigned_LT);
        if ColoursAssigned_LT.GetFilters() = '' then
            Error(InsertFilter_Err);

        PullBackItemColour_LT.Reset();
        PullBackItemColour_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        if not PullBackItemColour_LT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                Error('');
            PullBackItemColour_LT.DeleteAll(true);
        end;

        ColoursAssigned_LT.Find('-');
        Dialog_LC.OpenDialog(ColoursAssigned_LT.Count(), GetItemColours_Lbl);
        repeat
            Dialog_LC.UpdateDialog(0);
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
            ItemVariant_LT.SetRange("Item No.", ColoursAssigned_LT."Item No.");
            ItemVariant_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
            if not ItemVariant_LT.IsEmpty() then begin
                PullBackItemColour_LT.Init();
                PullBackItemColour_LT."Document No." := PullBackHeader_PT."No.";
                PullBackItemColour_LT.Validate("Item No.", ColoursAssigned_LT."Item No.");
                PullBackItemColour_LT.Validate("Colour Code", ColoursAssigned_LT."Colour Code");
                PullBackItemColour_LT.Validate("Vendor No.", PullBackHeader_PT."Pullback to Vendor No.");
                PullBackItemColour_LT.Insert(true);
            end;
        until ColoursAssigned_LT.Next() = 0;
        Dialog_LC.CloseDialog();

        PullBackHeader_PT.Get(PullBackHeader_PT."No.");
        PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Prepared);
        PullBackHeader_PT."Item Colour Filtertext" := CopyStr(ColoursAssigned_LT.GetFilters(), 1,
                                                                                                                    MaxStrLen(PullBackHeader_PT."Item Colour Filtertext"));
        PullBackHeader_PT.Modify();
    end;

    procedure GetLocations(var PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        PullBackFromLocation_LT: Record "BET FN Pull Back From Location";
        TempAllFilters_LT: Record Location temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        GetFilters_LR: Report "BET FN Pull Back Get Locations";
        LocationGroupLocations_LQ: Query "BET FN Location Group Locas";
        DoIt_L: Boolean;
        Dialog_L: Dialog;
        DeleteExistingValues_Qst: Label 'Locations are assigned. Would you like to delete the existing values?';
        GetLocations_Lbl: Label 'Get Locations...';
        GetLocationsForDoc_Qst: Label 'Would you like to get locations for the document?';
        InsertLocationFilter_Err: Label 'Please insert a location filter or location group!';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
    begin
        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared]) then
            Error(StatusNotOpenOrPrepared_Err);

        if not ConfirmManagement.GetResponse(GetLocationsForDoc_Qst, true) then
            exit;

        TempAllFilters_LT.SetRange("BET FN Active", true);
        TempAllFilters_LT.SetRange("BET FN Shop", true);
        TempAllFilters_LT.SetRange("BET FN Posting Not Allowed", false);
        TempAllFilters_LT.SetRange("Use As In-Transit", false);
        GetFilters_LR.SetTableView(TempAllFilters_LT);
        GetFilters_LR.RunModal();
        GetFilters_LR.GetLocationFilter(TempAllFilters_LT);
        if TempAllFilters_LT.GetFilters() = '' then
            Error(InsertLocationFilter_Err);

        PullBackFromLocation_LT.Reset();
        PullBackFromLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        if not PullBackFromLocation_LT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                Error('');
            PullBackFromLocation_LT.DeleteAll(true);
        end;

        if TempAllFilters_LT.GetFilter("BET FN Location Group Filter") <> '' then
            LocationGroupLocations_LQ.SetFilter(LocationGroup_Filter, TempAllFilters_LT.GetFilter("BET FN Location Group Filter"));
        if TempAllFilters_LT.GetFilter(Code) <> '' then
            LocationGroupLocations_LQ.SetFilter(LocationCode_Filter, TempAllFilters_LT.GetFilter(Code));
        if TempAllFilters_LT.GetFilter("Country/Region Code") <> '' then
            LocationGroupLocations_LQ.SetFilter(Country_Filter, TempAllFilters_LT.GetFilter("Country/Region Code"));
        if TempAllFilters_LT.GetFilter("BET FN Active") <> '' then
            LocationGroupLocations_LQ.SetFilter(Active_Filter, TempAllFilters_LT.GetFilter("BET FN Active"));
        if TempAllFilters_LT.GetFilter("BET FN Active") <> '' then
            LocationGroupLocations_LQ.SetFilter(Active_Filter, TempAllFilters_LT.GetFilter("BET FN Active"));
        if TempAllFilters_LT.GetFilter("BET FN Shop") <> '' then
            LocationGroupLocations_LQ.SetFilter(Shop_Filter, TempAllFilters_LT.GetFilter("BET FN Shop"));
        if TempAllFilters_LT.GetFilter("BET FN Location Price Group") <> '' then
            LocationGroupLocations_LQ.SetFilter(LocationPriceGroup_Filter, TempAllFilters_LT.GetFilter("BET FN Location Price Group"));

        Dialog_L.Open(GetLocations_Lbl);
        LocationGroupLocations_LQ.Open();
        while LocationGroupLocations_LQ.Read() do begin
            DoIt_L := TempAllFilters_LT.GetFilter("BET FN Location Group Filter") = '';
            if not DoIt_L then
                DoIt_L := LocationGroupLocations_LQ.Group_Count > 0;
            if DoIt_L then begin
                PullBackFromLocation_LT.Init();
                PullBackFromLocation_LT."Document No." := PullBackHeader_PT."No.";
                PullBackFromLocation_LT.Validate("From Location Code", LocationGroupLocations_LQ.Code);
                PullBackFromLocation_LT.Insert(true);
            end;
        end;
        Dialog_L.Close();

        PullBackHeader_PT.Get(PullBackHeader_PT."No.");
        PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Prepared);
        PullBackHeader_PT."Location Filtertext" :=
            CopyStr(TempAllFilters_LT.GetFilters, 1, MaxStrLen(PullBackHeader_PT."Location Filtertext"));
        PullBackHeader_PT."Locationgroup Filter" := TempAllFilters_LT.GetFilter("BET FN Location Group Filter");
        PullBackHeader_PT.Modify();
    end;

    procedure GetFromLocations(var PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        LocationGroup_LT: Record "BET FN Location Group";
        PullBackFromLocation_LT: Record "BET FN Pull Back From Location";
        Location_LT: Record Location;
        ConfirmManagement: Codeunit "Confirm Management";
        PullBackGetLocations_LR: Report "BET FN Pull Back Get Locations";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        DeleteExistingValues_Qst: Label 'Locations are assigned. Would you like to delete the existing values?';
        GetLocations_Lbl: Label 'Get Locations';
        GetLocationsForDoc_Qst: Label 'Would you like to get locations for the document?';
        InsertLocationFilter_Err: Label 'Please insert a location filter or location group!';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        LocationGroupFilter_L: Text;
        LocationFilter_L: Text[1024];
    begin
        if not ConfirmManagement.GetResponse(GetLocationsForDoc_Qst, true) then
            exit;

        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared])
        then
            Error(StatusNotOpenOrPrepared_Err);

        Clear(PullBackGetLocations_LR);
        Clear(Location_LT);
        Location_LT.SetRange("BET FN Active", true);
        Location_LT.SetRange("BET FN Posting Not Allowed", false);
        Location_LT.SetRange("BET FN Shop", true);

        PullBackGetLocations_LR.SetTableView(Location_LT);
        PullBackGetLocations_LR.RunModal();
        PullBackGetLocations_LR.GetLocationFilter(Location_LT);
        PullBackGetLocations_LR.GetLocationGroupFilter(LocationGroupFilter_L);

        PullBackFromLocation_LT.Reset();
        PullBackFromLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        if not PullBackFromLocation_LT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                Error('');
            PullBackFromLocation_LT.DeleteAll(true);
        end;

        if (Location_LT.GetFilters = '') and (LocationGroupFilter_L = '') then
            Error(InsertLocationFilter_Err);

        if LocationGroupFilter_L <> '' then begin
            LocationFilter_L := LocationGroup_LT.GetLocationFilter(LocationGroupFilter_L, '');
            Location_LT.SetFilter(Code, LocationFilter_L);
        end;

        Location_LT.Find('-');
        Dialog_LC.OpenDialog(Location_LT.Count(), GetLocations_Lbl);
        repeat
            Dialog_LC.UpdateDialog(0);
            PullBackFromLocation_LT.Init();
            PullBackFromLocation_LT."Document No." := PullBackHeader_PT."No.";
            PullBackFromLocation_LT.Validate("From Location Code", Location_LT.Code);
            PullBackFromLocation_LT.Insert(true);
        until Location_LT.Next() = 0;
        Dialog_LC.CloseDialog();

        PullBackHeader_PT.Get(PullBackHeader_PT."No.");
        PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Prepared);
        PullBackHeader_PT."Location Filtertext" := CopyStr(Location_LT.GetFilters(), 1, MaxStrLen(PullBackHeader_PT."Location Filtertext"));
        PullBackHeader_PT."Locationgroup Filter" := LocationGroupFilter_L;
        PullBackHeader_PT.Modify();
    end;

    procedure GetToLocation(PullBackHeader_PT: Record "BET FN Pull Back Header"; FromLocation_P: Code[10]): Code[10]
    begin
        // PullBackHeader_PT.TestField("Pull Back to Location");
        if PullBackHeader_PT."Pull Back to Location" <> '' then
            exit(PullBackHeader_PT."Pull Back to Location");
        // end else begin
        //     //!!Location_LT.Get(FromLocation_P);
        //     //!!Location_LT.TestField("Allocated Blocked Location");
        //     //!!exit(Location_LT."Allocated Blocked Location");
        // end;
    end;

    procedure GetInventoryQtyForMoreCompanies(var Company_PT: Record Company; LocationFilter_P: Text[1024]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; SizeRun_P: Code[10]; Size_P: Code[10]; ColourCode_P: Code[35]; Date_P: Date): Decimal
    var
        Value_L: Decimal;
    begin
        Value_L := 0;
        if Company_PT.FindSet() then
            repeat
                Value_L += GetInventoryQty(Company_PT.Name,
                                           LocationFilter_P,
                                           ItemNo_P,
                                           VariantCode_P,
                                           SizeRun_P,
                                           Size_P,
                                           ColourCode_P,
                                           Date_P);
            until Company_PT.Next() = 0;

        exit(Value_L);
    end;

    procedure GetInventoryQty(Company_P: Text[30]; LocationFilter_P: Text[1024]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; SizeRun_P: Code[10]; Size_P: Code[10]; Colour_P: Code[35]; Date_P: Date) Quantity_RP: Decimal
    var
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
    begin
        InventoryPerLocation_LQ.SetFilter(Location_Code_QF, LocationFilter_P);
        InventoryPerLocation_LQ.SetRange(Item_No_QF, ItemNo_P);
        if Date_P <> 0D then
            InventoryPerLocation_LQ.SetFilter(Date_Filter, '..%1', Date_P);
        if VariantCode_P <> '' then
            InventoryPerLocation_LQ.SetRange(Variant_Code_QF, VariantCode_P)
        else begin
            InventoryPerLocation_LQ.SetFilter(Size_Run_QF, SizeRun_P);
            InventoryPerLocation_LQ.SetFilter(Size_QF, Size_P);
            InventoryPerLocation_LQ.SetFilter(Colour_QF, Colour_P);
        end;

        InventoryPerLocation_LQ.Open();
        while InventoryPerLocation_LQ.Read() do
            Quantity_RP += InventoryPerLocation_LQ.InventoryQty_Sum;

        InventoryPerLocation_LQ.Close();
    end;

    local procedure TestToGetTransferHeader(var TargetTransferHeader: Record "Transfer Header"; SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling"; SourceDocumentNo: Code[20]; FromLocationCode: Code[10]; ToLocationCode: Code[10]): Boolean
    var
        TransferHeader: Record "Transfer Header";
    begin
        TransferHeader.Reset();
        if SourceDocumentType = SourceDocumentType::"Restacking Document" then
            TransferHeader.SetRange("BET FN Source Type", Database::"BET FN Restacking Scan Request");
        if SourceDocumentType = SourceDocumentType::"Pull Back Document" then
            TransferHeader.SetRange("BET FN Source Type", Database::"BET FN Pull Back Scan Request");
        if SourceDocumentType = SourceDocumentType::"Price Labeling" then
            Error('Not Implemented!');
        TransferHeader.SetRange("BET FN Source Subtype", 0);
        TransferHeader.SetRange("BET FN Source No", SourceDocumentNo);
        TransferHeader.SetRange("Transfer-from Code", FromLocationCode);
        TransferHeader.SetRange("Transfer-to Code", ToLocationCode);
        if TransferHeader.FindFirst() then begin
            TargetTransferHeader := TransferHeader;
            exit(true)
        end else
            exit(false);
    end;

    #endregion get functions

    #region restacking page functions
    procedure CalculateSKUperLocation(var PullBackHeader_PT: Record "BET FN Pull Back Header"; OnlyLinesWithInventory_P: Boolean)
    var
        PullBackFromLocation_LT: Record "BET FN Pull Back From Location";
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        PullBackSKUperLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        Company_LT: Record Company;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        Further_L: Boolean;
        InvQty_L: Decimal;
        NextLineNo_L: Integer;
        CalcSKUPerLocation_Lbl: Label 'Calculate SKU per Location';
        CalcSKUPerLocation_Qst: Label 'Would you like to calculate the SKU per location?';
        OneFieldMustBeFilled_Err: Label 'One of the following fields can´t be empty: %1, %2', Comment = '%1 = PullBackHeader_PT.FieldCaption("Pull Back to Location"); %2 = PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc.")';
        StatusNotOPenOrPrepared_Err: Label 'Status not prepared or SKU per Location calculated!';
    begin
        if not ConfirmManagement.GetResponse(CalcSKUPerLocation_Qst, true) then
            exit;

        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Prepared, PullBackHeader_PT.Status::"SKU per Location calculated"])
        then
            Error(StatusNotOPenOrPrepared_Err);

        PullBackHeader_PT.TestField(Startdate);
        PullBackHeader_PT.TestField(Enddate);

        case PullBackHeader_PT."Document Type" of
            PullBackHeader_PT."Document Type"::"Pull back-to Vendor":
                PullBackHeader_PT.TestField("Return Reason Code");
            PullBackHeader_PT."Document Type"::"Pull back-to Location":
                if (PullBackHeader_PT."Pull Back to Location" = '') and not PullBackHeader_PT."Pull Back to all. Block. Loc." then
                    Error(OneFieldMustBeFilled_Err, PullBackHeader_PT.FieldCaption("Pull Back to Location"),
                                                    PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc."));
        end;

        PullBackSKUperLocation_LT.Reset();
        PullBackSKUperLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        if not PullBackSKUperLocation_LT.IsEmpty() then
            PullBackSKUperLocation_LT.DeleteAll(true);

        NextLineNo_L := 0;

        PullBackItemColour_LT.Reset();
        PullBackItemColour_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        PullBackItemColour_LT.Find('-');
        DialogMgt_LC.OpenDialog(PullBackItemColour_LT.Count(), CalcSKUPerLocation_Lbl);
        repeat
            DialogMgt_LC.UpdateDialog(0);

            PullBackFromLocation_LT.Reset();
            PullBackFromLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
            PullBackFromLocation_LT.Find('-');
            repeat
                Clear(InvQty_L);
                Clear(PullBackSKUperLocation_LT);


                Location_LT.Get(PullBackFromLocation_LT."From Location Code");
                if Location_LT."BET FN Attached To Company" <> '' then
                    Company_LT.Get(Location_LT."BET FN Attached To Company")
                else
                    Company_LT.Get(CompanyName());
                Company_LT.SetRecFilter();

                // One line for each size
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                ItemVariant_LT.SetRange("Item No.", PullBackItemColour_LT."Item No.");
                ItemVariant_LT.SetRange("BET FN Colour", PullBackItemColour_LT."Colour Code");
                if ItemVariant_LT.Find('-') then
                    repeat
                        InvQty_L := GetInventoryQtyForMoreCompanies(Company_LT,
                                                                    PullBackFromLocation_LT."From Location Code",
                                                                    ItemVariant_LT."Item No.",
                                                                    '',    //Artikelvariante
                                                                    ItemVariant_LT."BET FN Size Run",
                                                                    ItemVariant_LT."BET FN Size",
                                                                    ItemVariant_LT."BET FN Colour",
                                                                    WorkDate());

                        if OnlyLinesWithInventory_P then
                            Further_L := InvQty_L > 0
                        else
                            Further_L := true;

                        if Further_L then begin
                            NextLineNo_L := NextLineNo_L + 10000;

                            PullBackSKUperLocation_LT.Init();
                            PullBackSKUperLocation_LT."Document No." := PullBackHeader_PT."No.";
                            PullBackSKUperLocation_LT."Line No." := NextLineNo_L;
                            PullBackSKUperLocation_LT.Validate("Item No.", ItemVariant_LT."Item No.");
                            PullBackSKUperLocation_LT.Validate("Variant Code", ItemVariant_LT.Code);
                            PullBackSKUperLocation_LT.Validate("From Location Code", PullBackFromLocation_LT."From Location Code");
                            PullBackSKUperLocation_LT.Validate("To Location Code", GetToLocation(PullBackHeader_PT, PullBackFromLocation_LT."From Location Code"));
                            PullBackSKUperLocation_LT."Inventory Quantity" := InvQty_L;
                            PullBackSKUperLocation_LT.Insert();
                        end;
                    until ItemVariant_LT.Next() = 0;
            until PullBackFromLocation_LT.Next() = 0;
        until PullBackItemColour_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();

        PullBackHeader_PT.Get(PullBackHeader_PT."No.");
        PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::"SKU per Location calculated");
        PullBackHeader_PT."Update SKU per Location Date" := WorkDate();
        PullBackHeader_PT."Update SKU per Location Time" := Time();
        PullBackHeader_PT.Modify();
    end;

    procedure ReleaseForScan(var PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        PullBackFromLocation_LT: Record "BET FN Pull Back From Location";
        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
        PullBackSKUperLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        CreteScanRequests_Lbl: Label 'Create Scan Requests';
        ReleaseDocForScan_Qst: Label 'Would you like to release the document for scan?';
    begin
        if not ConfirmManagement.GetResponse(ReleaseDocForScan_Qst, true) then
            exit;

        PullBackHeader_PT.TestField(Status, PullBackHeader_PT.Status::"SKU per Location calculated");

        PullBackScanRequest_LT.Reset();
        PullBackScanRequest_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        if not PullBackScanRequest_LT.IsEmpty() then
            PullBackScanRequest_LT.DeleteAll(true);


        PullBackFromLocation_LT.Reset();
        PullBackFromLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
        PullBackFromLocation_LT.Find('-');
        DialogMgt_LC.OpenDialog(PullBackFromLocation_LT.Count(), CreteScanRequests_Lbl);
        repeat
            DialogMgt_LC.UpdateDialog(0);

            PullBackSKUperLocation_LT.Reset();
            PullBackSKUperLocation_LT.SetRange("Document No.", PullBackFromLocation_LT."Document No.");
            PullBackSKUperLocation_LT.SetRange("From Location Code", PullBackFromLocation_LT."From Location Code");
            PullBackSKUperLocation_LT.SetRange("Ignore Size", false);
            if not PullBackSKUperLocation_LT.IsEmpty() then begin
                Clear(PullBackScanRequest_LT);
                PullBackScanRequest_LT.Init();
                PullBackScanRequest_LT."Document No." := PullBackHeader_PT."No.";
                PullBackScanRequest_LT.Validate("From Location Code", PullBackFromLocation_LT."From Location Code");
                PullBackScanRequest_LT.Validate("To Location Code", GetToLocation(PullBackHeader_PT, PullBackFromLocation_LT."From Location Code"));
                PullBackScanRequest_LT.Insert(true);
            end;
        until PullBackFromLocation_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();

        PullBackHeader_PT.Get(PullBackHeader_PT."No.");
        PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Scan);
        PullBackHeader_PT.Modify();
    end;

    procedure FinishDocument(var PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        FinishDoc_Qst: Label 'Would you like to finish the document?';
    begin
        if not ConfirmManagement.GetResponse(FinishDoc_Qst, true) then
            exit;

        PullBackHeader_PT.TestField(Status, PullBackHeader_PT.Status::Scan);

        PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Finished);
        PullBackHeader_PT.Modify();
    end;

    procedure ResetStatus(var PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        PullBackFromLocation_LT: Record "BET FN Pull Back From Location";
        PullBackItemColour_LT: Record "BET FN Pull Back Item Colour";
        PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
        PullBackSKUperLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        ConfirmManagement: Codeunit "Confirm Management";
        ActionNotAllowed_Err: Label 'Action not allowed, documents printed!';
        ActionNotAllowedErr: Label 'Action not allowed, scan already began or finished!';
        DeleteExistingValues_Qst: Label 'Scan Request exists. Would you like to delete the existing values?';
        ResetStatus_Qst: Label 'Would you like to reset the status?';
    begin
        if not ConfirmManagement.GetResponse(ResetStatus_Qst, true) then
            exit;

        case PullBackHeader_PT.Status of
            PullBackHeader_PT.Status::Prepared:
                begin
                    PullBackItemColour_LT.Reset();
                    PullBackItemColour_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                    PullBackItemColour_LT.DeleteAll(true);

                    PullBackFromLocation_LT.Reset();
                    PullBackFromLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                    PullBackFromLocation_LT.DeleteAll(true);

                    PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Open);
                    PullBackHeader_PT.Modify();
                end;

            PullBackHeader_PT.Status::"SKU per Location calculated":
                begin
                    PullBackSKUperLocation_LT.Reset();
                    PullBackSKUperLocation_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                    PullBackSKUperLocation_LT.DeleteAll();

                    PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Prepared);
                    PullBackHeader_PT.Modify();
                end;

            PullBackHeader_PT.Status::Scan:
                begin
                    PullBackScanRequest_LT.Reset();
                    PullBackScanRequest_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                    PullBackScanRequest_LT.SetRange("Requestlist Printed", true);
                    if not PullBackScanRequest_LT.IsEmpty() then
                        Error(ActionNotAllowed_Err);

                    PullBackScanRequest_LT.Reset();
                    PullBackScanRequest_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                    PullBackScanRequest_LT.SetRange("Scan Started", true);
                    if not PullBackScanRequest_LT.IsEmpty() then
                        Error(ActionNotAllowedErr)
                    else begin
                        PullBackScanRequest_LT.Reset();
                        PullBackScanRequest_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                        PullBackScanRequest_LT.SetRange("Scan Started", false);
                        if not PullBackScanRequest_LT.IsEmpty() then
                            PullBackScanRequest_LT.DeleteAll(true);
                    end;

                    if not ConfirmManagement.GetResponse(DeleteExistingValues_Qst, false) then
                        Error('');

                    PullBackScanRequest_LT.Reset();
                    PullBackScanRequest_LT.SetRange("Requestlist Printed");
                    PullBackScanRequest_LT.DeleteAll(true);

                    PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::"SKU per Location calculated");
                    PullBackHeader_PT.Modify();
                end;

            PullBackHeader_PT.Status::Finished:
                begin
                    PullBackScanRequest_LT.Reset();
                    PullBackScanRequest_LT.SetRange("Document No.", PullBackHeader_PT."No.");
                    PullBackScanRequest_LT.ModifyAll("Document Finished", false);

                    PullBackHeader_PT.Validate(Status, PullBackHeader_PT.Status::Scan);
                    PullBackHeader_PT.Modify();
                end;
        end;
    end;

    procedure StatistikCalcInvQty(var PullBackScanRequest_PT: Record "BET FN Pull Back Scan Request")
    var
        PullBackSKUPerLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        Company_LT: Record Company;
        Location_LT: Record Location;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DecimalBuffer_L: Decimal;
        CalcInventory_Lbl: Label 'Calculate Inventory';
    begin
        PullBackScanRequest_PT.Reset();
        if PullBackScanRequest_PT.Find('-') then begin
            DialogMgt_LC.OpenDialog(PullBackScanRequest_PT.Count(), CalcInventory_Lbl);
            repeat
                DialogMgt_LC.UpdateDialog(1);
                PullBackSKUPerLocation_LT.Reset();
                PullBackSKUPerLocation_LT.SetCurrentKey("Document No.", "From Location Code");
                PullBackSKUPerLocation_LT.SetRange("Document No.", PullBackScanRequest_PT."Document No.");
                PullBackSKUPerLocation_LT.SetRange("From Location Code", PullBackScanRequest_PT."From Location Code");
                if PullBackSKUPerLocation_LT.Find('-') then
                    repeat

                        Location_LT.Get(PullBackSKUPerLocation_LT."From Location Code");
                        Company_LT.Get(Location_LT."BET FN Attached To Company");

                        DecimalBuffer_L := GetInventoryQtyForMoreCompanies(Company_LT,
                                                                           PullBackSKUPerLocation_LT."From Location Code",
                                                                           PullBackSKUPerLocation_LT."Item No.",
                                                                           '',   //Variant Code
                                                                           PullBackSKUPerLocation_LT."Size Run",
                                                                           PullBackSKUPerLocation_LT.Size,
                                                                           PullBackSKUPerLocation_LT.Colour,
                                                                           WorkDate());
                        PullBackScanRequest_PT."Inventory Quantity" := PullBackScanRequest_PT."Inventory Quantity" + DecimalBuffer_L;
                    until PullBackSKUPerLocation_LT.Next() = 0;
                PullBackScanRequest_PT.Modify();
            until PullBackScanRequest_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CalcFinishedPercent(PullBackHeader_PT: Record "BET FN Pull Back Header"): Decimal
    begin
        PullBackHeader_PT.CalcFields("No. of From Locations", "No. of Loc. Scan finished");

        if PullBackHeader_PT."No. of From Locations" > 0 then
            exit(PullBackHeader_PT."No. of Loc. Scan finished" / PullBackHeader_PT."No. of From Locations" * 10000);
    end;

    #endregion restacking page functions

    #region source-target doc management

    procedure FindSourcePullBackOrRestackingDocument(SourceDocumentType_P: Option " ","Pull Back Document","Restacking Document","Price Labeling"; SourceDocumentNo_P: Code[20]; FromLocationCode_P: Code[10]; var ToLocationCode_P: Code[10]; var PullBackScanRequest_PT: Record "BET FN Pull Back Scan Request"; var RestackingScanRequest_PT: Record "BET FN Restacking Scan Request"; ShowError_P: Boolean)
    var
        DocNoNotFound_Err: Label 'Document No. not found.';
    begin
        Clear(PullBackScanRequest_PT);

        case SourceDocumentType_P of
            SourceDocumentType_P::"Pull Back Document":
                if PullBackScanRequest_PT.Get(SourceDocumentNo_P, FromLocationCode_P) then
                    ToLocationCode_P := PullBackScanRequest_PT."To Location Code"
                else
                    Clear(PullBackScanRequest_PT);
            SourceDocumentType_P::"Restacking Document":
                begin
                    RestackingScanRequest_PT.Reset();
                    RestackingScanRequest_PT.SetCurrentKey("Sub Document No.");
                    RestackingScanRequest_PT.SetRange("Sub Document No.", SourceDocumentNo_P);
                    RestackingScanRequest_PT.SetRange("From Location Code", FromLocationCode_P);
                    if not RestackingScanRequest_PT.FindFirst() then
                        Clear(RestackingScanRequest_PT);

                    ToLocationCode_P := RestackingScanRequest_PT."To Location Code"
                end;
        // SourceDocumentType_P::"Price Labeling":
        //     begin
        //         //nicht implementiert
        //     end;
        end;

        // Prüfen ob es auch tatsächlich schon einen Beleg gibt........
        if ShowError_P then
            if (PullBackScanRequest_PT."Document No." = '') and (RestackingScanRequest_PT."Document No." = '') then
                Error(DocNoNotFound_Err);
    end;

    procedure CreateTransferOrderToPullBackOrRestackingDocument(SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling"; SourceDocumentNo: Code[20]; FromLocationCode: Code[10]; ToLocationCode: Code[10]; var TargetTransferHeader: Record "Transfer Header"; AskQuestion: Boolean)
    var
        PullBackHeader: Record "BET FN Pull Back Header";
        BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request";
        BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request";
        TransferHeader: Record "Transfer Header";
        TransferRoute: Record "Transfer Route";
        BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
        ConfirmManagement: Codeunit "Confirm Management";
        TransitLocationCode: Code[10];
        ErrorInfo: ErrorInfo;
        SourceType: Integer;
        DocTypeNotDefinedErr: Label 'Document Type not defined.';
        NoTransferRouteErr: Label 'There is no Transfer Route from Location %1 to Location %2', Comment = '%1; %2';
        NoTransferRouteTitleErr: Label 'Transfer Route is missing!';
        StartTransferForDocQst: Label 'Start transfer for Document %1. Continue?', Comment = '%1 = SourceDocumentNo';
    begin
        if AskQuestion then
            if not ConfirmManagement.GetResponse(StrSubstNo(StartTransferForDocQst, SourceDocumentNo), true) then
                exit;
        // find source document
        FindSourcePullBackOrRestackingDocument(SourceDocumentType, SourceDocumentNo, FromLocationCode, ToLocationCode, BETFNPullBackScanRequest, BETFNRestackingScanRequest, true);

        // Check and get existing document
        if TestToGetTransferHeader(TargetTransferHeader, SourceDocumentType, SourceDocumentNo, FromLocationCode, ToLocationCode) then
            exit;

        case SourceDocumentType of
            SourceDocumentType::"Pull Back Document":
                begin
                    SourceType := Database::"BET FN Pull Back Scan Request";
                    FromLocationCode := BETFNPullBackScanRequest."From Location Code";
                    ToLocationCode := BETFNPullBackScanRequest."To Location Code";
                end;

            SourceDocumentType::"Restacking Document":
                begin
                    SourceType := Database::"BET FN Restacking Scan Request";
                    FromLocationCode := BETFNRestackingScanRequest."From Location Code";
                    ToLocationCode := BETFNRestackingScanRequest."To Location Code";
                end;
        // SourceDocumentType::"Price Labeling":
        //     Error('Not Implemented!');
        end;

        // Get Transfer Route or raise error
        if TransferRoute.Get(FromLocationCode, ToLocationCode) then
            TransitLocationCode := TransferRoute."In-Transit Code"
        else begin
            ErrorInfo.DataClassification := ErrorInfo.DataClassification::CustomerContent;
            ErrorInfo.ErrorType := ErrorInfo.ErrorType::Client;
            ErrorInfo.Title := NoTransferRouteTitleErr;
            ErrorInfo.Message := StrSubstNo(NoTransferRouteErr, FromLocationCode, ToLocationCode);
            ErrorInfo.AddAction(TransferRoute.TableCaption(), Codeunit::"BET FN Transfer Header Funcs", 'OpenTransferRoutes');
            Error(ErrorInfo);
        end;

        // Create Transfer Header
        TransferHeader.Reset();
        TransferHeader.Init();
        TransferHeader."No." := '';
        TransferHeader.Insert(true);
        TransferHeader.Validate("Transfer-from Code", FromLocationCode);
        TransferHeader.Validate("Transfer-to Code", ToLocationCode);
        TransferHeader.Validate("In-Transit Code", TransitLocationCode);
        TransferHeader."BET FN Source Type" := SourceType;
        TransferHeader."BET FN Source Subtype" := 0;
        TransferHeader."BET FN Source No" := SourceDocumentNo;
        TransferHeader.Modify();

        // Set connection between source doc and Transfer header
        // and update scan request status
        case SourceDocumentType of
            SourceDocumentType::"Pull Back Document":
                begin
                    AddTransferLines(BETFNPullBackScanRequest, TransferHeader);
                    BETFNPullBackScanRequest.Validate("Scan Started", true);
                    BETFNPullBackScanRequest.Modify();

                    PullBackHeader.Get(BETFNPullBackScanRequest."Document No.");
                    TransferHeader.Validate("BET FN Return Reason Code", PullBackHeader."Return Reason Code");
                    TransferHeader.Validate("External Document No.", PullBackHeader."No.");
                    TransferHeader.Modify();
                end;

            SourceDocumentType::"Restacking Document":
                begin
                    // init lines if necessary
                    BETFNRestackingMgt.AddTransferLines(BETFNRestackingScanRequest, TransferHeader);

                    BETFNRestackingScanRequest.Validate("Scan started", true);
                    BETFNRestackingScanRequest.Modify();
                end;
            else
                Error(DocTypeNotDefinedErr);
        end;
        TargetTransferHeader := TransferHeader;
    end;

    local procedure AddTransferLines(BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request"; var TransferHeader: Record "Transfer Header")
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        BETFNPullBackSKUperLoc: Record "BET FN Pull Back SKU per Loc.";
        TransferLine: Record "Transfer Line";
        LineNo: Integer;
    begin
        BETFNPullBackScanRequest.TestField("Document No.");
        BETFNPullBackScanRequest.TestField("From Location Code");
        BETFNPullBackScanRequest.TestField("To Location Code");

        TransferHeader.TestField("No.");
        TransferHeader.TestField("Transfer-from Code", BETFNPullBackScanRequest."From Location Code");
        TransferHeader.TestField("Transfer-to Code", BETFNPullBackScanRequest."To Location Code");
        TransferHeader.TestField(Status, TransferHeader.Status::Open);

        BETFNPullBackHeader.Get(BETFNPullBackScanRequest."Document No.");   // must exist

        LineNo := 10000;

        BETFNPullBackSKUperLoc.Reset();
        BETFNPullBackSKUperLoc.SetRange("Document No.", BETFNPullBackScanRequest."Document No.");
        BETFNPullBackSKUperLoc.SetRange("From Location Code", BETFNPullBackScanRequest."From Location Code");
        BETFNPullBackSKUperLoc.SetRange("To Location Code", BETFNPullBackScanRequest."To Location Code");
        BETFNPullBackSKUperLoc.SetRange("Ignore Size", false);
        BETFNPullBackSKUperLoc.SetFilter("Variant Code", '<>%1', '');
        BETFNPullBackSKUperLoc.SetFilter("Inventory Quantity", '<>%1', 0);
        BETFNPullBackSKUperLoc.FindSet(false);    // must exist

        repeat
            Clear(TransferLine);
            TransferLine."Document No." := TransferHeader."No.";
            TransferLine."Line No." := LineNo;
            TransferLine.Validate("Item No.", BETFNPullBackSKUperLoc."Item No.");
            TransferLine.Validate("Variant Code", BETFNPullBackSKUperLoc."Variant Code");
            TransferLine.Validate(Quantity, BETFNPullBackSKUperLoc."Inventory Quantity");
            TransferLine.Validate("Qty. to Ship", 0);    // 0 here, since we want to scan into this field
            TransferLine."BET FN Source Type" := TransferHeader."BET FN Source Type";
            TransferLine."BET FN Source Subtype" := TransferHeader."BET FN Source Type";
            TransferLine."BET FN Source No" := TransferHeader."BET FN Source No";
            TransferLine.Insert(true);

            LineNo := LineNo + 10000;
        until BETFNPullBackSKUperLoc.Next() = 0;
    end;

    procedure CreatePurchaseReturnOrderToPullBackOrRestackingDocument(SourceDocumentType_P: Option " ","Pull Back Document","Restacking Document"; SourceDocumentNo_P: Code[20]; FromLocationCode_P: Code[10]; ToLocationCode_P: Code[10]; var TargetPurchaseHeader_PT: Record "Purchase Header"; AskQuestion_P: Boolean)
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request";
        BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request";
        PurchaseHeader: Record "Purchase Header";
        ConfirmManagement: Codeunit "Confirm Management";
        VendorNo: Code[20];
        SourceType: Integer;
        DocTypeNotDefined_Err: Label 'Document Type not defined.';
        StartPurchReturnForDoc_Qst: Label 'Start purchase return for Document %1. Continue?', Comment = '%1 = SourceDocumentNo_P';
    begin
        if AskQuestion_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(StartPurchReturnForDoc_Qst, SourceDocumentNo_P), true) then
                exit;

        FindSourcePullBackOrRestackingDocument(SourceDocumentType_P, SourceDocumentNo_P, FromLocationCode_P, ToLocationCode_P, BETFNPullBackScanRequest, BETFNRestackingScanRequest, true);

        // check whether there is actually still no receipt
        if CheckIfPurchReturnOrderIsExisting(TargetPurchaseHeader_PT, SourceDocumentType_P, SourceDocumentNo_P, FromLocationCode_P, ToLocationCode_P) then
            exit;

        case SourceDocumentType_P of
            SourceDocumentType_P::"Pull Back Document":
                begin
                    BETFNPullBackHeader.Get(BETFNPullBackScanRequest."Document No.");
                    BETFNPullBackHeader.TestField("Pullback to Vendor No.");
                    VendorNo := BETFNPullBackHeader."Pullback to Vendor No.";

                    SourceType := Database::"BET FN Pull Back Scan Request";
                    FromLocationCode_P := BETFNPullBackScanRequest."From Location Code";
                    ToLocationCode_P := BETFNPullBackScanRequest."To Location Code";
                end;

            SourceDocumentType_P::"Restacking Document":
                begin
                    SourceType := Database::"BET FN Restacking Scan Request";
                    FromLocationCode_P := BETFNRestackingScanRequest."From Location Code";
                    ToLocationCode_P := BETFNRestackingScanRequest."To Location Code";
                end;
            else
                SourceType := 0;
                Clear(BETFNPullBackHeader);
        end;

        // Create Return Order Header
        PurchaseHeader.Reset();
        PurchaseHeader.Init();
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::"Return Order";
        PurchaseHeader."No." := '';
        PurchaseHeader.Insert(true);
        PurchaseHeader.Validate("Buy-from Vendor No.", VendorNo);
        PurchaseHeader.Validate("Location Code", FromLocationCode_P);
        //PurchaseHeader.Validate("Reason Code", BETFNPullBackHeader."Return Reason Code");
        PurchaseHeader."BET FN Source Type" := SourceType;
        PurchaseHeader."BET FN Source Subtype" := 0;
        PurchaseHeader."BET FN Source No" := SourceDocumentNo_P;
        PurchaseHeader.Modify();

        // Kennzeichen "Scannen" begonnen auf den Beleg / Belegzeile setzen.................
        case SourceDocumentType_P of
            SourceDocumentType_P::"Pull Back Document":
                begin
                    AddPurchaseLinesForReturnOrder(BETFNPullBackScanRequest, PurchaseHeader);
                    BETFNPullBackScanRequest.Validate("Scan Started", true);
                    BETFNPullBackScanRequest.Modify();
                end;
            else
                Error(DocTypeNotDefined_Err);
        end;
        TargetPurchaseHeader_PT := PurchaseHeader;
    end;

    local procedure AddPurchaseLinesForReturnOrder(PullBackScanRequest: Record "BET FN Pull Back Scan Request"; PurchaseHeader: Record "Purchase Header")
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        BETFNPullBackSKUperLoc: Record "BET FN Pull Back SKU per Loc.";
        PurchaseLine: Record "Purchase Line";
        LineNo: Integer;
    begin
        // 0. Test mandatory fields
        PullBackScanRequest.TestField("Document No.");
        PullBackScanRequest.TestField("From Location Code");

        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestField("Location Code", PullBackScanRequest."From Location Code");

        // 1. Get Pull Back Header 
        BETFNPullBackHeader.Get(PullBackScanRequest."Document No.");

        // 2. Get Items from Pull Back Document
        BETFNPullBackSKUperLoc.Reset();
        BETFNPullBackSKUperLoc.SetRange("Document No.", PullBackScanRequest."Document No.");
        BETFNPullBackSKUperLoc.SetRange("From Location Code", PullBackScanRequest."From Location Code");
        BETFNPullBackSKUperLoc.SetRange("Ignore Size", false);
        BETFNPullBackSKUperLoc.SetFilter("Variant Code", '<>%1', ''); // TODO???
        BETFNPullBackSKUperLoc.SetFilter("Inventory Quantity", '<>%1', 0);
        BETFNPullBackSKUperLoc.FindSet(false);    // must exist

        LineNo := 10000;

        repeat
            // Get Variants from the SKU per Location // TODO???
            // ItemVariant.Reset();
            // ItemVariant.SetRange("Item No.", BETFNPullBackSKUperLoc."Item No.");
            // ItemVariant.SetRange("BET FN Colour", BETFNPullBackSKUperLoc.Colour);
            // ItemVariant.FindSet(false);
            // repeat
            Clear(PurchaseLine);
            PurchaseLine.Init();
            PurchaseLine."Document No." := PurchaseHeader."No.";
            PurchaseLine."Document Type" := PurchaseLine."Document Type"::"Return Order";
            PurchaseLine."Line No." := LineNo;
            PurchaseLine.Insert(true);

            PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
            PurchaseLine.Validate("No.", BETFNPullBackSKUperLoc."Item No.");
            PurchaseLine.Validate("Variant Code", BETFNPullBackSKUperLoc."Variant Code");
            PurchaseLine.Validate(Quantity, BETFNPullBackSKUperLoc."Inventory Quantity");
            PurchaseLine.Validate("Return Qty. to Ship", 0); // 0 here, since we want to scan into this field   
            PurchaseLine.Validate("Return Reason Code", BETFNPullBackHeader."Return Reason Code");
            PurchaseLine."BET FN Source Type" := PurchaseHeader."BET FN Source Type";
            PurchaseLine."BET FN Source Subtype" := PurchaseHeader."BET FN Source Type";
            PurchaseLine."BET FN Source No" := PurchaseHeader."BET FN Source No";
            PurchaseLine.Modify(true);

            LineNo := LineNo + 10000;
        //  until ItemVariant.Next() = 0;
        until BETFNPullBackSKUperLoc.Next() = 0;
    end;

    #endregion source-target doc management

    #region check functions

    procedure CheckIfDocumentIsExisting(SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling"; SourceDocumentNo: Code[20]; FromLocationCode: Code[10]; ToLocationCode_P: Code[10]): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
        TransferHeader: Record "Transfer Header";
        SourceType: Integer;
    begin
        case SourceDocumentType of
            SourceDocumentType::"Pull Back Document":
                begin
                    SourceType := Database::"BET FN Pull Back Scan Request";

                    // Check if transfer order already exists
                    TransferHeader.Reset();
                    TransferHeader.SetRange("BET FN Source Type", SourceType);
                    TransferHeader.SetRange("BET FN Source Subtype", 0);
                    TransferHeader.SetRange("BET FN Source No", SourceDocumentNo);
                    TransferHeader.SetRange("Transfer-from Code", FromLocationCode);
                    TransferHeader.SetRange("Transfer-to Code", ToLocationCode_P);
                    if not TransferHeader.IsEmpty() then
                        exit(true);

                    // Check if Purchase Header exists
                    PurchaseHeader.Reset();
                    PurchaseHeader.SetRange("BET FN Source Type", SourceType);
                    PurchaseHeader.SetRange("BET FN Source No", SourceDocumentNo);
                    PurchaseHeader.SetRange("Location Code", FromLocationCode);
                    if not PurchaseHeader.IsEmpty() then
                        exit(true);
                end;
            SourceDocumentType::"Restacking Document":
                begin
                    SourceType := Database::"BET FN Restacking Scan Request";

                    TransferHeader.Reset();
                    TransferHeader.SetRange("BET FN Source Type", SourceType);
                    TransferHeader.SetRange("BET FN Source Subtype", 0);
                    TransferHeader.SetRange("BET FN Source No", SourceDocumentNo);
                    TransferHeader.SetRange("Transfer-from Code", FromLocationCode);
                    TransferHeader.SetRange("Transfer-to Code", ToLocationCode_P);
                    if not TransferHeader.IsEmpty() then
                        exit(true);
                end;
            // SourceDocumentType::"Price Labeling":
            //     Error('Not Implemented!');
            else
                SourceType := 0;
        end;
        exit(false);
    end;

    local procedure CheckIfDocumentIsPosted(SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling"; SourceDocumentNo: Code[20]; FromLocationCode: Code[10]; ToLocationCode_P: Code[10]): Boolean
    var
        ReturnShipmentHeader: Record "Return Shipment Header";
        TransferShipmentHeader: Record "Transfer Shipment Header";
    begin
        case SourceDocumentType of
            SourceDocumentType::"Pull Back Document":
                begin
                    // Check if posted transfer order already exists
                    TransferShipmentHeader.Reset();
                    TransferShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN Pull Back Scan Request");
                    TransferShipmentHeader.SetRange("BET FN Source Subtype", 0);
                    TransferShipmentHeader.SetRange("BET FN Source No", SourceDocumentNo);
                    TransferShipmentHeader.SetRange("Transfer-from Code", FromLocationCode);
                    TransferShipmentHeader.SetRange("Transfer-to Code", ToLocationCode_P);
                    if not TransferShipmentHeader.IsEmpty() then
                        exit(true);

                    // Check if Return Shipment Header exists
                    ReturnShipmentHeader.Reset();
                    ReturnShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN Restacking Scan Request");
                    ReturnShipmentHeader.SetRange("BET FN Source No", SourceDocumentNo);
                    ReturnShipmentHeader.SetRange("Location Code", FromLocationCode);
                    if not ReturnShipmentHeader.IsEmpty() then
                        exit(true);
                end;
            SourceDocumentType::"Restacking Document":
                begin
                    // Check if posted transfer order already exists
                    TransferShipmentHeader.Reset();
                    TransferShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN Pull Back Scan Request");
                    TransferShipmentHeader.SetRange("BET FN Source Subtype", 0);
                    TransferShipmentHeader.SetRange("BET FN Source No", SourceDocumentNo);
                    TransferShipmentHeader.SetRange("Transfer-from Code", FromLocationCode);
                    TransferShipmentHeader.SetRange("Transfer-to Code", ToLocationCode_P);
                    if not TransferShipmentHeader.IsEmpty() then
                        exit(true);
                end;
        // SourceDocumentType::"Price Labeling":
        //     Error('Not Implemented!');
        end;
        exit(false);
    end;

    procedure CheckIfPurchReturnOrderIsExisting(var TargetDocument_PT: Record "Purchase Header"; SourceDocumentType_P: Option " ","Pull Back Document","Restacking Document","Price Labeling"; SourceDocumentNo_P: Code[20]; FromLocationCode_P: Code[10]; ToLocationCode_P: Code[10]): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        SourceType: Integer;
    begin
        case SourceDocumentType_P of
            SourceDocumentType_P::"Pull Back Document":
                SourceType := Database::"BET FN Pull Back Scan Request";
            SourceDocumentType_P::"Restacking Document":
                SourceType := Database::"BET FN Restacking Scan Request";
            //!!SourceDocumentType_P::"Price Labeling"      : // not implemented
            else
                SourceType := 0;
        end;

        // Prüfen ob es einen Reklamationsbeleg gibt.............
        PurchaseHeader.Reset();
        PurchaseHeader.SetCurrentKey("BET FN Source No", "Location Code", "BET FN Source Subtype", "BET FN Source Type");
        PurchaseHeader.SetRange("BET FN Source Type", SourceType);
        PurchaseHeader.SetRange("BET FN Source Subtype", 0);
        PurchaseHeader.SetRange("BET FN Source No", SourceDocumentNo_P);
        PurchaseHeader.SetRange("Location Code", FromLocationCode_P);
        if PurchaseHeader.FindFirst() then begin
            TargetDocument_PT := PurchaseHeader;

            if TargetDocument_PT.Status <> TargetDocument_PT.Status::Open then begin
                ReleasePurchaseDocument.PerformManualReopen(TargetDocument_PT);
                TargetDocument_PT.Get(TargetDocument_PT."Document Type", TargetDocument_PT."No.");
            end;
            exit(true);
        end;

        // Prüfen ob 
        // BEDAV FL / MS 11.03.16... es kann mehr als eine Rücksendung zu einem Rückzugsbeleg geben
        // Prüfen ob es einen geb. Rücksendung gibt.............
        // ReturnShipmentHeader.Reset();
        // ReturnShipmentHeader.SetCurrentKey("BET FN Source No", "Location Code", "BET FN Source Subtype", "BET FN Source Type");
        // ReturnShipmentHeader.SetRange("BET FN Source Type",SourceType);
        // ReturnShipmentHeader.SetRange("BET FN Source Subtype",0);
        // ReturnShipmentHeader.SetRange("BET FN Source No",SourceDocumentNo_P);
        // ReturnShipmentHeader.SetRange("Location Code",FromLocationCode_P);
        // if not ReturnShipmentHeader.IsEmpty() then
        //     exit(true);
        // ...BEDAV FL / MS 11.03.16 es kann mehr als eine Rücksendung zu einem Rückzugsbeleg geben
        exit(false);
    end;

    #endregion check functions

    #region scanning

    procedure CheckPullBackTransferScan(var TransferHeader_PT: Record "Transfer Header"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; IsCancel_P: Boolean)
    var
        BETFNPullBackHeader_LT: Record "BET FN Pull Back Header";
        PullBackSKUperLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        ItemVariant_LT: Record "Item Variant";
        ItemNotRequestedForPullBack_Err: Label 'Item %1 colour %2 is not requested for pull back.', Comment = '%1 = ItemVariant_LT."Item No."; %2 = ItemVariant_LT."BET FN Colour"';
    begin
        if (TransferHeader_PT."BET FN Source Type" <> Database::"BET FN Pull Back Scan Request")
            or IsCancel_P
        then
            exit;

        BETFNPullBackHeader_LT.LockTable();
        BETFNPullBackHeader_LT.Get(TransferHeader_PT."BET FN Source No");
        if not BETFNPullBackHeader_LT."Scan allow only this Items" then
            exit;

        ItemVariant_LT.Get(ItemNo_P, VariantCode_P);

        PullBackSKUperLocation_LT.Reset();
        PullBackSKUperLocation_LT.SetRange("Document No.", BETFNPullBackHeader_LT."No.");
        PullBackSKUperLocation_LT.SetRange("From Location Code", TransferHeader_PT."Transfer-from Code");
        PullBackSKUperLocation_LT.SetRange("Item No.", ItemNo_P);
        PullBackSKUperLocation_LT.SetRange(Colour, ItemVariant_LT."BET FN Colour");
        PullBackSKUperLocation_LT.SetRange("Ignore Size", false);
        if PullBackSKUperLocation_LT.IsEmpty() then
            Error(ItemNotRequestedForPullBack_Err, ItemVariant_LT."Item No.", ItemVariant_LT."BET FN Colour");
    end;

    procedure CheckPullBackPurchaseOrderScan(var PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
    var
        BETFNPullBackHeader_LT: Record "BET FN Pull Back Header";
        PullBackSKUperLocation_LT: Record "BET FN Pull Back SKU per Loc.";
        ItemVariant_LT: Record "Item Variant";
        ItemNotRequestedForPullBack_Err: Label 'Item %1 colour %2 is not requested for pull back.', Comment = '%1 = ItemVariant_LT."Item No."; %2 = ItemVariant_LT."BET FN Colour"';
    begin
        if (PurchaseHeader."BET FN Source Type" <> Database::"BET FN Pull Back Scan Request") then
            exit(false);

        BETFNPullBackHeader_LT.LockTable();
        BETFNPullBackHeader_LT.Get(PurchaseHeader."BET FN Source No");
        if not BETFNPullBackHeader_LT."Scan allow only this Items" then
            exit(false);

        ItemVariant_LT.Get(ItemNo, VariantCode);

        PullBackSKUperLocation_LT.Reset();
        PullBackSKUperLocation_LT.SetRange("Document No.", BETFNPullBackHeader_LT."No.");
        PullBackSKUperLocation_LT.SetRange("From Location Code", PurchaseHeader."Location Code");
        PullBackSKUperLocation_LT.SetRange("Item No.", ItemNo);
        PullBackSKUperLocation_LT.SetRange(Colour, ItemVariant_LT."BET FN Colour");
        PullBackSKUperLocation_LT.SetRange("Ignore Size", false);
        if PullBackSKUperLocation_LT.IsEmpty() then
            Error(ItemNotRequestedForPullBack_Err, ItemVariant_LT."Item No.", ItemVariant_LT."BET FN Colour");
        exit(true)
    end;


    /// <summary>
    /// Will finish the scan request if something is scanned and partly posting is NOT allowed.
    /// </summary>
    /// <param name="BETFNPullBackScanRequest"></param>
    procedure CheckPartlyPostingAllowed(var BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request")
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
    begin
        BETFNPullBackHeader.Get(BETFNPullBackScanRequest."Document No.");

        if not BETFNPullBackHeader."Allow partly posting" then
            if BETFNPullBackScanRequest."Shipped Quantity" > 0 then
                FinishScan(BETFNPullBackScanRequest, false)
    end;

    procedure StartScan(BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request")
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        NoTValidTypeErr: Label 'The Pull Back Scan Request dont support the document type %1', Comment = '%1="BET FN Pull Back Header"."Document Type"';
    begin
        BETFNPullBackHeader.Get(BETFNPullBackScanRequest."Document No.");
        case BETFNPullBackHeader."Document Type" of
            BETFNPullBackHeader."Document Type"::"Pull back-to Vendor":
                StartReturnOrderScan(BETFNPullBackScanRequest);

            BETFNPullBackHeader."Document Type"::"Pull back-to Location":
                StartTransferScan(BETFNPullBackScanRequest);
            else
                Error(NoTValidTypeErr, BETFNPullBackHeader."Document Type")
        end;
    end;

    procedure StartTransferScan(BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request")
    var
        TransferHeader: Record "Transfer Header";
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        NoTransferDocumentErr: Label 'No Transfer Document was created.';
        SourceDocumentType: Option " ","Pull Back Document","Restacking Document";

    begin
        CreateTransferOrderToPullBackOrRestackingDocument(SourceDocumentType::"Pull Back Document", BETFNPullBackScanRequest."Document No.", BETFNPullBackScanRequest."From Location Code", BETFNPullBackScanRequest."To Location Code", TransferHeader, false);
        Commit();

        if TransferHeader."No." <> '' then
            ScanCheckMgt.CreateScanDocument(TransferHeader, true)
        else
            Error(NoTransferDocumentErr);
    end;

    procedure StartReturnOrderScan(BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request")
    var
        PurchaseHeader: Record "Purchase Header";
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        NoPurchaseDocumentErr: Label 'No Purchase Document was created.';
        SourceDocumentType: Option " ","Pull Back Document","Restacking Document";
    begin
        CreatePurchaseReturnOrderToPullBackOrRestackingDocument(SourceDocumentType::"Pull Back Document", BETFNPullBackScanRequest."Document No.", BETFNPullBackScanRequest."From Location Code", BETFNPullBackScanRequest."To Location Code", PurchaseHeader, true);
        Commit();

        if PurchaseHeader."No." <> '' then
            ScanCheckMgt.CreateScanDocument(PurchaseHeader, true)
        else
            Error(NoPurchaseDocumentErr);
    end;

    procedure FinishScan(var BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request"; ShowConfirm: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        FinishPullBackScanQst: Label 'Do you really want to finish the scan process for the pull back %1?', Comment = '%1';
        IsHandled: Boolean;
    begin
        OnBeforeFinishScan(BETFNPullBackScanRequest, ShowConfirm, IsHandled);
        if IsHandled then
            exit;

        if ShowConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(FinishPullBackScanQst, BETFNPullBackScanRequest."Document No."), false) then
                exit;

        if not BETFNPullBackScanRequest."Scan Started" then
            BETFNPullBackScanRequest.Validate("Scan Started", true);

        BETFNPullBackScanRequest.Validate("Scan Finished", true);
        BETFNPullBackScanRequest.Modify();
    end;

    procedure FinishReturnScan(PurchaseHeader: Record "Purchase Header")
    var
        BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request";
        NoPullBackScanRequestErr: Label 'There is no pull back scan request for the purchase header %1', Comment = '%1';
    begin
        PurchaseHeader.TestField("No.");

        if PurchaseHeader."BET FN Source Type" <> Database::"BET FN Pull Back Scan Request" then
            exit;

        PurchaseHeader.TestField("BET FN Source No");
        BETFNPullBackScanRequest.Reset();
        BETFNPullBackScanRequest.SetCurrentKey("Document No.");
        BETFNPullBackScanRequest.SetRange("Document No.", PurchaseHeader."BET FN Source No");
        BETFNPullBackScanRequest.SetRange("From Location Code", PurchaseHeader."Location Code");
        BETFNPullBackScanRequest.LockTable();
        if BETFNPullBackScanRequest.FindFirst() then
            FinishScan(BETFNPullBackScanRequest, false)
        else
            Error(NoPullBackScanRequestErr, PurchaseHeader."No.");
    end;

    procedure FinishTransferScan(TransferHeader: Record "Transfer Header")
    var
        BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request";
        NoPullBackScanRequestErr: Label 'There is no pull back scan request for the transfer header %1', Comment = '%1';
    begin
        TransferHeader.TestField("No.");

        if (TransferHeader."BET FN Source Type" <> Database::"BET FN Pull Back Scan Request") then
            exit;

        TransferHeader.TestField("BET FN Source No");

        BETFNPullBackScanRequest.Reset();
        BETFNPullBackScanRequest.SetRange("Document No.", TransferHeader."BET FN Source No");
        BETFNPullBackScanRequest.SetRange("From Location Code", TransferHeader."Transfer-from Code");
        BETFNPullBackScanRequest.LockTable();

        if BETFNPullBackScanRequest.FindFirst() then begin
            TransferHeader.TestField("Transfer-from Code", BETFNPullBackScanRequest."From Location Code");
            TransferHeader.TestField("Transfer-to Code", BETFNPullBackScanRequest."To Location Code");

            FinishScan(BETFNPullBackScanRequest, false);
        end else
            Error(NoPullBackScanRequestErr, TransferHeader."No.");
    end;

    procedure FinishPullBackOrRestackingDocument(SourceDocumentType: Option " ","Pull Back Document","Restacking Document","Price Labeling"; SourceDocumentNo: Code[20]; FromLocationCode: Code[10]; ToLocationCode: Code[10]; AskQuestion: Boolean; ShowMessage: Boolean)
    var
        PullBackScanRequest: Record "BET FN Pull Back Scan Request";
        RestackingScanRequest: Record "BET FN Restacking Scan Request";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        CloseScanRequestsQst: Label 'There is no order / posted order for the scan request %1. Close the Scan request. Continue?', Comment = '%1';
        DocTypeNotDefinedErr: Label 'Document Type not defined.';
        FinishDoc_Qst: Label 'Finish Document %1. Continue?', Comment = '%1 = SourceDocumentNo_P';
        ScanRequestCompletedLbl: Label 'Scan request %1 completed successfully.', Comment = '%1 = SourceDocumentNo_P';
    begin
        if AskQuestion then
            if not ConfirmManagement.GetResponse(StrSubstNo(FinishDoc_Qst, SourceDocumentNo), true) then
                exit;

        // // find source document
        FindSourcePullBackOrRestackingDocument(SourceDocumentType, SourceDocumentNo, FromLocationCode, ToLocationCode, PullBackScanRequest, RestackingScanRequest, true);

        // check for existing document
        if SourceDocumentType <> SourceDocumentType::"Price Labeling" then
            if not CheckIfDocumentIsExisting(SourceDocumentType, SourceDocumentNo, FromLocationCode, ToLocationCode) then
                if AskQuestion then
                    if not ConfirmManagement.GetResponse(StrSubstNo(CloseScanRequestsQst, SourceDocumentNo), false) then
                        exit;

        //  update scan request status
        case SourceDocumentType of
            SourceDocumentType::"Pull Back Document":
                begin
                    if not PullBackScanRequest."Scan Started" then
                        PullBackScanRequest.Validate("Scan Started", true);

                    PullBackScanRequest.Validate("Scan Finished", true);
                    PullBackScanRequest.Modify();
                end;

            SourceDocumentType::"Restacking Document":
                begin
                    if not RestackingScanRequest."Scan started" then
                        RestackingScanRequest.Validate("Scan started", true);

                    RestackingScanRequest.Validate("Scan finished", true);
                    RestackingScanRequest.Modify();

                    IsHandled := false;
                    OnAfterFinishPullBackOrRestackingDocument(RestackingScanRequest, IsHandled);
                    if IsHandled then
                        exit;
                end;
            // SourceDocumentType::"Price Labeling":
            //     Error('Not Implemented!');
            else
                Error(DocTypeNotDefinedErr);
        end;

        if ShowMessage then
            Message(ScanRequestCompletedLbl, SourceDocumentNo);
    end;

    #endregion scanning

    [IntegrationEvent(false, false)]
    local procedure OnAfterFinishPullBackOrRestackingDocument(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishScan(var BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request"; ShowConfirm: Boolean; var IsHandled: Boolean)
    begin
    end;
}

