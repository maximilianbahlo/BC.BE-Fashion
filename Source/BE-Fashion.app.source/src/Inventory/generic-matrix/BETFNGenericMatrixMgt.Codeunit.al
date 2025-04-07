/// <summary>
/// [generic-matrix]
/// Modules: 
/// </summary>
codeunit 5079299 "BET FN Generic Matrix Mgt"
{
    Access = Public;

    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNColourAssigned: Record "BET FN Colours Assigned";
        BETFNLocationGroup: Record "BET FN Location Group";
        BETFNSizeRunAssigned: Record "BET FN Size Runs Assigned";
        Item: Record Item;
        Location: Record Location;
        LastSizeRun: Code[10];
        TransferToLocation: Code[10];
        DateFilter: Date;
        GotFashionICSetup: Boolean;
        SizeLineNo: Integer; // refers to the last line with sizes 
        ColourNotFoundErr: Label 'Colour %1 not found for item %2 in %3.', Comment = '%1 = Colour code, %2 = Item code, %3 = Table caption';
        ItemNoisEmptyErr: Label 'Item number not found. Please specify a item.';
        ItemNotFoundErr: Label 'Item %1 not found in %2.', Comment = '%1 = Item code, %2 = Table caption';
        LocationGroupCodeisEmptyErr: Label 'Location Group Code not found. Please specify a location group.';

        LocationGroupNotFoundErr: Label 'Location group %1 not found in %2.', Comment = '%1 = location group code, %2 = Table caption';
        SizeRunNotFoundErr: Label 'Size Run %1 not found for item %2 in %3.', Comment = '%1 = Size run code, %2 = Item code, %3 = Table caption';


    // ------------------------------------ Setter Functions ------------------------------------

    /// <summary>
    /// SetFilter.
    /// </summary>
    /// <param name="LocationGroupCode">Code[10].</param>
    /// <param name="ItemCode">Code[10].</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="Date">Date.</param>
    /// <param name="OwnLocation">Code[10].</param>
    [Obsolete('#31833. Pending removal - Replaced by function SetRecordFilters', '24.1')]
    procedure SetFilter(LocationGroupCode: Code[10]; ItemCode: Code[10]; SizeRunCode: Code[10]; ColourCode: Code[35]; Date: Date; OwnLocation: Code[10]);
    begin
        SetLocationGroupCode(LocationGroupCode);
        SetItemNo(ItemCode);
        SetSizeRunCode(SizeRunCode);
        SetColourCode(ColourCode);
        SetDateFilter(Date);
        SetOwnLocation(OwnLocation);
    end;

    /// <summary>
    ///  Set the filter to built the Matrix 
    /// </summary>
    /// <param name="LocationGroupCode">Necessary</param>
    /// <param name="ItemCode">Necessary</param>
    /// <param name="SizeRunCode">Optional</param>
    /// <param name="ColourCode">Optional</param>
    /// <param name="Date">Optional, default Workdate</param>
    /// <param name="OwnLocation">Code[10].</param>
    procedure SetRecordFilters(LocationGroupCode: Code[10]; ItemCode: Code[20]; SizeRunCode: Code[10]; ColourCode: Code[35]; Date: Date; OwnLocation: Code[10]);
    begin
        SetLocationGroupCode(LocationGroupCode);
        SetItemNo(ItemCode);
        SetSizeRunCode(SizeRunCode);
        SetColourCode(ColourCode);
        SetDateFilter(Date);
        SetOwnLocation(OwnLocation);
    end;

    local procedure SetLocationGroupCode(LocationGroupCode: Code[10])
    var
        LocationFilter: Text;
    begin
        if LocationGroupCode <> '' then begin
            BETFNLocationGroup.Reset();
            BETFNLocationGroup.SetRange(Code, LocationGroupCode);
            if not BETFNLocationGroup.FindFirst() then
                Error(LocationGroupNotFoundErr, LocationGroupCode, BETFNLocationGroup.TableCaption());

            LocationFilter := BETFNLocationGroup.GetLocationFilter(BETFNLocationGroup.Code, CompanyName());
            Location.Reset();
            Location.SetFilter(Code, LocationFilter);
        end else
            Error(LocationGroupCodeisEmptyErr);
    end;

    local procedure SetItemNo(ItemNo: Code[20])
    begin
        if ItemNo <> '' then begin
            Item.Reset();
            Item.SetRange("No.", ItemNo);
            if not Item.FindFirst() then
                Error(ItemNotFoundErr, ItemNo, Item.TableCaption());
        end else
            Error(ItemNoisEmptyErr);
    end;

    local procedure SetSizeRunCode(SizeRunCode: Code[10])
    begin
        BETFNSizeRunAssigned.Reset();
        BETFNSizeRunAssigned.SetRange("Item No.", Item."No.");
        if SizeRunCode <> '' then
            BETFNSizeRunAssigned.SetRange("Size Run", SizeRunCode);
        if not BETFNSizeRunAssigned.FindFirst() then
            Error(SizeRunNotFoundErr, SizeRunCode, Item."No.", BETFNSizeRunAssigned.TableCaption());
    end;

    local procedure SetColourCode(ColourCode: Code[35])
    begin
        BETFNColourAssigned.Reset();
        BETFNColourAssigned.SetRange("Item No.", Item."No.");
        if ColourCode <> '' then
            BETFNColourAssigned.SetRange("Colour Code", ColourCode);
        if not BETFNColourAssigned.FindFirst() then
            Error(ColourNotFoundErr, ColourCode, Item."No.", BETFNColourAssigned.TableCaption());
    end;

    local procedure SetDateFilter(Date: Date)
    begin
        if Date = 0D then
            DateFilter := WorkDate()
        else
            DateFilter := Date;
    end;

    /// <summary>
    /// Set the own location to filter out the tranfer-to-location 
    /// </summary>
    /// <param name="OwnLocation">The location to transfer item to</param>
    local procedure SetOwnLocation(OwnLocation: Code[10])
    begin
        TransferToLocation := OwnLocation;
    end;

    //------------------------------------ ----------------- ------------------------------------

    /// <summary>
    /// CreateMatrix.
    /// </summary>
    /// <param name="BETFNGenericMatrix">VAR Record "BET FN Generic Matrix".</param>
    /// <returns>Return variable MaxNoOfSizes of type Integer.</returns>
    procedure CreateMatrix(var BETFNGenericMatrix: Record "BET FN Generic Matrix") MaxNoOfSizes: Integer
    var
        TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix" temporary; // To save all needed data to calculate and fill the fields
        hasQuantityLine: Boolean; // true = has availability or inventory line, false = no availability or inventory line
        NoOfSizes: Integer;
    begin
        BETFNGenericMatrix.DeleteAll();
        BETFNGenericMatrix.Reset();
        Clear(TempBETFNGenericMatrixCopy);
        SizeLineNo := 0;
        LastSizeRun := '0';
        NoOfSizes := 0;
        MaxNoOfSizes := 0;

        if Item.FindSet() then
            repeat
                if BETFNSizeRunAssigned.FindSet() then
                    repeat
                        // 1. Set up TempBETFNGenericMatrixCopy.
                        Clear(TempBETFNGenericMatrixCopy);
                        TempBETFNGenericMatrixCopy."Item No." := Item."No.";
                        TempBETFNGenericMatrixCopy."Item Description" := Item.Description;
                        TempBETFNGenericMatrixCopy."Size Run" := BETFNSizeRunAssigned."Size Run";
                        NoOfSizes := GetSizeFields(TempBETFNGenericMatrixCopy, BETFNSizeRunAssigned."Size Run");
                        if NoOfSizes > MaxNoOfSizes then
                            MaxNoOfSizes := NoOfSizes;

                        // 2. Check if Size Run has changed.
                        if not (TempBETFNGenericMatrixCopy."Size Run" = LastSizeRun) or (TempBETFNGenericMatrixCopy."Size Run" = '') then begin
                            // 2.1. if so, Create a new line and save this line in "TempBETFNGenericMatrixLastSizeRun".
                            CreateNewLine(BETFNGenericMatrix, TempBETFNGenericMatrixCopy, BETFNGenericMatrix."Line Type"::"Location-Item-SizeRun");
                            SizeLineNo := BETFNGenericMatrix."Entry No."; // for the page caption
                            LastSizeRun := BETFNGenericMatrix."Size Run";
                            hasQuantityLine := false;
                        end;

                        // 3. Find all variants for this specific size run.
                        if BETFNColourAssigned.FindSet() then
                            repeat
                                if Location.FindSet() then
                                    repeat
                                        if Location.Code <> TransferToLocation then begin // removes Transfer-to-Location from the matrix 
                                            // 3.1. Set and unset all relevent descriptions.
                                            TempBETFNGenericMatrixCopy."Item No." := '';
                                            TempBETFNGenericMatrixCopy."Size Run" := '';
                                            TempBETFNGenericMatrixCopy.Colour := BETFNColourAssigned."Colour Code";
                                            TempBETFNGenericMatrixCopy."Colour Description" := CopyStr(Format(BETFNColourAssigned."Colour Code") + ' (' + BETFNColourAssigned."Colour Description" + ')', 1, MaxStrLen(TempBETFNGenericMatrixCopy."Colour Description"));
                                            TempBETFNGenericMatrixCopy."Location Code" := Location.Code;

                                            // 4. Insert the Quantity for the specific case.
                                            if (Location."BET FN Active" = true) and (Location."BET FN Main Warehouse" = true) then begin // false = set inventory, true = set availability
                                                                                                                                          // Availability
                                                TempBETFNGenericMatrixCopy."Size Line No." := SizeLineNo;
                                                // 4.1 Create a new line with all specified descriptions.
                                                CreateNewLine(BETFNGenericMatrix, TempBETFNGenericMatrixCopy, BETFNGenericMatrix."Line Type"::Availability);
                                                // 4.2 Get all needed information to calculate the availability.
                                                GetSizeFields(TempBETFNGenericMatrixCopy, BETFNSizeRunAssigned."Size Run");
                                                TempBETFNGenericMatrixCopy."Location Code" := Location.Code;
                                                TempBETFNGenericMatrixCopy."Item No." := Item."No.";
                                                TempBETFNGenericMatrixCopy.Colour := BETFNColourAssigned."Colour Code";
                                                TempBETFNGenericMatrixCopy."Size Run" := BETFNSizeRunAssigned."Size Run";
                                                if GetAvailabilityFields(TempBETFNGenericMatrixCopy, DateFilter) then begin
                                                    TempBETFNGenericMatrixCopy."Location Code" := '';
                                                    TempBETFNGenericMatrixCopy."Item No." := '';
                                                    TempBETFNGenericMatrixCopy."Size Run" := '';
                                                    ModifyLine(BETFNGenericMatrix, TempBETFNGenericMatrixCopy);
                                                    hasQuantityLine := true;
                                                end else
                                                    BETFNGenericMatrix.Delete();
                                            end else
                                                if (Location."BET FN Active" = true) and (Location."BET FN Main Warehouse" = false) then begin
                                                    // Inventory
                                                    TempBETFNGenericMatrixCopy."Size Line No." := SizeLineNo;
                                                    // 4.1 Create a new line with all specified descriptions.
                                                    CreateNewLine(BETFNGenericMatrix, TempBETFNGenericMatrixCopy, BETFNGenericMatrix."Line Type"::Inventory);
                                                    // 4.2 Get all needed information to calculate the inventory.
                                                    GetSizeFields(TempBETFNGenericMatrixCopy, BETFNSizeRunAssigned."Size Run");
                                                    TempBETFNGenericMatrixCopy."Location Code" := Location.Code;
                                                    TempBETFNGenericMatrixCopy."Item No." := Item."No.";
                                                    TempBETFNGenericMatrixCopy."Item Description" := Item.Description;
                                                    TempBETFNGenericMatrixCopy."Size Run" := BETFNSizeRunAssigned."Size Run";
                                                    if GetInventoryFields(TempBETFNGenericMatrixCopy) then begin
                                                        TempBETFNGenericMatrixCopy."Location Code" := '';
                                                        TempBETFNGenericMatrixCopy."Item No." := '';
                                                        TempBETFNGenericMatrixCopy."Item Description" := '';
                                                        TempBETFNGenericMatrixCopy."Size Run" := '';
                                                        ModifyLine(BETFNGenericMatrix, TempBETFNGenericMatrixCopy);
                                                        hasQuantityLine := true;
                                                    end else
                                                        BETFNGenericMatrix.Delete();
                                                end;
                                        end;
                                    until Location.Next() = 0;
                            until BETFNColourAssigned.Next() = 0;

                        // Check if there is any availability or inventory line. If not, delete the size run line.
                        if not hasQuantityLine then begin
                            BETFNGenericMatrix.Get(SizeLineNo);
                            BETFNGenericMatrix.Delete();
                        end;

                    until BETFNSizeRunAssigned.Next() = 0;
            until Item.Next() = 0;
    end;

    /// <summary>
    /// Creates a new line and insert all fields from TempBETFNGenericMatrixCopy.
    /// </summary>
    /// <param name="BETFNGenericMatrix">The record to build the matrix.</param>
    /// <param name="TempBETFNGenericMatrixCopy">The Record with all needed information to create a new line.</param>
    /// <param name="LineType">One Line Type from "BETFNGenericMatrixLineType."</param>
    procedure CreateNewLine(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix" temporary; LineType: Enum "BET FN Gen Matrix Line Type")
    var
        EntryNo: Integer;
    begin
        if BETFNGenericMatrix.FindLast() then
            EntryNo := BETFNGenericMatrix."Entry No." + 1
        else begin
            BETFNGenericMatrix.Init();
            EntryNo := 1;
        end;

        BETFNGenericMatrix.TransferFields(TempBETFNGenericMatrixCopy);
        BETFNGenericMatrix."Entry No." := EntryNo;
        BETFNGenericMatrix."Line Type" := LineType;
        BETFNGenericMatrix.Insert();
        Clear(TempBETFNGenericMatrixCopy);
    end;

    /// <summary>
    /// Modifies the line with the same Entry No. as BETFNGenericMatrix.
    /// </summary>
    /// <param name="BETFNGenericMatrix">The record to build the matrix.</param>
    /// <param name="TempBETFNGenericMatrixCopy">The Record with all needed information to modify the line.</param>
    procedure ModifyLine(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix" temporary)
    var
        GenericMatrixRecRef: RecordRef;
        TempMatrixRecRef: RecordRef;
        GenericMatrixFieldRef: FieldRef;
        TempMatrixFieldRef: FieldRef;
        I: Integer;
        str: Text[1024];
    begin
        GenericMatrixRecRef.GetTable(BETFNGenericMatrix);
        TempMatrixRecRef.GetTable(TempBETFNGenericMatrixCopy);
        //start with I = 3 so we dont change the Entry number or the Line Type
        for I := 3 to TempMatrixRecRef.FieldCount() do begin
            GenericMatrixFieldRef := GenericMatrixRecRef.FieldIndex(I);
            TempMatrixFieldRef := TempMatrixRecRef.FieldIndex(I);
            str := '';
            str := StrSubstNo('%1', TempMatrixFieldRef.Value());
            if str <> '' then
                GenericMatrixFieldRef.Value(TempMatrixFieldRef.Value());
        end;
        GenericMatrixRecRef.SetTable(BETFNGenericMatrix);
        BETFNGenericMatrix.Modify();
    end;

    /// <summary>
    /// Insert the sizes from the specified size run into the TempBETFNGenericMatrixCopy.
    /// </summary>
    /// <param name="TempBETFNGenericMatrixCopy">The Record with all needed information to modify the line.</param>
    /// <param name="SizeRunCode">The Size Run to get the sizes.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure GetSizeFields(var TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix" temporary; SizeRunCode: Code[10]): Integer
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        //ItemVariant: Record "Item Variant";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        NextFieldNo: Integer;
    begin
        //TempBETFNGenericMatrixCopy."Entry No." := 1;
        RecRef.GetTable(TempBETFNGenericMatrixCopy);
        NextFieldNo := 0;
        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetCurrentKey("Size Run", Sequence);
        BETFNSizesAssigned.SetRange("Size Run", SizeRunCode);

        if BETFNSizesAssigned.FindSet() then
            repeat
                NextFieldNo := NextFieldNo + 1;
                if RecRef.FieldExist(NextFieldNo + 1000) then begin
                    FieldRef := RecRef.Field(NextFieldNo + 1000);
                    FieldRef.Value(BETFNSizesAssigned.Size);
                end;
            until (BETFNSizesAssigned.Next() = 0) or (NextFieldNo = 40);
        RecRef.SetTable(TempBETFNGenericMatrixCopy);
        exit(NextFieldNo);
    end;

    // -----------------------------------------------------------------------------
    /// <summary>
    /// Sets and calculates all necessary fields for the Line Type "Inventory".
    /// </summary>
    /// <param name="TempBETFNGenericMatrixCopy">The Record with all needed information to calculate the inventory.</param>
    /// <returns>true if at leat one size has an inventory.</returns>
    procedure GetInventoryFields(var TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix") hasInventory: Boolean
    var
        LocationInventory: Record Location;
        ItemVariant: Record "Item Variant";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        Quantity: Decimal;
        TotalQuantity: Decimal;
        i: Integer;
        str: Text;
    begin
        GetFashionICSetup();
        RecRef.GetTable(TempBETFNGenericMatrixCopy);
        hasInventory := false;
        LocationInventory.Get(TempBETFNGenericMatrixCopy."Location Code"); // has to exist

        for i := 1001 to 1040 do
            if RecRef.FieldExist(i) then begin
                FieldRef := RecRef.Field(i);
                str := '';
                str := StrSubstNo('%1', FieldRef.Value());
                if str <> '' then begin
                    Quantity := 0;
                    if GetItemVariant(ItemVariant, TempBETFNGenericMatrixCopy."Item No.", TempBETFNGenericMatrixCopy."Size Run", FieldRef.Value, TempBETFNGenericMatrixCopy.Colour, false) then
                        if (LocationInventory."BET FN Attached To Company" <> '') and (BETFNIntercompanySetup."Use IC Transfer Order") and (BETFNIntercompanySetup."Use Fashion IC") then
                            Quantity := GetInventory(ItemVariant.Code, TempBETFNGenericMatrixCopy, LocationInventory."BET FN Attached To Company")
                        else
                            Quantity := GetInventory(ItemVariant.Code, TempBETFNGenericMatrixCopy, CopyStr(CompanyName(), 1, 30));
                    FieldRef.Value(Quantity);
                    TotalQuantity := TotalQuantity + Quantity;

                    if Quantity > 0 then
                        hasInventory := true;
                end;
            end;
        if hasInventory then begin
            RecRef.SetTable(TempBETFNGenericMatrixCopy);
            TempBETFNGenericMatrixCopy."Total Quantity" := TotalQuantity;
        end;
        exit(hasInventory);
    end;

    /// <summary>
    /// GetInventory.
    /// </summary>
    /// <param name="ItemVariant">Record "Item Variant".</param>
    /// <param name="TempBETFNGenericMatrixCopy">Record "BET FN Generic Matrix".</param>
    /// <returns>Return variable Quantity of type Decimal.</returns>
    [Obsolete('#29392 replaced by GetInventory with ChangeCompany()', '23.1')]
    procedure GetInventory(ItemVariant: Record "Item Variant"; TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix") Quantity: Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetCurrentKey("Item No.", "Variant Code");
        ItemLedgerEntry.SetRange("Item No.", TempBETFNGenericMatrixCopy."Item No.");
        ItemLedgerEntry.SetRange("Variant Code", ItemVariant.Code);
        ItemLedgerEntry.SetRange("Location Code", TempBETFNGenericMatrixCopy."Location Code");

        if not ItemLedgerEntry.IsEmpty then begin
            ItemLedgerEntry.CalcSums(Quantity);
            Quantity := ItemLedgerEntry.Quantity;
        end;
    end;

    local procedure GetInventory(ItemVariantCode: Code[10]; TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix"; CompanyName: Text[30]) Quantity: Decimal
    var
        BETFNReplenishmentMgt: Codeunit "BET FN Replenishment Mgt";
    begin
        Quantity := BETFNReplenishmentMgt.GetInventoryQtyEx(TempBETFNGenericMatrixCopy."Item No.", ItemVariantCode, TempBETFNGenericMatrixCopy."Location Code", CompanyName, false);
        exit(Quantity);

    end;

    /// <summary>
    /// Sets and calculates all necessary fields for the Line Type "Availability".
    /// </summary>    
    /// <param name="TempBETFNGenericMatrixCopy">The Record with all needed information to calculate the availability.</param>
    /// <param name="Date">The specific day on which the availability is to be calculated.</param>
    /// <returns>true if at leat one size is available.</returns>
    procedure GetAvailabilityFields(var TempBETFNGenericMatrixCopy: Record "BET FN Generic Matrix"; Date: Date) hasAvailability: Boolean
    var
        ItemVariant: Record "Item Variant";
        BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        Quantity: Decimal;
        TotalQuantity: Decimal;
        i: Integer;
        str: Text;
    begin
        RecRef.GetTable(TempBETFNGenericMatrixCopy);
        hasAvailability := false;

        for i := 1001 to 1040 do
            if RecRef.FieldExist(i) then begin
                FieldRef := RecRef.Field(i);
                str := '';
                str := StrSubstNo('%1', FieldRef.Value());
                if str <> '' then begin
                    Quantity := 0;
                    if GetItemVariant(ItemVariant, TempBETFNGenericMatrixCopy."Item No.", TempBETFNGenericMatrixCopy."Size Run", FieldRef.Value, TempBETFNGenericMatrixCopy.Colour, false) then
                        Quantity := BETFNAvailabilityCalcMgt.GetVariantAvailability(ItemVariant, Date, TempBETFNGenericMatrixCopy."Location Code");

                    FieldRef.Value(Quantity);
                    TotalQuantity := TotalQuantity + Quantity;

                    if Quantity > 0 then
                        hasAvailability := true;
                end;
            end;
        if hasAvailability then begin
            RecRef.SetTable(TempBETFNGenericMatrixCopy);
            TempBETFNGenericMatrixCopy."Total Quantity" := TotalQuantity;
        end;
        exit(hasAvailability);
    end;

    /// <summary>
    /// GetItemVariant.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="SizeCode">Code[10].</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="ThrowError">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItemVariant(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; SizeRunCode: Code[10]; SizeCode: Code[10]; ColourCode: Code[35]; ThrowError: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.',
        Comment = '%1 = ItemVariant.FieldCaption("Item No."), %2 = ItemVariant."Item No.", %3 = ItemVariant.FieldCaption("BET FN Size Run"), %4 = ItemVariant."BET FN Size Run", %5 = ItemVariant.FieldCaption("BET FN Size"), %6 =  ItemVariant."BET FN Size", %7 = ItemVariant.FieldCaption("BET FN Colour"), %8 =  ItemVariant."BET FN Colour")';
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant.SetRange("Item No.", ItemNo);
        if SizeRunCode <> '' then
            ItemVariant.SetRange("BET FN Size Run", SizeRunCode);
        if SizeCode <> '' then
            ItemVariant.SetRange("BET FN Size", SizeCode);
        if ColourCode <> '' then
            ItemVariant.SetRange("BET FN Colour", ColourCode);
        if ThrowError then begin
            ItemVariant.FindFirst();
            if ItemVariant.Next() <> 0 then
                Error(MultipleVariantsErr,
                    ItemVariant.FieldCaption("Item No."), ItemVariant."Item No.",
                    ItemVariant.FieldCaption("BET FN Size Run"), ItemVariant."BET FN Size Run",
                    ItemVariant.FieldCaption("BET FN Size"), ItemVariant."BET FN Size",
                    ItemVariant.FieldCaption("BET FN Colour"), ItemVariant."BET FN Colour");
        end else
            if ItemVariant.FindFirst() and (ItemVariant.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    local procedure GetFashionICSetup()
    begin
        if GotFashionICSetup then
            exit;
        BETFNIntercompanySetup.Get();
        GotFashionICSetup := true;
    end;
}