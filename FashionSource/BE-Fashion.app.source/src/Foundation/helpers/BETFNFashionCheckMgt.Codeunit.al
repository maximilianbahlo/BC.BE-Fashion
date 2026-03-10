/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5079310 "BET FN Fashion Check Mgt"
{

    TableNo = "Item Journal Line";
    Access = Public;
    Permissions = tabledata "AllObjWithCaption" = r,
                      tabledata "BET FN Brand" = r,
                      tabledata "BET FN Brands Assigned" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Division" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Item Oversizes" = r,
                      tabledata "BET FN Lot Detail Line" = r,
                      tabledata "BET FN Lot Line" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "BET FN Season" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Supplier Condition" = r,
                      tabledata "Cust. Ledger Entry" = r,
                      tabledata "Customer" = r,
                      tabledata "Customer Price Group" = r,
                      tabledata "Field" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Substitution" = r,
                      tabledata "Item Tracking Code" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Payment Method" = r,
                      tabledata "Payment Terms" = r,
                      tabledata "Phys. Invt. Record Line" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Price List Line" = r,
                      tabledata "Purch. Cr. Memo Hdr." = r,
                      tabledata "Purch. Inv. Header" = r,
                      tabledata "Purch. Rcpt. Header" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Header Archive" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Reservation Entry" = r,
                      tabledata "Return Receipt Header" = r,
                      tabledata "Return Receipt Line" = r,
                      tabledata "Return Shipment Header" = r,
                      tabledata "Sales Cr.Memo Header" = r,
                      tabledata "Sales Cr.Memo Line" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Header Archive" = r,
                      tabledata "Sales Invoice Header" = r,
                      tabledata "Sales Invoice Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Sales Line Archive" = r,
                      tabledata "Sales Shipment Header" = r,
                      tabledata "Sales Shipment Line" = r,
                      tabledata "Shipment Method" = r,
                      tabledata "Shipping Agent" = r,
                      tabledata "Shipping Agent Services" = r,
                      tabledata "Ship-to Address" = r,
                      tabledata "Transfer Header" = r,
                      tabledata "Transfer Line" = r,
                      tabledata "Transfer Receipt Header" = r,
                      tabledata "Transfer Receipt Line" = r,
                      tabledata "Transfer Shipment Header" = r,
                      tabledata "Transfer Shipment Line" = r,
                      tabledata "Vendor" = r,
                      tabledata "Vendor Ledger Entry" = r,
                      tabledata "Warehouse Receipt Header" = r,
                      tabledata "Warehouse Shipment Header" = r;

    trigger OnRun()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Item: Record "Item";
        ItemVariant: Record "Item Variant";
        ItemTrackingCode: Record "Item Tracking Code";
        ItemCategory: Record "Item Category";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeFashionChecks(Rec, IsHandled);
        if IsHandled then
            exit;

        if Rec."Item Charge No." <> '' then
            exit;

        if Rec.Adjustment or (Rec."Value Entry Type" = Rec."Value Entry Type"::Rounding) then
            exit;

        CheckCompanyLocation(Rec);

        if Rec.Type = Rec.Type::" " then begin
            if not BETFNFashionSetup.Get() then
                exit;
            if BETFNFashionSetup."Division used" then
                Rec.TestField("BET FN Division");
            if BETFNFashionSetup."Main Waregroups used" then
                Rec.TestField("BET FN Main Waregroup");

            if BETFNFashionSetup."Use Item Category" then begin
                Rec.TestField("Item Category Code");
                ItemCategory.Get(Rec."Item Category Code");
            end;

            if BETFNFashionSetup."Use Item Category" then begin
                if BETFNFashionSetup."Division used" then
                    Rec.TestField("BET FN Division", ItemCategory."BET FN Division");
                if BETFNFashionSetup."Main Waregroups used" then
                    Rec.TestField("BET FN Main Waregroup", ItemCategory."BET FN Main Waregroup");
            end;

            if BETFNFashionSetup."Brands used" then
                Rec.TestField("BET FN Brand");

            if Rec."Entry Type" = Rec."Entry Type"::Purchase then begin
                Item.Get(Rec."Item No.");
                Item.TestField("BET FN Purchase Type", Rec."BET FN Purchase Type");
            end;

            if not BETFNFashionSetup."PostWithemptGen.Bus.PosGr.allo" then
                Rec.TestField("Gen. Bus. Posting Group");
            if not BETFNFashionSetup.PostWithEmptVATBusPosGrAllowed then
                if not Rec.Adjustment and
                   not (Rec."Value Entry Type" = Rec."Value Entry Type"::Rounding) then
                    Rec.TestField("BET FN VAT Bus Posting Gr Pr");

        end;

        if not BETFNFashionSetup."Use FN Item Variant" then
            exit;

        if Rec."BET FN Ident Nos Type Enum" <> Rec."BET FN Ident Nos Type Enum"::Default then begin
            IsHandled := false;
            OnBeforeTestFNFields(Rec, IsHandled);
            if not IsHandled then begin
                Rec.TestField("Variant Code");
                Rec.TestField("BET FN Colour");
                Rec.TestField("BET FN Size Run");
                Rec.TestField("BET FN Size");
                ItemVariant.Get(Rec."Item No.", Rec."Variant Code");
                Rec.TestField("BET FN Colour", ItemVariant."BET FN Colour");
                Rec.TestField("BET FN Size Run", ItemVariant."BET FN Size Run");
                Rec.TestField("BET FN Size", ItemVariant."BET FN Size");
            end;
        end else begin
            ItemVariant.Reset();
            ItemVariant.SetCurrentKey("Item No.");
            ItemVariant.SetRange("Item No.", Rec."Item No.");
            if not ItemVariant.IsEmpty() then
                Rec.TestField("Variant Code");
        end;

        case Rec."BET FN Ident Nos Type Enum" of
            Rec."BET FN Ident Nos Type Enum"::Default:
                begin
                    Rec.TestField("BET FN Colour", '');
                    Rec.TestField("BET FN Size Run", '');
                    Rec.TestField("BET FN Size", '');
                end;
            Rec."BET FN Ident Nos Type Enum"::"Single Ident":
                begin
                    Item.Get(Rec."Item No.");
                    Item.TestField("Item Tracking Code");
                    ItemTrackingCode.Get(Item."Item Tracking Code");
                    ItemTrackingCode.TestField("SN Specific Tracking");
                end;
            Rec."BET FN Ident Nos Type Enum"::"Group Ident":
                begin
                    Item.Get(Rec."Item No.");
                    Item.TestField("Item Tracking Code");
                    ItemTrackingCode.Get(Item."Item Tracking Code");
                    ItemTrackingCode.TestField("Lot Specific Tracking");
                end;
        end;

        OnAfterFashionChecks(Rec, BETFNFashionSetup);
    end;

    /// <summary>
    /// CheckDelete.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    procedure CheckDelete(RecordRef: RecordRef)
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNDivision: Record "BET FN Division";
        BETFNItemOversizes: Record "BET FN Item Oversizes";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        BETFNLotLine: Record "BET FN Lot Line";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNSupplierCondition: Record "BET FN Supplier Condition";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        ItemReference: Record "Item Reference";
        ItemSubstitution: Record "Item Substitution";
        ItemVariant: Record "Item Variant";
        PaymentMethod: Record "Payment Method";
        PaymentTerms: Record "Payment Terms";
        PriceListLine: Record "Price List Line";
        ShiptoAddress: Record "Ship-to Address";
        ShipmentMethod: Record "Shipment Method";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        Vendor: Record Vendor;
        DependentEntryFoundErr: Label 'You cannot delete %1 [%2]. \At least one dependent entry in table %3 has been found.', Comment = '%1 %2 %3';
        ErrorMessageTableCaption: Text[250];
    begin
        case true of
            RecordRef.Name() = BETFNColoursAssigned.TableName():
                if FindItemVariant(RecordRef) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemVariant.TableCaption());
            RecordRef.Name() = BETFNSizeRunsAssigned.TableName():
                begin
                    if FindItemVariant(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemVariant.TableCaption());
                    if FindItemOversize(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), BETFNItemOversizes.TableCaption());
                end;
            RecordRef.Name() = BETFNSizesAssigned.TableName():
                begin
                    if FindItemVariant(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemVariant.TableCaption());
                    if FindItemOversize(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), BETFNItemOversizes.TableCaption());
                end;
            RecordRef.Name() = ItemVariant.TableName():
                case true of
                    FindLot(RecordRef):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), BETFNLotLine.TableCaption());
                    FindSalesPrice2(RecordRef):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), PriceListLine.TableCaption());
                    FindItemReference(RecordRef):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemReference.TableCaption());
                    FindItemOversize(RecordRef):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), BETFNItemOversizes.TableCaption());
                    FindItemSubstitution(RecordRef):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemSubstitution.TableCaption());
                    FindTransactionsEx(Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))),
                    Format(RecordRef.Field(ItemVariant.FieldNo(Code))), '', '', '', '', ErrorMessageTableCaption):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);
                end;
            RecordRef.Name() = BETFNLotDetailLine.TableName():
                if FindTransactionsEx(Format(RecordRef.Field(BETFNLotDetailLine.FieldNo("Item No."))), '',
                    Format(RecordRef.Field(BETFNLotDetailLine.FieldNo("Lot Code"))), '', '', '',
                    ErrorMessageTableCaption)
                then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);
            RecordRef.Name() = BETFNDivision.TableName():
                begin
                    if FindItem(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), Item.TableCaption());
                    if FindMainWaregroup(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), BETFNMainWaregroup.TableCaption());
                    if FindItemCategory(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemCategory.TableCaption());
                end;
            RecordRef.Name() = BETFNMainWaregroup.TableName():
                begin
                    if FindItem(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), Item.TableCaption());
                    if FindItemCategory(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemCategory.TableCaption());
                end;
            RecordRef.Name() = ItemCategory.TableName():
                if FindItem(RecordRef) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), Item.TableCaption());
            RecordRef.Name() = Vendor.TableName():
                if FindItem(RecordRef) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), Item.TableCaption());
            RecordRef.Name() = BETFNBrand.TableName():
                begin
                    if FindItem(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), Item.TableCaption());
                    if FindBrandsAssigned(RecordRef) then
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), BETFNBrandsAssigned.TableCaption());
                end;
            RecordRef.Name() = BETFNSeason.TableName():
                if FindItem(RecordRef) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), Item.TableCaption());

            RecordRef.Name() = ItemReference.TableName():
                if FindTransactionsEx('', '', '', '', '', Format(RecordRef.Field(ItemReference.FieldNo("Reference No."))), ErrorMessageTableCaption) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);
            /*
                        RecordRef.Name() = BETFNEAN.TableName():
                            if FindTransactions('', '', '', '', '',
                                                Format(RecordRef.Field(BETFNEAN.FieldNo(Code))), ErrorMessageTableCaption)
                            then
                                Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);
            */
            RecordRef.Name() in [PaymentTerms.TableName(),
                                        CustomerPriceGroup.TableName(),
                                        ShipmentMethod.TableName(),
                                        PaymentMethod.TableName(),
                                        ShippingAgent.TableName(),
                                        ShippingAgentServices.TableName(),
                                        BETFNSupplierCondition.TableName(),
                                        ShiptoAddress.TableName()
                                        ]:

                if FindDocument(RecordRef, ErrorMessageTableCaption) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);
        end;
    end;

    /// <summary>
    /// FindItemVariant.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemVariant(RecordRef: RecordRef): Boolean
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Reset();
        case RecordRef.Name() of
            BETFNColoursAssigned.TableName():
                begin
                    ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                    ItemVariant.SetRange("Item No.", Format(RecordRef.Field(BETFNColoursAssigned.FieldNo("Item No."))));
                    ItemVariant.SetRange("BET FN Colour", Format(RecordRef.Field(BETFNColoursAssigned.FieldNo("Colour Code"))));
                end;
            BETFNSizeRunsAssigned.TableName():
                begin
                    ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant.SetRange("BET FN Size Run", Format(RecordRef.Field(BETFNSizeRunsAssigned.FieldNo("Size Run"))));
                    ItemVariant.SetRange("Item No.", Format(RecordRef.Field(BETFNSizeRunsAssigned.FieldNo("Item No."))));
                end;
            BETFNSizesAssigned.TableName():
                begin
                    ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant.SetRange("BET FN Size Run", Format(RecordRef.Field(BETFNSizesAssigned.FieldNo("Size Run"))));
                    ItemVariant.SetRange("BET FN Size", Format(RecordRef.Field(BETFNSizesAssigned.FieldNo(Size))));
                end;
        end;
        exit(not ItemVariant.IsEmpty());
    end;

    /// <summary>
    /// FindEAN.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns> 
    [Obsolete('#38558: replaced by FindGTIN', '26.3')]
    procedure FindEAN(RecordRef: RecordRef): Boolean
    var
