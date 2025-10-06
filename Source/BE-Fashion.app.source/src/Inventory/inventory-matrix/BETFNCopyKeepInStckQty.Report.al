/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
report 5079208 "BET FN Copy Keep In Stck Qty"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Copy Keep in Stock Quantity';
    ProcessingOnly = true;
    UseRequestPage = true;
    Extensible = true;
    Permissions = tabledata "BET FN Inventory Matrix" = ri,
                      tabledata "BET FN Keep In Stock Qties" = rmid,
                      tabledata "Item" = r,
                      tabledata "Location" = r;

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    field(CopyKeepInStQtyTyp; BETFNCopyKeepInStQtyTyp)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy Type';
                        ShowMandatory = true;
                        ToolTip = '"Copy all items to Locations: Will copy ALL keep in stock qty of all items found in the From-Location to the specified To-Locations. Copy one item to Locations: Will copy the keep in stock qty of the From-Item in any specified To-Locations.';
                        trigger OnValidate()
                        begin
                            CopyFromLocationGlobal := '';
                            CopyToLocationsGlobal := '';
                            CopyFromItemGlobal := '';

                            if BETFNCopyKeepInStQtyTyp = BETFNCopyKeepInStQtyTyp::"Copy all items to Locations" then
                                IsCopyAllItems := true
                            else
                                IsCopyAllItems := false;
                        end;
                    }
                    field(DeleteExistingKeepInStockQty; DeleteExistingKeepInStockQty_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Delete exisiting keep in stock qty.';
                        ToolTip = 'Specifies whether to delete keep in stock quantities for the items in the To-Location(s) before copying. It will delete all keep in stock qty records for the specified items in the specified locations.';
                    }
                }
                group("Copy-From Data")
                {
                    Caption = 'Copy-From Data';

                    field(CopyFromLocation; CopyFromLocationGlobal)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy From Location';
                        ToolTip = 'Specifies the Location to copy the keep in stock quantity from. Choose only one!';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Location.Reset();
                            Location.SetFilter(Code, GetLocationsFromMatrix());
                            if Page.RunModal(0, Location) = Action::LookupOK then
                                CopyFromLocationGlobal := Location.Code;
                        end;
                    }
                    group(CopyFromItemGroup)
                    {
                        ShowCaption = false;
                        Visible = not IsCopyAllItems;

                        field(CopyFromItem; CopyFromItemGlobal)
                        {
                            ApplicationArea = All;
                            Caption = 'Copy From Item';
                            ToolTip = 'Specifies the Item to copy the keep in stock quantity from. Choose only one!';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                Item.Reset();
                                Item.SetFilter("No.", GetItemsFromMatrix());
                                if Page.RunModal(0, Item) = Action::LookupOK then
                                    CopyFromItemGlobal := Item."No.";
                            end;
                        }

                        field(CopyFromStartingDate; CopyFromStartingDateGlobal)
                        {
                            ApplicationArea = All;
                            Caption = 'Copy From Starting Date';
                            ToolTip = 'Specifies the Starting Date to copy the keep in stock quantity from. Empty means all starting dates. Choose only one! ';
                        }
                    }
                }

                group("Copy-To Data")
                {
                    Caption = 'Copy-To Data';
                    field(CopyToLocations; CopyToLocationsGlobal)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy to Locations (Selection)';
                        ToolTip = 'Specifies the Locations to copy the keep in stock quantity to. Multiple locations possible!';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList: Page "Location List";
                        begin
                            LocationList.LookupMode(true);
                            if not (LocationList.RunModal() = Action::LookupOK) then
                                exit(false)
                            else
                                Text := LocationList.GetSelectionFilter();
                            exit(true);
                        end;
                    }
                }
            }
        }
    }

    trigger OnInitReport()
    begin
        BETFNCopyKeepInStQtyTyp := BETFNCopyKeepInStQtyTyp::"Copy all items to Locations";
        IsCopyAllItems := true;
    end;

    trigger OnPostReport()
    begin
        CheckFields();
        CopyKeepInStockQty();
    end;

    var
        TempInventoryMatrixLines: Record "BET FN Inventory Matrix" temporary;
        Item: Record Item;
        Location: Record Location;
        DeleteExistingKeepInStockQty_G: Boolean;
        IsCopyAllItems: Boolean;
        CopyFromLocationGlobal: Code[10];
        CopyFromItemGlobal: Code[20];
        CopyFromStartingDateGlobal: Date;
        BETFNCopyKeepInStQtyTyp: Enum "BET FN Copy Keep In St Qty Typ";
        CopyToLocationsGlobal: Text;

    procedure SetMatrix(var InventoryMatrixHeader_P: Record "BET FN Inventory Matrix"; var InventoryMatrixLines_PT: Record "BET FN Inventory Matrix")
    begin
        InventoryMatrixLines_PT.Reset();
        if InventoryMatrixLines_PT.FindSet() then
            repeat
                TempInventoryMatrixLines.Init();
                TempInventoryMatrixLines.TransferFields(InventoryMatrixLines_PT);
                TempInventoryMatrixLines.Insert();
            until InventoryMatrixLines_PT.Next() = 0;
    end;

    local procedure GetLocationsFromMatrix() LocationFilter: Text
    var
        TextBuilder: TextBuilder;
    begin
        TempInventoryMatrixLines.Reset();
        TempInventoryMatrixLines.SetFilter("Location Code", '<>%1', '');

        if TempInventoryMatrixLines.FindSet() then
            repeat
                if TextBuilder.Length <> 0 then
                    TextBuilder.Append('|');

                TextBuilder.Append(TempInventoryMatrixLines."Location Code")
            until TempInventoryMatrixLines.Next() = 0;
        LocationFilter := TextBuilder.ToText()
    end;

    local procedure GetItemsFromMatrix() ItemFilter: Text
    var
        TextBuilder: TextBuilder;
    begin
        TempInventoryMatrixLines.Reset();
        TempInventoryMatrixLines.SetFilter("Item No.", '<>%1', '');

        if TempInventoryMatrixLines.FindSet() then
            repeat
                if TextBuilder.Length <> 0 then
                    TextBuilder.Append('|');

                TextBuilder.Append(TempInventoryMatrixLines."Item No.")
            until TempInventoryMatrixLines.Next() = 0;
        ItemFilter := TextBuilder.ToText()
    end;

    local procedure CopyKeepInStockQty()
    var
        BETFNKeepInStockQtiesCopyFrom: Record "BET FN Keep In Stock Qties";
        BETFNKeepInStockQtiesCopyTo: Record "BET FN Keep In Stock Qties";
        ConfirmManagement: Codeunit "Confirm Management";
        Dialog: Dialog;
        Counter: Integer;
        CountTotal: Integer;
        CopyFromItemLbl: Label ' item #2########', Comment = '%2';
        CopyFromLocationLbl: Label 'Copy from location #1########', Comment = '%1';
        CopyKeepInStockQuantitiesQstForAllItemsQst: Label 'Would you like to copy the keep in stock quantities from location %1 to location selection %2 for all items?', Comment = '%1 %2';
        CopyKeepInStockQuantitiesQstForOneItemQst: Label 'Would you like to copy the keep in stock quantities from location %1 to location selection %2 for item %3?', Comment = '%1 %2 %3';
        CopyToLocationLbl: Label ' to location #3########', Comment = '%3';
        NoKeepInStockQtyLines2Err: Label 'There are no Keep in Stock Quantities to copy from Location Code = %1. Please check your input.', Comment = '%1=Location Code';
        NoKeepInStockQtyLinesErr: Label 'There are no Keep in Stock Quantities to copy from Location Code = ''%1'', Item Code = ''%2''. Please check your input.', Comment = '%1=Location Code; %2=Item Code';
        NoToLocationsFoundErr: Label 'There are no Locations (%1). Please check your input!', Comment = '%1=Location Filter';
        TotalLbl: Label 'Total        @4@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
    begin
        if IsCopyAllItems then begin
            if not ConfirmManagement.GetResponse(StrSubstNo(CopyKeepInStockQuantitiesQstForAllItemsQst, CopyFromLocationGlobal, CopyToLocationsGlobal), false) then
                exit
        end else
            if not ConfirmManagement.GetResponse(StrSubstNo(CopyKeepInStockQuantitiesQstForOneItemQst, CopyFromLocationGlobal, CopyToLocationsGlobal, CopyFromItemGlobal), false) then
                exit;

        // Delete the keep in Stock qty if desired
        if DeleteExistingKeepInStockQty_G then begin
            BETFNKeepInStockQtiesCopyTo.Reset();
            BETFNKeepInStockQtiesCopyTo.SetRange("Location Code", CopyToLocationsGlobal);
            if not IsCopyAllItems then
                BETFNKeepInStockQtiesCopyTo.SetRange("Item No.", CopyFromItemGlobal);

            if not BETFNKeepInStockQtiesCopyTo.IsEmpty() then
                BETFNKeepInStockQtiesCopyTo.DeleteAll();
        end;

        // Get all keep in stock qty records to copy from 
        BETFNKeepInStockQtiesCopyFrom.Reset();
        BETFNKeepInStockQtiesCopyFrom.SetRange("Location Code", CopyFromLocationGlobal);
        if not IsCopyAllItems then
            BETFNKeepInStockQtiesCopyFrom.SetRange("Item No.", CopyFromItemGlobal);
        if CopyFromStartingDateGlobal <> 0D then
            BETFNKeepInStockQtiesCopyFrom.SetRange("Starting Date", CopyFromStartingDateGlobal);

        if not BETFNKeepInStockQtiesCopyFrom.FindSet() then
            if not IsCopyAllItems then
                Error(NoKeepInStockQtyLinesErr, CopyFromLocationGlobal, CopyFromItemGlobal)
            else
                Error(NoKeepInStockQtyLines2Err, CopyFromLocationGlobal);

        Dialog.Open(CopyFromLocationLbl + CopyToLocationLbl + CopyFromItemLbl + TotalLbl);
        CountTotal := BETFNKeepInStockQtiesCopyFrom.Count();

        Dialog.Update(1, CopyFromLocationGlobal);
        Dialog.Update(2, CopyFromItemGlobal);
        repeat
            Counter := Counter + 1;
            Dialog.Update(4, Round(Counter / CountTotal * 10000, 1));

            // find all Locations to Copy to
            Clear(Location);
            Location.SetFilter(Code, CopyToLocationsGlobal);

            if not Location.FindSet() then
                Error(NoToLocationsFoundErr, CopyToLocationsGlobal);
            repeat
                Dialog.Update(3, Location.Code);
                CreateKeepInStockQtyLine(BETFNKeepInStockQtiesCopyFrom, Location.Code)
            until Location.Next() = 0;

        until BETFNKeepInStockQtiesCopyFrom.Next() = 0
    end;

    local procedure CheckFields()
    var
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
        ItemFieldsNotSpecifiedErr: Label 'You have to specify the fields "Copy from Item" and "Copy to Item" first!';
        LocationFieldsNotSpecifiedErr: Label 'You have to specify the fields "Copy from Location" and "Copy to Location" first!';
        NoKeepInStockQtyForItemErr: Label 'There are no Keep in Stock Quantities for the Item %1 to copy from!', Comment = '%1=Item Code';
        NoKeepInStockQtyForLocationErr: Label 'There are no Keep in Stock Quantities for the Location %1 to copy from!', Comment = '%1=Location Code';
        NotAllowedForDefaultItemsErr: Label 'Not allowed for Default Items.';
    begin

        if (CopyFromLocationGlobal = '') or (CopyToLocationsGlobal = '') then
            Error(LocationFieldsNotSpecifiedErr);

        if not IsCopyAllItems then begin
            Item.Get(CopyFromItemGlobal);
            if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then
                Error(NotAllowedForDefaultItemsErr);

            if CopyFromItemGlobal = '' then
                Error(ItemFieldsNotSpecifiedErr)
        end;

        BETFNKeepInStockQties.SetRange("Location Code", CopyFromLocationGlobal);
        if BETFNKeepInStockQties.IsEmpty() then
            Error(NoKeepInStockQtyForLocationErr, CopyFromLocationGlobal);

        if not IsCopyAllItems then begin
            BETFNKeepInStockQties.SetRange("Item No.", CopyFromItemGlobal);
            if BETFNKeepInStockQties.IsEmpty() then
                Error(NoKeepInStockQtyForItemErr, CopyFromItemGlobal);
        end;
    end;

    local procedure CreateKeepInStockQtyLine(BETFNKeepInStockQtiesCopyFrom: Record "BET FN Keep In Stock Qties"; LocationCode: Code[10])
    var
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
    begin
        Clear(BETFNKeepInStockQties);
        if not BETFNKeepInStockQties.Get(BETFNKeepInStockQtiesCopyFrom."Item No.", BETFNKeepInStockQtiesCopyFrom."Variant Code", LocationCode, BETFNKeepInStockQtiesCopyFrom."Starting Date") then begin
            BETFNKeepInStockQties.Init();
            BETFNKeepInStockQties.TransferFields(BETFNKeepInStockQtiesCopyFrom);
            BETFNKeepInStockQties.Validate("Location Code", LocationCode);

            OnBeforeInsertKeepInStockQtyFromCopyLine(BETFNKeepInStockQties, BETFNKeepInStockQtiesCopyFrom, LocationCode);
            BETFNKeepInStockQties.Insert(true);

            SetEndingDateOnExistingKeepInStockQtyLines(BETFNKeepInStockQtiesCopyFrom)
        end;
        if BETFNKeepInStockQties."Keep in Stock Quantity" <> BETFNKeepInStockQtiesCopyFrom."Keep in Stock Quantity" then begin
            BETFNKeepInStockQties."Keep in Stock Quantity" := BETFNKeepInStockQtiesCopyFrom."Keep in Stock Quantity";
            BETFNKeepInStockQties.Modify();
        end;
    end;

    local procedure SetEndingDateOnExistingKeepInStockQtyLines(BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties")
    var
        BETFNKeepInStockQties2: Record "BET FN Keep In Stock Qties";
    begin
        BETFNKeepInStockQties2.Reset();
        BETFNKeepInStockQties2.SetRange("Item No.", BETFNKeepInStockQties."Item No.");
        BETFNKeepInStockQties2.SetRange("Variant Code", BETFNKeepInStockQties."Variant Code");
        BETFNKeepInStockQties2.SetRange("Location Code", BETFNKeepInStockQties."Location Code");
        BETFNKeepInStockQties2.SetFilter("Ending Date", '%1|>=%2', 0D, BETFNKeepInStockQties."Starting Date");
        BETFNKeepInStockQties2.SetFilter("Starting Date", '<%1', BETFNKeepInStockQties."Starting Date");

        if not BETFNKeepInStockQties2.FindSet(true) then
            exit;
        repeat
            BETFNKeepInStockQties2.Validate("Ending Date", CalcDate('<-1D>', BETFNKeepInStockQties."Starting Date"));
            BETFNKeepInStockQties2.Modify(true);
        until BETFNKeepInStockQties2.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertKeepInStockQtyFromCopyLine(var BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties"; BETFNKeepInStockQtiesCopyFrom: Record "BET FN Keep In Stock Qties"; LocationCode: Code[10])
    begin
    end;
}