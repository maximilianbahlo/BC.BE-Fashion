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

    requestpage
    {
        layout
        {
            area(content)
            {
                group(Options)
                {
                    field("CopyKeepInStQtyTyp"; BETFNCopyKeepInStQtyTyp)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy Type';
                        ShowMandatory = true;
                        ToolTip = '"Copy all items to Locations: Will copy ALL keep in stock qty of all items found in the From-Location to the specified To-Locations. Copy one item to Locations: Will copy the keep in stock qty of the From-Item in any specified To-Locations.';
                        trigger OnValidate()
                        begin
                            CopyFromLocation := '';
                            CopyToLocations := '';
                            CopyFromItem := '';

                            if BETFNCopyKeepInStQtyTyp = BETFNCopyKeepInStQtyTyp::"Copy all items to Locations" then
                                IsCopyAllItems := true
                            else
                                IsCopyAllItems := false;
                        end;
                    }
                    field("DeleteExistingKeepInStockQty"; DeleteExistingKeepInStockQty)
                    {
                        ApplicationArea = All;
                        Caption = 'Delete exisiting keep in stock qty.';
                        ToolTip = 'Specifies whether to delete keep in stock quantities for the items in the To-Location(s) before copying. It will delete all keep in stock qty records for the specified items in the specified locations.';
                    }
                }
                group("Copy-From Data")
                {
                    Caption = 'Copy-From Data';

                    field(CopyFromLocation; CopyFromLocation)
                    {
                        ApplicationArea = All;
                        Caption = 'Copy From Location';
                        ToolTip = 'Specifies the Location to copy the keep in stock quantity from. Choose only one!';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            Location.Reset();
                            Location.SetFilter(Code, GetLocationsFromMatrix());
                            if Page.RunModal(0, Location) = Action::LookupOK then begin
                                CopyFromLocation := Location.Code;
                            end;
                        end;
                    }
                    group(CopyFromItemGroup)
                    {
                        ShowCaption = false;
                        Visible = not IsCopyAllItems;

                        field(CopyFromItem; CopyFromItem)
                        {
                            ApplicationArea = All;
                            Caption = 'Copy From Item';
                            ToolTip = 'Specifies the Item to copy the keep in stock quantity from. Choose only one!';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                Item.Reset();
                                Item.SetFilter("No.", GetItemsFromMatrix());
                                if Page.RunModal(0, Item) = Action::LookupOK then begin
                                    CopyFromItem := Item."No.";
                                end;
                            end;
                        }

                        field(CopyFromStartingDate; CopyFromStartingDate)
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
                    field(CopyToLocations; CopyToLocations)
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
        DeleteExistingKeepInStockQty: Boolean;
        IgnoreColours_P: Boolean;
        BETFNCopyKeepInStQtyTyp: Enum "BET FN Copy Keep In St Qty Typ";
        [InDataSet]
        IsCopyAllItems: Boolean;
        CopyFromLocation: Code[10];
        CopyFromItem: Code[20];
        CopyFromStartingDate: Date;
        CopyToLocations: Text;

    procedure SetMatrix(var InventoryMatrixHeader_P: Record "BET FN Inventory Matrix"; var InventoryMatrixLines_PT: Record "BET FN Inventory Matrix")
    begin
        InventoryMatrixLines_PT.Reset();
        if InventoryMatrixLines_PT.FindSet() then begin
            repeat
                TempInventoryMatrixLines.Init();
                TempInventoryMatrixLines.TransferFields(InventoryMatrixLines_PT);
                TempInventoryMatrixLines.Insert();
            until InventoryMatrixLines_PT.Next() = 0;
        end;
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
        Dialog: Dialog;
        Counter: Integer;
        CountTotal: Integer;
        CopyFromLocationLabel: Label 'Copy from location #1########', Comment = '%1';
        "CopyFromItemLabel": Label ' item #2########', Comment = '%2';
        CopyToLocationLabel: Label ' to location #3########', Comment = '%3';
        TotalLabel: Label 'Total        @4@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
        CopyKeepInStockQuantitiesQstForOneItem: Label 'Would you like to copy the keep in stock quantities from location %1 to location selection %2 for item %3?', Comment = '%1 %2 %3';
        CopyKeepInStockQuantitiesQstForAllItems: Label 'Would you like to copy the keep in stock quantities from location %1 to location selection %2 for all items?', Comment = '%1 %2';
        KeepInStockQuantitiesCopiedMsg: Label 'Keep in Stock Quantities copied successfully!', Comment = '%1';
    begin
        if IsCopyAllItems then begin
            if not Confirm(StrSubstNo(CopyKeepInStockQuantitiesQstForAllItems, CopyFromLocation, CopyToLocations)) then
                exit
        end else
            if not Confirm(StrSubstNo(CopyKeepInStockQuantitiesQstForOneItem, CopyFromLocation, CopyToLocations, CopyFromItem)) then
                exit;

        // Delete the keep in Stock qty if desired
        if DeleteExistingKeepInStockQty then begin
            BETFNKeepInStockQtiesCopyTo.Reset();
            BETFNKeepInStockQtiesCopyTo.SetRange("Location Code", CopyToLocations);
            if not IsCopyAllItems then
                BETFNKeepInStockQtiesCopyTo.SetRange("Item No.", CopyFromItem);

            if not BETFNKeepInStockQtiesCopyTo.IsEmpty() then
                BETFNKeepInStockQtiesCopyTo.DeleteAll();
        end;

        // Get all keep in stock qty records to copy from 
        BETFNKeepInStockQtiesCopyFrom.Reset();
        BETFNKeepInStockQtiesCopyFrom.SetRange("Location Code", CopyFromLocation);
        if not IsCopyAllItems then
            BETFNKeepInStockQtiesCopyFrom.SetRange("Item No.", CopyFromItem);
        if CopyFromStartingDate <> 0D then
            BETFNKeepInStockQtiesCopyFrom.SetRange("Starting Date", CopyFromStartingDate);



        if BETFNKeepInStockQtiesCopyFrom.FindSet() then begin
            Dialog.Open(CopyFromLocationLabel + CopyToLocationLabel + CopyFromItemLabel + TotalLabel);
            CountTotal := BETFNKeepInStockQtiesCopyFrom.Count();

            Dialog.Update(1, CopyFromLocation);
            Dialog.Update(2, CopyFromItem);
            repeat
                Counter := Counter + 1;
                Dialog.Update(4, Round(Counter / CountTotal * 10000, 1));

                // // find all Locations to Copy From
                Clear(Location);
                Location.SetFilter(Code, CopyToLocations);

                if Location.FindSet() then
                    repeat
                        Dialog.Update(3, Location.Code);
                        CreateKeepInStockQtyLine(BETFNKeepInStockQtiesCopyFrom, Location.Code)
                    until Location.Next() = 0;

            until BETFNKeepInStockQtiesCopyFrom.Next() = 0
        end;
    end;

    local procedure CheckFields()
    var
        ItemFieldsNotSpecifiedError: Label 'You have to specify the fields "Copy from Item" and "Copy to Item" first!';
        LocationFieldsNotSpecifiedError: Label 'You have to specify the fields "Copy from Location" and "Copy to Location" first!';
        NotAllowedForDefaultItemsErr: Label 'Not allowed for Default Items.';
    begin

        if (CopyFromLocation = '') or (CopyToLocations = '') then
            Error(LocationFieldsNotSpecifiedError);

        if not IsCopyAllItems then begin
            Item.Get(CopyFromItem);
            if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then
                Error(NotAllowedForDefaultItemsErr);

            if CopyFromItem = '' then
                Error(ItemFieldsNotSpecifiedError)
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
            BETFNKeepInStockQties.Insert(true);
        end;
        if BETFNKeepInStockQties."Keep in Stock Quantity" <> BETFNKeepInStockQtiesCopyFrom."Keep in Stock Quantity" then begin
            BETFNKeepInStockQties."Keep in Stock Quantity" := BETFNKeepInStockQtiesCopyFrom."Keep in Stock Quantity";
            BETFNKeepInStockQties.Modify();
        end;
    end;
}