#pragma warning disable AL0432    
        BETFNEAN: Record "BET FN EAN";
#pragma warning restore AL0432
        ItemVariant: Record "Item Variant";
    begin
        BETFNEAN.Reset();
        case RecordRef.Name() of
            ItemVariant.TableName():
                begin
                    BETFNEAN.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
                    BETFNEAN.SetRange("Item No.", Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))));
                    BETFNEAN.SetRange("Variant Code", Format(RecordRef.Field(ItemVariant.FieldNo(Code))));
                end;
        end;
        exit(not BETFNEAN.IsEmpty());
    end;

    procedure FindGTIN(RecordRef: RecordRef): Boolean
    var
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
    begin
        ItemReference.Reset();

        case RecordRef.Number() of
            Database::"Item Variant":
                begin
                    ItemReference.SetCurrentKey("Item No.", "Variant Code");
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Item No.", Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))));
                    ItemReference.SetRange("Variant Code", Format(RecordRef.Field(ItemVariant.FieldNo(Code))));
                end;
        end;

        exit(not ItemReference.IsEmpty());
    end;

    /// <summary>
    /// FindLot.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindLot(RecordRef: RecordRef): Boolean
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        ItemVariant: Record "Item Variant";
    begin
        BETFNLotDetailLine.Reset();
        BETFNLotDetailLine.SetRange("Item No.", Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))));
        BETFNLotDetailLine.SetRange("Variant Code", Format(RecordRef.Field(ItemVariant.FieldNo(Code))));
        exit(not BETFNLotDetailLine.IsEmpty());
    end;

    local procedure FindSalesPrice2(RecRefToFindWith: RecordRef): Boolean
    var
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Reset();
        case RecRefToFindWith.Name() of
            ItemVariant.TableName():
                begin
                    PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
                    PriceListLine.SetRange("Asset No.", Format(RecRefToFindWith.Field(ItemVariant.FieldNo("Item No."))));
                    PriceListLine.SetRange("Variant Code", Format(RecRefToFindWith.Field(ItemVariant.FieldNo(Code))));
                end;
        end;
        exit(not PriceListLine.IsEmpty());
    end;

    /// <summary>
    /// FindItemReference.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemReference(RecordRef: RecordRef): Boolean
    var
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
    begin
        ItemReference.Reset();
        case RecordRef.Name() of
            ItemVariant.TableName():
                begin
                    ItemReference.SetRange("Item No.", Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))));
                    ItemReference.SetRange("Variant Code", Format(RecordRef.Field(ItemVariant.FieldNo(Code))));
                end;
        end;
        exit(not ItemReference.IsEmpty());
    end;

    /// <summary>
    /// FindItemOversize.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemOversize(RecordRef: RecordRef): Boolean
    var
        BETFNItemOversizes: Record "BET FN Item Oversizes";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemVariant: Record "Item Variant";
    begin
        BETFNItemOversizes.Reset();
        case RecordRef.Name() of
            ItemVariant.TableName():
                begin
                    BETFNItemOversizes.SetRange("Item No.", Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))));
                    BETFNItemOversizes.SetRange("Size Run", Format(RecordRef.Field(ItemVariant.FieldNo("BET FN Size Run"))));
                    BETFNItemOversizes.SetRange(Size, Format(RecordRef.Field(ItemVariant.FieldNo("BET FN Size"))));
                end;
            BETFNSizeRunsAssigned.TableName():
                begin
                    BETFNItemOversizes.SetRange("Item No.", Format(RecordRef.Field(BETFNSizeRunsAssigned.FieldNo("Item No."))));
                    BETFNItemOversizes.SetRange("Size Run", Format(RecordRef.Field(BETFNSizeRunsAssigned.FieldNo("Size Run"))));
                end;
            BETFNSizesAssigned.TableName():
                begin
                    BETFNItemOversizes.SetRange("Size Run",
                                             Format(RecordRef.Field(BETFNSizesAssigned.FieldNo(BETFNSizesAssigned."Size Run"))));
                    BETFNItemOversizes.SetRange(Size, Format(RecordRef.Field(BETFNSizesAssigned.FieldNo(Size))));
                end;
        end;
        exit(not BETFNItemOversizes.IsEmpty());
    end;

    /// <summary>
    /// FindItemSubstitution.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemSubstitution(RecordRef: RecordRef): Boolean
    var
        ItemSubstitution: Record "Item Substitution";
        ItemVariant: Record "Item Variant";
    begin
        ItemSubstitution.Reset();
        case RecordRef.Name() of
            ItemVariant.TableName():
                begin
                    ItemSubstitution.SetRange(Type, ItemSubstitution.Type::Item);
                    ItemSubstitution.SetRange("No.", Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))));
                    ItemSubstitution.SetRange("Variant Code", Format(RecordRef.Field(ItemVariant.FieldNo(Code))));
                    if ItemSubstitution.FindFirst() then
                        exit(true);
                    ItemSubstitution.Reset();
                    ItemSubstitution.SetRange("Substitute Type", ItemSubstitution."Substitute Type"::Item);
                    ItemSubstitution.SetRange(ItemSubstitution."Substitute No.",
                      Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))));
                    ItemSubstitution.SetRange(ItemSubstitution."Substitute Variant Code",
                      Format(RecordRef.Field(ItemVariant.FieldNo(Code))));
                    if not ItemSubstitution.IsEmpty() then
                        exit(true);
                end;
        end;
    end;

    /// <summary>
    /// FindDependenciesPerName.
    /// </summary>
    /// <param name="FieldRef">FieldRef.</param>
    [Obsolete('Not used', '25.1')]
    procedure FindDependenciesPerName(FieldRef: FieldRef)
    var
        TempAllObjWithCaption: Record AllObjWithCaption temporary;
        FieldSearch: Record "Field";
        FieldToFindWith: Record "Field";
        RecRefSearch: RecordRef;
        RecRefToFindWith: RecordRef;
        ViewText: Text[250];
    begin
        RecRefToFindWith := FieldRef.Record();
        FieldToFindWith.Get(RecRefToFindWith.Number(), FieldRef.Number());

        FieldSearch.Reset();
        FieldSearch.SetRange(FieldName, FieldToFindWith.FieldName);
        if FieldSearch.FindSet() then
            repeat
                RecRefSearch.Open(FieldSearch.TableNo);
#pragma warning disable AA0217
                ViewText := CopyStr(StrSubstNo('SORTING(%1) WHERE(%2=%3)', RecRefSearch.CurrentKey(), FieldRef.Caption(),
                  FieldRef.Value()), 1, MaxStrLen(ViewText));
#pragma warning restore AA0217
                if RecRefSearch.FindFirst() then begin
                    TempAllObjWithCaption.Init();
                    TempAllObjWithCaption."Object Type" := TempAllObjWithCaption."Object Type"::Table;
                    TempAllObjWithCaption."Object ID" := RecRefSearch.Number();
                    TempAllObjWithCaption.Insert();
                end;
            until FieldSearch.Next() = 0;
    end;

    /// <summary>
    /// FindTransactions.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="VariantCode">Code[10].</param>
    /// <param name="LotCode">Code[10].</param>
    /// <param name="SerialNo">Code[20].</param>
    /// <param name="LotNo">Code[20].</param>
    /// <param name="EANCode">Code[20].</param>
    /// <param name="TableCaption">VAR Text[250].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#38558: replaced by FindTransactionsEx, switch to the new procedure immediately', '26.3')]
    procedure FindTransactions(ItemNo: Code[20]; VariantCode: Code[10]; LotCode: Code[10]; SerialNo: Code[20]; LotNo: Code[20]; EANCode: Code[20]; var TableCaption: Text[250]): Boolean
    var
        ItemJournalLine: Record "Item Journal Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        PurchaseLine: Record "Purchase Line";
        ReservationEntry: Record "Reservation Entry";
        SalesLine: Record "Sales Line";
        TransferLine: Record "Transfer Line";
        CheckReservation: Boolean;
    begin
        ItemLedgerEntry.Reset();
        SalesLine.Reset();
        PurchaseLine.Reset();
        ItemJournalLine.Reset();
        TransferLine.Reset();
        PhysInvtRecordLine.Reset();
        ReservationEntry.Reset();
        case true of
            ItemNo <> '':
                begin
                    ItemLedgerEntry.SetCurrentKey("Item No.");
                    ItemLedgerEntry.SetRange("Item No.", ItemNo);

                    SalesLine.SetCurrentKey(Type, "No.");
                    SalesLine.SetRange(Type, SalesLine.Type::Item);
                    SalesLine.SetRange("No.", ItemNo);

                    PurchaseLine.SetCurrentKey(Type, "No.");
                    PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                    PurchaseLine.SetRange("No.", ItemNo);

                    ItemJournalLine.SetCurrentKey("Item No.");
                    ItemJournalLine.SetRange("Item No.", ItemNo);

                    TransferLine.SetCurrentKey("Item No.");
                    TransferLine.SetRange("Item No.", ItemNo);

                    PhysInvtRecordLine.SetRange("Item No.", ItemNo);

                    if VariantCode <> '' then begin
                        ItemLedgerEntry.SetRange("Variant Code", VariantCode);
                        SalesLine.SetRange("Variant Code", VariantCode);
                        PurchaseLine.SetRange("Variant Code", VariantCode);
                        ItemJournalLine.SetRange("Variant Code", VariantCode);
                        TransferLine.SetRange("Variant Code", VariantCode);
                        PhysInvtRecordLine.SetRange("Variant Code", VariantCode);
                    end else
                        if LotCode <> '' then begin
                            SalesLine.SetRange("BET FN Lot Code", LotCode);
                            PurchaseLine.SetRange("BET FN Lot Code", LotCode);
                        end;
                end;
            (SerialNo <> '') and (LotNo <> ''):
                begin
                    ItemLedgerEntry.SetCurrentKey("Lot No.", "Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", LotNo);
                    ItemLedgerEntry.SetRange("Serial No.", SerialNo);

                    ItemJournalLine.SetCurrentKey("Lot No.", "Serial No.");
                    ItemJournalLine.SetRange("Lot No.", LotNo);
                    ItemJournalLine.SetRange("Serial No.", SerialNo);

                    PhysInvtRecordLine.SetCurrentKey("Serial No.");
                    PhysInvtRecordLine.SetRange("Lot No.", LotNo);
                    PhysInvtRecordLine.SetRange("Serial No.", SerialNo);

                    CheckReservation := true;
                    ReservationEntry.SetCurrentKey("Lot No.", "Serial No.");
                    ReservationEntry.SetRange("Lot No.", LotNo);
                    ReservationEntry.SetRange("Serial No.", SerialNo);
                end;
            (SerialNo = '') and (LotNo <> ''):
                begin
                    ItemLedgerEntry.SetCurrentKey("Lot No.");
                    ItemLedgerEntry.SetRange("Lot No.", LotNo);

                    ItemJournalLine.SetCurrentKey("Lot No.");
                    ItemJournalLine.SetRange("Lot No.", LotNo);

                    PhysInvtRecordLine.SetCurrentKey("Lot No.");
                    PhysInvtRecordLine.SetRange("Lot No.", LotNo);

                    CheckReservation := true;
                    ReservationEntry.SetCurrentKey("Lot No.");
                    ReservationEntry.SetRange("Lot No.", LotNo);
                end;
            EANCode <> '':
                begin
                    ItemLedgerEntry.SetRange("BET FN EAN Code", EANCode);
                    SalesLine.SetRange("BET FN EAN Code", EANCode);
                    PurchaseLine.SetRange("BET FN EAN Code", EANCode);
                    ItemJournalLine.SetRange("BET FN EAN Code", EANCode);
                    TransferLine.SetRange("BET FN EAN Code", EANCode);
                    PhysInvtRecordLine.SetRange("BET FN EAN Code", EANCode);
                end;
        end;

        case true of
            LotCode <> '':
                case true of
                    SalesLine.FindFirst():
                        begin
                            TableCaption := CopyStr(SalesLine.TableCaption(), 1, MaxStrLen(TableCaption));
                            exit(true);
                        end;
                    PurchaseLine.FindFirst():
                        begin
                            TableCaption := CopyStr(PurchaseLine.TableCaption(), 1, MaxStrLen(TableCaption));
                            exit(true);
                        end;
                end;
            ItemLedgerEntry.FindFirst():
                begin
                    TableCaption := CopyStr(ItemLedgerEntry.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            SalesLine.FindFirst():
                begin
                    TableCaption := CopyStr(SalesLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            PurchaseLine.FindFirst():
                begin
                    TableCaption := CopyStr(PurchaseLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            ItemJournalLine.FindFirst():
                begin
                    TableCaption := CopyStr(ItemJournalLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            TransferLine.FindFirst():
                begin
                    TableCaption := CopyStr(TransferLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            PhysInvtRecordLine.FindFirst():
                begin
                    TableCaption := CopyStr(PhysInvtRecordLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            CheckReservation and ReservationEntry.FindFirst():
                begin
                    TableCaption := CopyStr(ReservationEntry.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
        end;
    end;

    procedure FindTransactionsEx(ItemNo: Code[20]; VariantCode: Code[10]; LotCode: Code[10]; SerialNo: Code[20]; LotNo: Code[20]; GTINCode: Code[50]; var TableCaption: Text[250]): Boolean
    var
        ItemJournalLine: Record "Item Journal Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        PurchaseLine: Record "Purchase Line";
        ReservationEntry: Record "Reservation Entry";
        SalesLine: Record "Sales Line";
        TransferLine: Record "Transfer Line";
        CheckReservation: Boolean;
    begin
        ItemLedgerEntry.Reset();
        SalesLine.Reset();
        PurchaseLine.Reset();
        ItemJournalLine.Reset();
        TransferLine.Reset();
        PhysInvtRecordLine.Reset();
        ReservationEntry.Reset();
        case true of
            ItemNo <> '':
                begin
                    ItemLedgerEntry.SetCurrentKey("Item No.");
                    ItemLedgerEntry.SetRange("Item No.", ItemNo);

                    SalesLine.SetCurrentKey(Type, "No.");
                    SalesLine.SetRange(Type, SalesLine.Type::Item);
                    SalesLine.SetRange("No.", ItemNo);

                    PurchaseLine.SetCurrentKey(Type, "No.");
                    PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                    PurchaseLine.SetRange("No.", ItemNo);

                    ItemJournalLine.SetCurrentKey("Item No.");
                    ItemJournalLine.SetRange("Item No.", ItemNo);

                    TransferLine.SetCurrentKey("Item No.");
                    TransferLine.SetRange("Item No.", ItemNo);

                    PhysInvtRecordLine.SetRange("Item No.", ItemNo);

                    if VariantCode <> '' then begin
                        ItemLedgerEntry.SetRange("Variant Code", VariantCode);
                        SalesLine.SetRange("Variant Code", VariantCode);
                        PurchaseLine.SetRange("Variant Code", VariantCode);
                        ItemJournalLine.SetRange("Variant Code", VariantCode);
                        TransferLine.SetRange("Variant Code", VariantCode);
                        PhysInvtRecordLine.SetRange("Variant Code", VariantCode);
                    end else
                        if LotCode <> '' then begin
                            SalesLine.SetRange("BET FN Lot Code", LotCode);
                            PurchaseLine.SetRange("BET FN Lot Code", LotCode);
                        end;
                end;
            (SerialNo <> '') and (LotNo <> ''):
                begin
                    ItemLedgerEntry.SetCurrentKey("Lot No.", "Serial No.");
                    ItemLedgerEntry.SetRange("Lot No.", LotNo);
                    ItemLedgerEntry.SetRange("Serial No.", SerialNo);

                    ItemJournalLine.SetCurrentKey("Lot No.", "Serial No.");
                    ItemJournalLine.SetRange("Lot No.", LotNo);
                    ItemJournalLine.SetRange("Serial No.", SerialNo);

                    PhysInvtRecordLine.SetCurrentKey("Serial No.");
                    PhysInvtRecordLine.SetRange("Lot No.", LotNo);
                    PhysInvtRecordLine.SetRange("Serial No.", SerialNo);

                    CheckReservation := true;
                    ReservationEntry.SetCurrentKey("Lot No.", "Serial No.");
                    ReservationEntry.SetRange("Lot No.", LotNo);
                    ReservationEntry.SetRange("Serial No.", SerialNo);
                end;
            (SerialNo = '') and (LotNo <> ''):
                begin
                    ItemLedgerEntry.SetCurrentKey("Lot No.");
                    ItemLedgerEntry.SetRange("Lot No.", LotNo);

                    ItemJournalLine.SetCurrentKey("Lot No.");
                    ItemJournalLine.SetRange("Lot No.", LotNo);

                    PhysInvtRecordLine.SetCurrentKey("Lot No.");
                    PhysInvtRecordLine.SetRange("Lot No.", LotNo);

                    CheckReservation := true;
                    ReservationEntry.SetCurrentKey("Lot No.");
                    ReservationEntry.SetRange("Lot No.", LotNo);
                end;
            GTINCode <> '':
                begin
                    ItemLedgerEntry.SetRange("BET FN GTIN Code", GTINCode);
                    SalesLine.SetRange("BET FN GTIN Code", GTINCode);
                    PurchaseLine.SetRange("BET FN GTIN Code", GTINCode);
                    ItemJournalLine.SetRange("BET FN GTIN Code", GTINCode);
                    TransferLine.SetRange("BET FN GTIN Code", GTINCode);
                    PhysInvtRecordLine.SetRange("BET FN GTIN Code", GTINCode);
                end;
        end;

        case true of
            LotCode <> '':
                case true of
                    SalesLine.FindFirst():
                        begin
                            TableCaption := CopyStr(SalesLine.TableCaption(), 1, MaxStrLen(TableCaption));
                            exit(true);
                        end;
                    PurchaseLine.FindFirst():
                        begin
                            TableCaption := CopyStr(PurchaseLine.TableCaption(), 1, MaxStrLen(TableCaption));
                            exit(true);
                        end;
                end;
            ItemLedgerEntry.FindFirst():
                begin
                    TableCaption := CopyStr(ItemLedgerEntry.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            SalesLine.FindFirst():
                begin
                    TableCaption := CopyStr(SalesLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            PurchaseLine.FindFirst():
                begin
                    TableCaption := CopyStr(PurchaseLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            ItemJournalLine.FindFirst():
                begin
                    TableCaption := CopyStr(ItemJournalLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            TransferLine.FindFirst():
                begin
                    TableCaption := CopyStr(TransferLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            PhysInvtRecordLine.FindFirst():
                begin
                    TableCaption := CopyStr(PhysInvtRecordLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
            CheckReservation and ReservationEntry.FindFirst():
                begin
                    TableCaption := CopyStr(ReservationEntry.TableCaption(), 1, MaxStrLen(TableCaption));
                    exit(true);
                end;
        end;
    end;

    /// <summary>
    /// CheckModify.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    procedure CheckModify(RecordRef: RecordRef)
    var
        ItemReference: Record "Item Reference";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        ItemVariant: Record "Item Variant";
        DependentEntryFoundErr: Label 'You cannot modify %1 [%2].\At least one dependent entry in table %3 has been found.', Comment = '%1 %2 %3';
        ErrorMessageTableCaption: Text[250];
    begin
        case true of
            RecordRef.Name() = ItemVariant.TableName():
                case true of
                    FindGTIN(RecordRef):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ItemReference.TableCaption());

                    FindTransactionsEx(Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))), Format(RecordRef.Field(ItemVariant.FieldNo(Code))), '', '', '', '', ErrorMessageTableCaption):
                        Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);
                end;

            RecordRef.Name() = ItemReference.TableName():
                if FindTransactionsEx('', '', '', '', '', Format(RecordRef.Field(ItemReference.FieldNo("Reference No."))), ErrorMessageTableCaption) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);

            RecordRef.Name() = BETFNLotDetailLine.TableName():
                if FindTransactionsEx(Format(RecordRef.Field(BETFNLotDetailLine.FieldNo("Item No."))), '', Format(RecordRef.Field(BETFNLotDetailLine.FieldNo("Lot Code"))), '', '', '', ErrorMessageTableCaption) then
                    Error(DependentEntryFoundErr, RecordRef.Caption(), RecordRef.GetPosition(), ErrorMessageTableCaption);
        end;

    end;

    /// <summary>
    /// CheckEANCode.
    /// </summary>
    /// <param name="EANCode">Code[20].</param>
    /// <param name="ThrowError">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#38558: replaced by CheckGTINCode', '26.3')]
    procedure CheckEANCode(EANCode: Code[20]; ThrowError: Boolean): Boolean
    var
        EANCheckDigitErr: Label 'EAN check digit error.';
        EANMustBeThirteenDigitsErr: Label 'The EAN must be 13-digit.';
        IsHandled, Result : Boolean;
    begin
#pragma warning disable AL0432        
        OnBeforeCheckEANCode(IsHandled, Result, EANCode, ThrowError);
#pragma warning restore AL0432
        if IsHandled then
            exit(Result);

        case true of
            StrLen(EANCode) <> 13:
                begin
                    if ThrowError then
                        Error(EANMustBeThirteenDigitsErr);
                    exit(false);
                end;
            CopyStr(EANCode, 13, 1) <> Format(StrCheckSum(CopyStr(EANCode, 1, 12), '131313131313')):
                begin
                    if ThrowError then
                        Error(EANCheckDigitErr);
                    exit(false);
                end;
        end;

        exit(true);
    end;

    procedure CheckGTINCode(GTINCode: Code[50]; ThrowError: Boolean): Boolean
    var
        GTINCheckDigitErr: Label 'GTIN check digit error.';
        GTINMustBeThirteenDigitsErr: Label 'The GTIN must be 13-digit.';
        IsHandled, Result : Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckGTINCode(IsHandled, Result, GTINCode, ThrowError);

        if IsHandled then
            exit(Result);

        case true of
            StrLen(GTINCode) <> 13:
                begin
                    if ThrowError then
                        Error(GTINMustBeThirteenDigitsErr);

                    exit(false);
                end;

            CopyStr(GTINCode, 13, 1) <> Format(StrCheckSum(CopyStr(GTINCode, 1, 12), '131313131313')):
                begin
                    if ThrowError then
                        Error(GTINCheckDigitErr);

                    exit(false);
                end;
        end;

        exit(true);
    end;

    /// <summary>
    /// TestItemVariantDelete.
    /// </summary>
    /// <param name="ItemVariant">Record "Item Variant".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure TestItemVariantDelete(ItemVariant: Record "Item Variant"): Boolean
    var
        RecordRef: RecordRef;
        ErrorMessageTableCaption: Text[250];
    begin
        RecordRef.GetTable(ItemVariant);

        case true of
            FindGTIN(RecordRef):
                exit(false);
            FindLot(RecordRef):
                exit(false);
            FindSalesPrice2(RecordRef):
                exit(false);
            FindItemReference(RecordRef):
                exit(false);
            FindItemOversize(RecordRef):
                exit(false);
            FindItemSubstitution(RecordRef):
                exit(false);
            FindTransactionsEx(Format(RecordRef.Field(ItemVariant.FieldNo("Item No."))),
            Format(RecordRef.Field(ItemVariant.FieldNo(Code))), '', '', '', '', ErrorMessageTableCaption):
                exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// FindItem.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItem(RecordRef: RecordRef): Boolean
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        Vendor: Record Vendor;
    begin
        Item.Reset();
        case RecordRef.Name() of
            BETFNDivision.TableName():
                Item.SetRange("BET FN Division", Format(RecordRef.Field(BETFNDivision.FieldNo(Code))));
            BETFNMainWaregroup.TableName():
                Item.SetRange("BET FN Main Waregroup", Format(RecordRef.Field(BETFNMainWaregroup.FieldNo(Code))));
            ItemCategory.TableName():
                begin
                    Item.SetCurrentKey("Item Category Code");
                    Item.SetRange("Item Category Code", Format(RecordRef.Field(ItemCategory.FieldNo(Code))));
                end;
            Vendor.TableName():
                begin
                    Item.SetCurrentKey("Vendor No.");
                    Item.SetRange("Vendor No.", Format(RecordRef.Field(Vendor.FieldNo("No."))));
                end;
            BETFNBrand.TableName():
                Item.SetRange("BET FN Brand", Format(RecordRef.Field(BETFNBrand.FieldNo(Code))));
            BETFNSeason.TableName():
                Item.SetRange("BET FN Season", Format(RecordRef.Field(BETFNSeason.FieldNo(Code))));
        end;
        exit(not Item.IsEmpty());
    end;

    /// <summary>
    /// FindMainWaregroup.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindMainWaregroup(RecordRef: RecordRef): Boolean
    var
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
    begin
        BETFNMainWaregroup.Reset();
        case RecordRef.Name() of
            BETFNDivision.TableName():
                BETFNMainWaregroup.SetRange(Division, Format(RecordRef.Field(BETFNDivision.FieldNo(Code))));
        end;
        exit(not BETFNMainWaregroup.IsEmpty());
    end;

    /// <summary>
    /// FindItemCategory.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemCategory(RecordRef: RecordRef): Boolean
    var
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        ItemCategory: Record "Item Category";
    begin
        ItemCategory.Reset();
        case RecordRef.Name() of
            BETFNMainWaregroup.TableName():
                ItemCategory.SetRange("BET FN Main Waregroup", Format(RecordRef.Field(BETFNMainWaregroup.FieldNo(Code))));
            BETFNDivision.TableName():
                ItemCategory.SetRange("BET FN Division", Format(RecordRef.Field(BETFNDivision.FieldNo(Code))));
        end;
        exit(not ItemCategory.IsEmpty());
    end;

    /// <summary>
    /// FindBrandsAssigned.
    /// </summary>
    /// <param name="RecordRef">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindBrandsAssigned(RecordRef: RecordRef): Boolean
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
    begin
        BETFNBrandsAssigned.Reset();
        case RecordRef.Name() of
            BETFNBrand.TableName():
                begin
                    BETFNBrandsAssigned.SetCurrentKey("Brand Code");
                    BETFNBrandsAssigned.SetRange("Brand Code", Format(RecordRef.Field(BETFNBrand.FieldNo(Code))));
                end;
        end;
        exit(not BETFNBrandsAssigned.IsEmpty());
    end;

    /// <summary>
    /// CheckCompanyLocation.
    /// </summary>
    /// <param name="ItemJournalLine">Record "Item Journal Line".</param>
    procedure CheckCompanyLocation(ItemJournalLine: Record "Item Journal Line")
    var
        Location: Record Location;
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        PostingNotAllowedErr: Label 'Posting is not allowed for location %1 in company %2.', Comment = '%1 %2';
    begin
        if ItemJournalLine."Location Code" = '' then
            exit;
        Location.Get(ItemJournalLine."Location Code");
        if Location."BET FN Attached To Company" = '' then
            exit;
        if BETFNICDropShippingMgt.IsFNICDropShipping(Location.Code) then
            exit;
        if Location."BET FN Attached To Company" <> CompanyName() then
            Error(PostingNotAllowedErr, ItemJournalLine."Location Code", CompanyName());
    end;

    local procedure FindDocument(RecordRef: RecordRef; var TableCaption: Text[250]): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNSupplierCondition: Record "BET FN Supplier Condition";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        PaymentMethod: Record "Payment Method";
        PaymentTerms: Record "Payment Terms";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        PriceListLine: Record "Price List Line";
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        ReturnReceiptHeader: Record "Return Receipt Header";
        ReturnReceiptLine: Record "Return Receipt Line";
        ReturnShipmentHeader: Record "Return Shipment Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesLineArchive: Record "Sales Line Archive";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        ShiptoAddress: Record "Ship-to Address";
        ShipmentMethod: Record "Shipment Method";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        Vendor: Record Vendor;
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        ShippingAgentCode: Code[10];
        Code: Code[20];
        CustomerNo: Code[20];
        SourceNo: Code[20];
        TypeString: Text;
    begin
        Clear(TableCaption);
        Clear(Code);
        case RecordRef.Name() of
            PaymentTerms.TableName():
                begin
                    Code := Format(RecordRef.Field(PaymentTerms.FieldNo(Code)));
                    Customer.SetRange("Payment Terms Code", Code);
                    Vendor.SetRange("Payment Terms Code", Code);
                    SalesHeader.SetRange("Payment Terms Code", Code);
                    PurchaseHeader.SetRange("Payment Terms Code", Code);
                    SalesShipmentHeader.SetRange("Payment Terms Code", Code);
                    SalesInvoiceHeader.SetRange("Payment Terms Code", Code);
                    SalesCrMemoHeader.SetRange("Payment Terms Code", Code);
                    PurchRcptHeader.SetRange("Payment Terms Code", Code);
                    PurchInvHeader.SetRange("Payment Terms Code", Code);
                    PurchCrMemoHdr.SetRange("Payment Terms Code", Code);
                    PaymentMethod.SetRange("Direct Debit Pmt. Terms Code", Code);
                    SalesHeaderArchive.SetRange("Payment Terms Code", Code);
                    PurchaseHeaderArchive.SetRange("Payment Terms Code", Code);
                    ReturnReceiptHeader.SetRange("Payment Terms Code", Code);
                    ReturnShipmentHeader.SetRange("Payment Terms Code", Code);
                    WarehouseShipmentHeader.SetRange("BET FN Payment Terms Code", Code);
                    BETFNSupplierCondition.SetRange("Payment Terms Code", Code);

                    case true of
                        (not Customer.IsEmpty()):
                            TableCaption := CopyStr(Customer.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not Vendor.IsEmpty()):
                            TableCaption := CopyStr(Vendor.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesInvoiceHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesInvoiceHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesCrMemoHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesCrMemoHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchRcptHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchRcptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchInvHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchInvHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchCrMemoHdr.IsEmpty()):
                            TableCaption := CopyStr(PurchCrMemoHdr.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PaymentMethod.IsEmpty()):
                            TableCaption := CopyStr(PaymentMethod.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(ReturnReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(ReturnShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not WarehouseShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(WarehouseShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not BETFNSupplierCondition.IsEmpty()):
                            TableCaption := CopyStr(BETFNSupplierCondition.TableCaption(), 1, MaxStrLen(TableCaption));
                    end;
                end;
            CustomerPriceGroup.TableName():
                begin
                    Code := Format(RecordRef.Field(CustomerPriceGroup.FieldNo(Code)));
                    Customer.SetRange("Customer Price Group", Code);
                    SalesHeader.SetRange("Customer Price Group", Code);
                    SalesLine.SetRange("Customer Price Group", Code);
                    SalesShipmentHeader.SetRange("Customer Price Group", Code);
                    SalesShipmentLine.SetRange("Customer Price Group", Code);
                    SalesInvoiceHeader.SetRange("Customer Price Group", Code);
                    SalesInvoiceLine.SetRange("Customer Price Group", Code);
                    SalesCrMemoHeader.SetRange("Customer Price Group", Code);
                    SalesCrMemoLine.SetRange("Customer Price Group", Code);
                    SalesHeaderArchive.SetRange("Price Group Code", Code);
                    SalesLineArchive.SetRange("Price Group Code", Code);
                    ReturnReceiptHeader.SetRange("Customer Price Group", Code);
                    ReturnReceiptLine.SetRange("Customer Price Group", Code);
                    BETFNFashionSetup.SetRange("Retail Price Group", Code);

                    PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
                    PriceListLine.SetRange("Source No.", Code);

                    case true of
                        (not Customer.IsEmpty()):
                            TableCaption := CopyStr(Customer.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesLine.IsEmpty()):
                            TableCaption := CopyStr(SalesLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesShipmentLine.IsEmpty()):
                            TableCaption := CopyStr(SalesShipmentLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesInvoiceHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesInvoiceHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesInvoiceLine.IsEmpty()):
                            TableCaption := CopyStr(SalesInvoiceLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesCrMemoHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesCrMemoHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesCrMemoLine.IsEmpty()):
                            TableCaption := CopyStr(SalesCrMemoLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesLineArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesLineArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(ReturnReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnReceiptLine.IsEmpty()):
                            TableCaption := CopyStr(ReturnReceiptLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not BETFNFashionSetup.IsEmpty()):
                            TableCaption := CopyStr(BETFNFashionSetup.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PriceListLine.IsEmpty()):
                            TableCaption := CopyStr(PriceListLine.TableCaption(), 1, MaxStrLen(TableCaption));
                    end;
                end;
            ShipmentMethod.TableName():
                begin
                    Code := Format(RecordRef.Field(ShipmentMethod.FieldNo(Code)));
                    Customer.SetRange("Shipment Method Code", Code);
                    Vendor.SetRange("Shipment Method Code", Code);
                    SalesHeader.SetRange("Shipment Method Code", Code);
                    PurchaseHeader.SetRange("Shipment Method Code", Code);
                    SalesShipmentHeader.SetRange("Shipment Method Code", Code);
                    SalesInvoiceHeader.SetRange("Shipment Method Code", Code);
                    SalesCrMemoHeader.SetRange("Shipment Method Code", Code);
                    PurchRcptHeader.SetRange("Shipment Method Code", Code);
                    PurchInvHeader.SetRange("Shipment Method Code", Code);
                    PurchCrMemoHdr.SetRange("Shipment Method Code", Code);
                    ShiptoAddress.SetRange("Shipment Method Code", Code);
                    SalesHeaderArchive.SetRange("Shipment Method Code", Code);
                    PurchaseHeaderArchive.SetRange("Shipment Method Code", Code);
                    TransferHeader.SetRange("Shipment Method Code", Code);
                    TransferReceiptHeader.SetRange("Shipment Method Code", Code);
                    TransferShipmentHeader.SetRange("Shipment Method Code", Code);
                    ReturnShipmentHeader.SetRange("Shipment Method Code", Code);
                    ReturnReceiptHeader.SetRange("Shipment Method Code", Code);
                    WarehouseShipmentHeader.SetRange("Shipment Method Code", Code);
                    BETFNSupplierCondition.SetRange("Shipment Method Code", Code);

                    case true of
                        (not Customer.IsEmpty()):
                            TableCaption := CopyStr(Customer.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not Vendor.IsEmpty()):
                            TableCaption := CopyStr(Vendor.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesInvoiceHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesInvoiceHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesCrMemoHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesCrMemoHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchRcptHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchRcptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchInvHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchInvHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchCrMemoHdr.IsEmpty()):
                            TableCaption := CopyStr(PurchCrMemoHdr.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ShiptoAddress.IsEmpty()):
                            TableCaption := CopyStr(ShiptoAddress.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(ReturnShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(ReturnReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not WarehouseShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(WarehouseShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not BETFNSupplierCondition.IsEmpty()):
                            TableCaption := CopyStr(BETFNSupplierCondition.TableCaption(), 1, MaxStrLen(TableCaption));
                    end;
                end;
            PaymentMethod.TableName():
                begin
                    Code := Format(RecordRef.Field(PaymentMethod.FieldNo(Code)));
                    Customer.SetRange("Payment Method Code", Code);
                    CustLedgerEntry.SetRange("Payment Method Code", Code);
                    Vendor.SetRange("Payment Method Code", Code);
                    VendorLedgerEntry.SetRange("Payment Method Code", Code);
                    SalesHeader.SetRange("Payment Method Code", Code);
                    PurchaseHeader.SetRange("Payment Method Code", Code);
                    SalesShipmentHeader.SetRange("Payment Method Code", Code);
                    SalesInvoiceHeader.SetRange("Payment Method Code", Code);
                    SalesCrMemoHeader.SetRange("Payment Method Code", Code);
                    PurchRcptHeader.SetRange("Payment Method Code", Code);
                    PurchInvHeader.SetRange("Payment Method Code", Code);
                    PurchCrMemoHdr.SetRange("Payment Method Code", Code);
                    SalesHeaderArchive.SetRange("Payment Method Code", Code);
                    PurchaseHeaderArchive.SetRange("Payment Method Code", Code);
                    ReturnShipmentHeader.SetRange("Payment Method Code", Code);
                    ReturnReceiptHeader.SetRange("Payment Method Code", Code);

                    case true of
                        (not Customer.IsEmpty()):
                            TableCaption := CopyStr(Customer.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not CustLedgerEntry.IsEmpty()):
                            TableCaption := CopyStr(CustLedgerEntry.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not Vendor.IsEmpty()):
                            TableCaption := CopyStr(Vendor.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not VendorLedgerEntry.IsEmpty()):
                            TableCaption := CopyStr(VendorLedgerEntry.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesInvoiceHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesInvoiceHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesCrMemoHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesCrMemoHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchRcptHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchRcptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchInvHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchInvHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchCrMemoHdr.IsEmpty()):
                            TableCaption := CopyStr(PurchCrMemoHdr.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(ReturnShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ReturnReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(ReturnReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                    end;
                end;
            ShippingAgent.TableName():
                begin
                    Code := Format(RecordRef.Field(ShippingAgent.FieldNo(Code)));
                    Customer.SetRange("Shipping Agent Code", Code);
                    Vendor.SetRange("Shipping Agent Code", Code);
                    SalesHeader.SetRange("Shipping Agent Code", Code);
                    SalesLine.SetRange("Shipping Agent Code", Code);
                    PurchaseHeader.SetRange("BET FN Shipping Agent Code", Code);
                    SalesShipmentHeader.SetRange("Shipping Agent Code", Code);
                    SalesInvoiceHeader.SetRange("Shipping Agent Code", Code);
                    PurchRcptHeader.SetRange("BET FN Shipping Agent Code", Code);
                    ShiptoAddress.SetRange("Shipping Agent Code", Code);
                    SalesHeaderArchive.SetRange("Shipping Agent Code", Code);
                    SalesLineArchive.SetRange("Shipping Agent Code", Code);
                    PurchaseHeaderArchive.SetRange("BET FN Shipping Agent Code", Code);
                    TransferHeader.SetRange("Shipping Agent Code", Code);
                    TransferLine.SetRange("Shipping Agent Code", Code);
                    TransferReceiptHeader.SetRange("Shipping Agent Code", Code);
                    TransferReceiptLine.SetRange("Shipping Agent Code", Code);
                    TransferShipmentHeader.SetRange("Shipping Agent Code", Code);
                    TransferShipmentLine.SetRange("Shipping Agent Code", Code);
                    ShippingAgentServices.SetRange("Shipping Agent Code", Code);
                    WarehouseReceiptHeader.SetRange("BET FN Shipping Agent Code", Code);
                    WarehouseShipmentHeader.SetRange("Shipping Agent Code", Code);
                    PostedWhseShipmentHeader.SetRange("Shipping Agent Code", Code);

                    case true of
                        (not Customer.IsEmpty()):
                            TableCaption := CopyStr(Customer.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not Vendor.IsEmpty()):
                            TableCaption := CopyStr(Vendor.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesLine.IsEmpty()):
                            TableCaption := CopyStr(SalesLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesInvoiceHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesInvoiceHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchRcptHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchRcptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ShiptoAddress.IsEmpty()):
                            TableCaption := CopyStr(ShiptoAddress.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesLineArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesLineArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferLine.IsEmpty()):
                            TableCaption := CopyStr(TransferLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferReceiptLine.IsEmpty()):
                            TableCaption := CopyStr(TransferReceiptLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferShipmentLine.IsEmpty()):
                            TableCaption := CopyStr(TransferShipmentLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ShippingAgentServices.IsEmpty()):
                            TableCaption := CopyStr(ShippingAgentServices.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not WarehouseReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(WarehouseReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not WarehouseShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(WarehouseShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PostedWhseShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(PostedWhseShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                    end;
                end;
            ShippingAgentServices.TableName():
                begin
                    ShippingAgentCode := Format(RecordRef.Field(ShippingAgentServices.FieldNo("Shipping Agent Code")));
                    Code := Format(RecordRef.Field(ShippingAgentServices.FieldNo(Code)));
                    Customer.SetRange("Shipping Agent Code", ShippingAgentCode);
                    Customer.SetRange("Shipping Agent Service Code", Code);
                    SalesHeader.SetRange("Shipping Agent Code", ShippingAgentCode);
                    SalesHeader.SetRange("Shipping Agent Service Code", Code);
                    SalesLine.SetRange("Shipping Agent Code", ShippingAgentCode);
                    SalesLine.SetRange("Shipping Agent Service Code", Code);
                    PurchaseHeader.SetRange("BET FN Shipping Agent Code", ShippingAgentCode);
                    PurchaseHeader.SetRange("BET FN Shipping Agt Serv Code", Code);
                    SalesShipmentHeader.SetRange("Shipping Agent Code", ShippingAgentCode);
                    SalesShipmentHeader.SetRange("Shipping Agent Service Code", Code);
                    PurchRcptHeader.SetRange("BET FN Shipping Agent Code", ShippingAgentCode);
                    PurchRcptHeader.SetRange("BET FN Shipping Agt Serv Code", Code);
                    ShiptoAddress.SetRange("Shipping Agent Code", ShippingAgentCode);
                    ShiptoAddress.SetRange("Shipping Agent Service Code", Code);
                    SalesHeaderArchive.SetRange("Shipping Agent Code", ShippingAgentCode);
                    SalesHeaderArchive.SetRange("Shipping Agent Service Code", Code);
                    SalesLineArchive.SetRange("Shipping Agent Code", ShippingAgentCode);
                    SalesLineArchive.SetRange("Shipping Agent Service Code", Code);
                    PurchaseHeaderArchive.SetRange("BET FN Shipping Agent Code", ShippingAgentCode);
                    PurchaseHeaderArchive.SetRange("BET FN Shipping Agt Serv Code", Code);
                    TransferHeader.SetRange("Shipping Agent Code", ShippingAgentCode);
                    TransferHeader.SetRange("Shipping Agent Service Code", Code);
                    TransferLine.SetRange("Shipping Agent Code", ShippingAgentCode);
                    TransferLine.SetRange("Shipping Agent Service Code", Code);
                    TransferReceiptHeader.SetRange("Shipping Agent Code", ShippingAgentCode);
                    TransferReceiptHeader.SetRange("Shipping Agent Service Code", Code);
                    TransferReceiptLine.SetRange("Shipping Agent Code", ShippingAgentCode);
                    TransferReceiptLine.SetRange("Shipping Agent Service Code", Code);
                    TransferShipmentHeader.SetRange("Shipping Agent Code", ShippingAgentCode);
                    TransferShipmentHeader.SetRange("Shipping Agent Service Code", Code);
                    TransferShipmentLine.SetRange("Shipping Agent Code", ShippingAgentCode);
                    TransferShipmentLine.SetRange("Shipping Agent Service Code", Code);
                    WarehouseShipmentHeader.SetRange("Shipping Agent Code", ShippingAgentCode);
                    WarehouseShipmentHeader.SetRange("Shipping Agent Service Code", Code);
                    PostedWhseShipmentHeader.SetRange("Shipping Agent Code", ShippingAgentCode);
                    PostedWhseShipmentHeader.SetRange("Shipping Agent Service Code", Code);

                    case true of
                        (not Customer.IsEmpty()):
                            TableCaption := CopyStr(Customer.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesLine.IsEmpty()):
                            TableCaption := CopyStr(SalesLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchRcptHeader.IsEmpty()):
                            TableCaption := CopyStr(PurchRcptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not ShiptoAddress.IsEmpty()):
                            TableCaption := CopyStr(ShiptoAddress.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not SalesLineArchive.IsEmpty()):
                            TableCaption := CopyStr(SalesLineArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PurchaseHeaderArchive.IsEmpty()):
                            TableCaption := CopyStr(PurchaseHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferLine.IsEmpty()):
                            TableCaption := CopyStr(TransferLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferReceiptHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferReceiptLine.IsEmpty()):
                            TableCaption := CopyStr(TransferReceiptLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(TransferShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not TransferShipmentLine.IsEmpty()):
                            TableCaption := CopyStr(TransferShipmentLine.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not WarehouseShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(WarehouseShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not PostedWhseShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(PostedWhseShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                    end;
                end;
            BETFNSupplierCondition.TableName():
                begin
                    TypeString := Format(RecordRef.Field(BETFNSupplierCondition.FieldNo(Type)), 1, '<Number>');
                    SourceNo := Format(RecordRef.Field(BETFNSupplierCondition.FieldNo("Source No.")));
                    Code := Format(RecordRef.Field(BETFNSupplierCondition.FieldNo(Code)));

                    case TypeString of
                        '0':
                            begin //Vendor
                                Vendor.SetRange("No.", SourceNo);
                                Vendor.SetRange("BET FN Def Condition", Code);
                                PurchaseHeader.SetRange("Buy-from Vendor No.", SourceNo);
                                PurchaseHeader.SetRange("BET FN Supplier Condition", Code);
                                PurchRcptHeader.SetRange("Buy-from Vendor No.", SourceNo);
                                PurchRcptHeader.SetRange("BET FN Supplier Condition", Code);
                                PurchInvHeader.SetRange("Buy-from Vendor No.", SourceNo);
                                PurchInvHeader.SetRange("BET FN Supplier Condition", Code);
                                PurchCrMemoHdr.SetRange("Buy-from Vendor No.", SourceNo);
                                PurchCrMemoHdr.SetRange("BET FN Supplier Condition", Code);
                                PurchaseHeaderArchive.SetRange("Buy-from Vendor No.", SourceNo);
                                PurchaseHeaderArchive.SetRange("BET FN Supplier Condition", Code);
                                ReturnShipmentHeader.SetRange("Buy-from Vendor No.", SourceNo);
                                ReturnShipmentHeader.SetRange("BET FN Supplier Condition", Code);
                                case true of
                                    (not Vendor.IsEmpty()):
                                        TableCaption := CopyStr(Vendor.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not PurchaseHeader.IsEmpty()):
                                        TableCaption := CopyStr(PurchaseHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not PurchRcptHeader.IsEmpty()):
                                        TableCaption := CopyStr(PurchRcptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not PurchInvHeader.IsEmpty()):
                                        TableCaption := CopyStr(PurchInvHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not PurchCrMemoHdr.IsEmpty()):
                                        TableCaption := CopyStr(PurchCrMemoHdr.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not PurchaseHeaderArchive.IsEmpty()):
                                        TableCaption := CopyStr(PurchaseHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not ReturnShipmentHeader.IsEmpty()):
                                        TableCaption := CopyStr(ReturnShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                end;
                            end;
                        '1':
                            begin //Customer
                                Customer.SetRange("No.", SourceNo);
                                Customer.SetRange("BET FN Def Condition", Code);
                                SalesHeader.SetRange("Sell-to Customer No.", SourceNo);
                                SalesHeader.SetRange("BET FN Supplier Condition", Code);
                                SalesShipmentHeader.SetRange("Sell-to Customer No.", SourceNo);
                                SalesShipmentHeader.SetRange("BET FN Supplier Condition", Code);
                                SalesInvoiceHeader.SetRange("Sell-to Customer No.", SourceNo);
                                SalesInvoiceHeader.SetRange("BET FN Supplier Condition", Code);
                                SalesCrMemoHeader.SetRange("Sell-to Customer No.", SourceNo);
                                SalesCrMemoHeader.SetRange("BET FN Supplier Condition", Code);
                                SalesHeaderArchive.SetRange("Sell-to Customer No.", SourceNo);
                                SalesHeaderArchive.SetRange("BET FN Supplier Condition", Code);
                                ReturnReceiptHeader.SetRange("Sell-to Customer No.", SourceNo);
                                ReturnReceiptHeader.SetRange("BET FN Supplier Condition", Code);
                                case true of
                                    (not Customer.IsEmpty()):
                                        TableCaption := CopyStr(Customer.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not SalesHeader.IsEmpty()):
                                        TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not SalesShipmentHeader.IsEmpty()):
                                        TableCaption := CopyStr(SalesShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not SalesInvoiceHeader.IsEmpty()):
                                        TableCaption := CopyStr(SalesInvoiceHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not SalesCrMemoHeader.IsEmpty()):
                                        TableCaption := CopyStr(SalesCrMemoHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not SalesHeaderArchive.IsEmpty()):
                                        TableCaption := CopyStr(SalesHeaderArchive.TableCaption(), 1, MaxStrLen(TableCaption));
                                    (not ReturnReceiptHeader.IsEmpty()):
                                        TableCaption := CopyStr(ReturnReceiptHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                                end;
                            end;
                    end;
                end;
            ShiptoAddress.TableName():
                begin
                    CustomerNo := Format(RecordRef.Field(ShiptoAddress.FieldNo("Customer No.")));
                    Code := Format(RecordRef.Field(ShiptoAddress.FieldNo(Code)));

                    SalesHeader.SetRange("Sell-to Customer No.", CustomerNo);
                    SalesHeader.SetRange("Ship-to Code", Code);

                    WarehouseShipmentHeader.SetRange("BET FN Destination Type", WarehouseShipmentHeader."BET FN Destination Type"::Customer);
                    WarehouseShipmentHeader.SetRange("BET FN Destination No", CustomerNo);
                    WarehouseShipmentHeader.SetRange("BET FN Ship To Code", Code);

                    case true of
                        (not SalesHeader.IsEmpty()):
                            TableCaption := CopyStr(SalesHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                        (not WarehouseShipmentHeader.IsEmpty()):
                            TableCaption := CopyStr(WarehouseShipmentHeader.TableCaption(), 1, MaxStrLen(TableCaption));
                    end;
                end;
        end;

        exit(TableCaption <> '');
    end;

    /// <summary>
    /// Returns field visibility of item category field, depending on Fashion Setup.
    /// </summary>
    /// <param name="PageID">Page ID of the page, which calls this function</param>
    /// <returns>true, if "Item Category used" is set in Fashion Setup, false if not.</returns>
    internal procedure GetItemCategoryFieldVisibility(PageID: Integer): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        IsHandled: Boolean;
    begin
        OnBeforeGetItemCategoryFieldVisibility(PageID, IsHandled);
        if IsHandled then
            exit;

        BETFNFashionSetup.Get();
        exit(BETFNFashionSetup."Use Item Category");
    end;

    local procedure CheckIsTestSystem(var IsTestSystem: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        EnvironmentInformation: Codeunit "Environment Information";
    begin
        IsTestSystem := false;

        // cloud
        if EnvironmentInformation.IsSandbox() then
            IsTestSystem := true;

        // onprem:
        if BETFNFashionSetup.Get() and BETFNFashionSetup."Test Database" then
            IsTestSystem := true;
    end;

    /// <summary>
    /// Returns field visibility of division field, depending on Fashion Setup.
    /// </summary>
    /// <param name="PageID">Page ID of the page, which calls this function</param>
    /// <returns>true, if "Division used" is set in Fashion Setup, false if not.</returns>
    procedure GetDivisionFieldVisibility(PageID: Integer): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        IsHandled: Boolean;
    begin
        OnBeforeGetDivisionFieldVisibility(PageID, IsHandled);
        if IsHandled then
            exit;

        BETFNFashionSetup.Get();
        exit(BETFNFashionSetup."Division used");
    end;

    /// <summary>
    /// Returns field visibility of main waregroup field, depending on Fashion Setup.
    /// </summary>
    /// <param name="PageID">Page ID of the page, which calls this function</param>
    /// <returns>true, if "Main Waregroup used" is set in Fashion Setup, false if not.</returns>
    procedure GetMainWaregroupFieldVisibility(PageID: Integer): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        IsHandled: Boolean;
    begin
        OnBeforeGetMainWaregroupFieldVisibility(PageID, IsHandled);
        if IsHandled then
            exit;

        BETFNFashionSetup.Get();
        exit(BETFNFashionSetup."Main Waregroups used");
    end;

    procedure GetLotVisibility(PageID: Integer): Boolean
    var
        FashionSetup: Record "BET FN Fashion Setup";
        IsHandled: Boolean;
    begin
        OnBeforeGetLotVisibility(PageID, IsHandled);
        if IsHandled then
            exit;

        FashionSetup.Get();
        exit(FashionSetup."Show Lot Fields in Documents");
    end;

    internal procedure ShowSystemMessage()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        IsHandled, ShowMessage, IsTestSystem : Boolean;
        MessageTxt: Text;
        TestSystemMsg: Label 'Testsystem';
        LiveSystemMsg: Label 'Livesystem';
    begin
        IsHandled := false;
        OnBeforeShowSystemMessage(IsHandled);
        if IsHandled then
            exit;

        ShowMessage := false;
        MessageTxt := '';

        if not BETFNFashionSetup.Get() then
            exit;

        if BETFNFashionSetup."Show Startup Message" = BETFNFashionSetup."Show Startup Message"::None then
            exit;

        // which system?
        CheckIsTestSystem(IsTestSystem);

        // which text?
        if IsTestSystem then
            MessageTxt := TestSystemMsg
        else
            MessageTxt := LiveSystemMsg;

        // whether to show message
        case BETFNFashionSetup."Show Startup Message" of
            BETFNFashionSetup."Show Startup Message"::None:
                exit;

            BETFNFashionSetup."Show Startup Message"::test:
                ShowMessage := IsTestSystem;

            BETFNFashionSetup."Show Startup Message"::live:
                ShowMessage := (not IsTestSystem);

            BETFNFashionSetup."Show Startup Message"::all:
                ShowMessage := true;
        end;

        OnBeforeShowMessage(ShowMessage, MessageTxt);

        if ShowMessage and (MessageTxt <> '') then
            Message(MessageTxt);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFashionChecks(ItemJournalLine: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFashionChecks(ItemJournalLine: Record "Item Journal Line"; BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetItemCategoryFieldVisibility(PageID: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDivisionFieldVisibility(PageID: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetMainWaregroupFieldVisibility(PageID: Integer; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#38558: replaced by OnBeforeCheckGTINCode. Switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEANCode(var IsHandled: Boolean; var Result: Boolean; EANCode_P: Code[20]; ThrowError_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckGTINCode(var IsHandled: Boolean; var Result: Boolean; GTINCode: Code[50]; ThrowError: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeShowSystemMessage(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeShowMessage(var ShowMessage: Boolean; var MessageTxt: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestFNFields(ItemJournalLine: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetLotVisibility(PageID: Integer; var IsHandled: Boolean)
    begin
    end;
}

