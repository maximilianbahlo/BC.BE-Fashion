/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5079310 "BET FN Fashion Check Mgt"
{
    // BEDAV MTH 25.04.13 - Anp. Fkt. FindLot - auch "0"-Werte erlauben
    // BEDAV USC 25.06.14 - in Fkt. CkeckDelete Tabellen-Captions für Fehlermeldung korrigiert
    // BEDAV FN BSF 09.07.2015 - keine Artikelbuchung zugelassen wenn Lagerort nicht zu aktuellem Mandanten gehört
    // BEDAV THK 29.01.16 - Ticket 600: Löschung von EANs überprüfen
    // BEDAV THK 11.02.16 - Ticket 582: Erweiterung Stammdatentabellen vor dem Löschen auf Verwendung überprüfen
    // BEDAV SF 16.02.16 -  Ticket 576: In fkt. FindDocument Ship-to Address hinzugefügt
    // BEDAV SF 18.03.16 - Prüfung Geschäftsbuchungsgruppe
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell
    // BEDAV USC 19.01.17 - Fkt. FindLot an neues Lot-Datenmodell angepasst (#824)
    // beterna USC 21.06.17 - in Fkt. FindDocument Filter korrigiert auf "Shipping Agent Service Code" (#920)
    // beterna DAN 17.10.17 #1011 Div. Tests für Einstellungen der Artikelverfolgung ausgeschaltet
    // beterne DAN 08.11.17 #1015 Test auf zug. Debitor bzw. Kreditor erweitert für Löschen Supplier Condition
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    TableNo = "Item Journal Line";

    trigger OnRun()
    var
        ItemVariant_LT: Record "Item Variant";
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

        // Lagerort muss Mandant zugeordnet sein
        CheckCompanyLocation(Rec); // BEDAV FN BSF 09.07.2015

        if Rec.Type = Rec.Type::" " then begin
            // Warenhierarchie
            FashSetup_GT.Get();
            if FashSetup_GT."Division used" then
                Rec.TestField("BET FN Division");
            if FashSetup_GT."Main Waregroups used" then
                Rec.TestField("BET FN Main Waregroup");

            if FashSetup_GT."Use Item Category" then begin
                Rec.TestField("Item Category Code");
                ItemCat_GT.Get(Rec."Item Category Code");
            end;

            if FashSetup_GT."Use Item Category" then begin
                if FashSetup_GT."Division used" then
                    Rec.TestField("BET FN Division", ItemCat_GT."BET FN Division");
                if FashSetup_GT."Main Waregroups used" then
                    Rec.TestField("BET FN Main Waregroup", ItemCat_GT."BET FN Main Waregroup");
            end;

            // Marken
            if FashSetup_GT."Brands used" then
                Rec.TestField("BET FN Brand");

            // Einkaufsart Normal/Kommissionsware
            if Rec."Entry Type" = Rec."Entry Type"::Purchase then begin
                Item_GT.Get(Rec."Item No.");
                Item_GT.TestField("BET FN Purchase Type", Rec."BET FN Purchase Type");
            end;

            // Buchungsgruppen
            //BEDAV SF 18.03.16...
            if not FashSetup_GT."PostWithemptGen.Bus.PosGr.allo" then
                Rec.TestField("Gen. Bus. Posting Group");
            //...BEDAV SF 18.03.16
            if not FashSetup_GT.PostWithEmptVATBusPosGrAllowed then
                if not Rec.Adjustment and
                   not (Rec."Value Entry Type" = Rec."Value Entry Type"::Rounding) then
                    Rec.TestField("BET FN VAT Bus Posting Gr Pr");

        end;

        // Exit bei Buchung ohne FN Artikelvariante
        if not FashSetup_GT."Use FN Item Variant" then
            exit;

        if Rec."BET FN Identification Nos Type" <> Rec."BET FN Identification Nos Type"::Default then begin
            Rec.TestField("Variant Code");
            Rec.TestField("BET FN Colour");
            Rec.TestField("BET FN Size Run");
            Rec.TestField("BET FN Size");
            ItemVar_GT.Get(Rec."Item No.", Rec."Variant Code");
            Rec.TestField("BET FN Colour", ItemVar_GT."BET FN Colour");
            Rec.TestField("BET FN Size Run", ItemVar_GT."BET FN Size Run");
            Rec.TestField("BET FN Size", ItemVar_GT."BET FN Size");
        end else begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.");
            ItemVariant_LT.SetRange("Item No.", Rec."Item No.");
            if not ItemVariant_LT.IsEmpty() then
                Rec.TestField("Variant Code");
        end;

        case Rec."BET FN Identification Nos Type" of
            Rec."BET FN Identification Nos Type"::Default:
                begin
                    Rec.TestField("BET FN Colour", '');
                    Rec.TestField("BET FN Size Run", '');
                    Rec.TestField("BET FN Size", '');
                end;
            Rec."BET FN Identification Nos Type"::"Single Ident":
                begin
                    Item_GT.Get(Rec."Item No.");
                    Item_GT.TestField("Item Tracking Code");
                    ItemTrackCode_GT.Get(Item_GT."Item Tracking Code");
                    ItemTrackCode_GT.TestField("SN Specific Tracking");
                    // beterna DAN 28.09.17..
                    //      ItemTrackCode_GT.TestField("SN Info. Inbound Must Exist");
                    //      ItemTrackCode_GT.TestField("SN Info. Outbound Must Exist");
                    //      ItemTrackCode_GT.TestField("SN Warehouse Tracking");
                    //      ItemTrackCode_GT.TestField("SN Purchase Inbound Tracking");
                    //      ItemTrackCode_GT.TestField("SN Purchase Outbound Tracking");
                    //      ItemTrackCode_GT.TestField("SN Pos. Adjmt. Inb. Tracking");
                    //      ItemTrackCode_GT.TestField("SN Pos. Adjmt. Outb. Tracking");
                    //      ItemTrackCode_GT.TestField("SN Neg. Adjmt. Inb. Tracking");
                    //      ItemTrackCode_GT.TestField("SN Neg. Adjmt. Outb. Tracking");
                    //      ItemTrackCode_GT.TestField("SN Transfer Tracking");
                    //      ItemTrackCode_GT.TestField("SN Manuf. Inbound Tracking");
                    //      ItemTrackCode_GT.TestField("SN Manuf. Outbound Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Specific Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Info. Inbound Must Exist",false);
                    //      ItemTrackCode_GT.TestField("Lot Info. Outbound Must Exist",false);
                    //      ItemTrackCode_GT.TestField("Lot Warehouse Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Purchase Inbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Purchase Outbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Sales Inbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Sales Outbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Pos. Adjmt. Inb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Pos. Adjmt. Outb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Neg. Adjmt. Inb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Neg. Adjmt. Outb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Transfer Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Manuf. Inbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Manuf. Outbound Tracking",false);
                    // ..beterna DAN 28.09.17
                end;
            Rec."BET FN Identification Nos Type"::"Group Ident":
                begin
                    Item_GT.Get(Rec."Item No.");
                    Item_GT.TestField("Item Tracking Code");
                    ItemTrackCode_GT.Get(Item_GT."Item Tracking Code");
                    // beterna DAN 28.09.17..
                    ItemTrackCode_GT.TestField("Lot Specific Tracking");
                    //      ItemTrackCode_GT.TestField("SN Specific Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Info. Inbound Must Exist",false);
                    //      ItemTrackCode_GT.TestField("SN Info. Outbound Must Exist",false);
                    //      ItemTrackCode_GT.TestField("SN Warehouse Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Purchase Inbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Purchase Outbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Pos. Adjmt. Inb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Pos. Adjmt. Outb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Neg. Adjmt. Inb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Neg. Adjmt. Outb. Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Transfer Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Manuf. Inbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("SN Manuf. Outbound Tracking",false);
                    //      ItemTrackCode_GT.TestField("Lot Specific Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Info. Inbound Must Exist");
                    //      ItemTrackCode_GT.TestField("Lot Info. Outbound Must Exist");
                    //      ItemTrackCode_GT.TestField("Lot Warehouse Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Purchase Inbound Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Purchase Outbound Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Sales Inbound Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Sales Outbound Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Pos. Adjmt. Inb. Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Pos. Adjmt. Outb. Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Neg. Adjmt. Inb. Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Neg. Adjmt. Outb. Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Transfer Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Manuf. Inbound Tracking");
                    //      ItemTrackCode_GT.TestField("Lot Manuf. Outbound Tracking");
                    // ..beterna DAN 28.09.17
                end;
        // "Ident Numbers Type"::EAN:
        //     begin

        //     end;            
        end;

        OnAfterFashionChecks(Rec, FashSetup_GT);
    end;

    var
        FashSetup_GT: Record "BET FN Fashion Setup";
        Item_GT: Record Item;
        ItemCat_GT: Record "Item Category";
        ItemTrackCode_GT: Record "Item Tracking Code";
        ItemVar_GT: Record "Item Variant";

    /// <summary>
    /// CheckDelete.
    /// </summary>
    /// <param name="RecRefToDelete_PTR">RecordRef.</param>
    procedure CheckDelete(RecRefToDelete_PTR: RecordRef)
    var
        Brand_LT: Record "BET FN Brand";
        BrandsAssigned_LT: Record "BET FN Brands Assigned";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Division_LT: Record "BET FN Division";
        EAN_LT: Record "BET FN EAN";
        ItemOversize_LT: Record "BET FN Item Oversizes";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        LotLine_LT: Record "BET FN Lot Line";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Season_LT: Record "BET FN Season";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        SupplierCondition_LT: Record "BET FN Supplier Condition";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        ItemReference_LT: Record "Item Reference";
        ItemSubstitution_LT: Record "Item Substitution";
        ItemVariant_LT: Record "Item Variant";
        PaymentMethod_LT: Record "Payment Method";
        PaymentTerms_LT: Record "Payment Terms";
        PriceListLine_LT: Record "Price List Line";
        ShiptoAddress_LT: Record "Ship-to Address";
        ShipmentMethod_LT: Record "Shipment Method";
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        Vendor_LT: Record Vendor;
        DependentEntryFoundErr: Label 'You cannot delete %1 [%2]. \At least one dependent entry in table %3 has been found.', Comment = '%1 %2 %3';
        ErrorMessageTableCaption_L: Text[250];
    begin
        case true of
            RecRefToDelete_PTR.Name() = ColoursAssigned_LT.TableName():
                if FindItemVariant(RecRefToDelete_PTR) then
                    Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemVariant_LT.TableCaption());
            RecRefToDelete_PTR.Name() = SizeRunsAssigned_LT.TableName():
                begin
                    if FindItemVariant(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemVariant_LT.TableCaption());
                    if FindItemOversize(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemOversize_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = SizesAssigned_LT.TableName():
                begin
                    if FindItemVariant(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemVariant_LT.TableCaption());
                    if FindItemOversize(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemOversize_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = ItemVariant_LT.TableName():
                case true of
                    FindEAN(RecRefToDelete_PTR):
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), EAN_LT.TableCaption());
                    FindLot(RecRefToDelete_PTR):
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), LotLine_LT.TableCaption());
                    FindSalesPrice2(RecRefToDelete_PTR): // V16
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), PriceListLine_LT.TableCaption());
                    FindItemReference(RecRefToDelete_PTR):
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemReference_LT.TableCaption());
                    FindItemOversize(RecRefToDelete_PTR):
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemOversize_LT.TableCaption());
                    FindItemSubstitution(RecRefToDelete_PTR):
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemSubstitution_LT.TableCaption());
                    FindTransactions(Format(RecRefToDelete_PTR.Field(ItemVariant_LT.FieldNo("Item No."))),
                    Format(RecRefToDelete_PTR.Field(ItemVariant_LT.FieldNo(Code))), '', '', '', '', ErrorMessageTableCaption_L):
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ErrorMessageTableCaption_L);
                end;
            // BEDAV THK 14.04.16...
            RecRefToDelete_PTR.Name() = LotDetailLine_LT.TableName():
                if FindTransactions(Format(RecRefToDelete_PTR.Field(LotDetailLine_LT.FieldNo("Item No."))), '',
                    Format(RecRefToDelete_PTR.Field(LotDetailLine_LT.FieldNo("Lot Code"))), '', '', '',
                    ErrorMessageTableCaption_L)
                then
                    Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ErrorMessageTableCaption_L);
            /*
            RecRefToDelete_PTR.Name() = LotLine_LT.TableName() : begin
              if FindTransactions(Format(RecRefToDelete_PTR.Field(LotLine_LT.FieldNo("Item No."))),'',
                 Format(RecRefToDelete_PTR.Field(LotLine_LT.FieldNo("Lot Code"))),'','','',
                 ErrorMessageTableCaption_L)
              then
                Error(Text001_L,RecRefToDelete_PTR.Caption(),RecRefToDelete_PTR.GetPosition(),ErrorMessageTableCaption_L);
            end;
            */
            // ...BEDAV THK 14.04.16
            RecRefToDelete_PTR.Name() = Division_LT.TableName():
                begin
                    if FindItem(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
                    if FindMainWaregroup(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), MainWaregroup_LT.TableCaption());
                    if FindItemCategory(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemCategory_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = MainWaregroup_LT.TableName():
                begin
                    if FindItem(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
                    if FindItemCategory(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemCategory_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = ItemCategory_LT.TableName():
                if FindItem(RecRefToDelete_PTR) then
                    Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
            RecRefToDelete_PTR.Name() = Vendor_LT.TableName():
                if FindItem(RecRefToDelete_PTR) then
                    Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
            RecRefToDelete_PTR.Name() = Brand_LT.TableName():
                begin
                    if FindItem(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
                    if FindBrandsAssigned(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), BrandsAssigned_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = Season_LT.TableName():
                if FindItem(RecRefToDelete_PTR) then
                    Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
            // BEDAV THK 29.01.16...
            RecRefToDelete_PTR.Name() = EAN_LT.TableName():
                if FindTransactions('', '', '', '', '',
                                    Format(RecRefToDelete_PTR.Field(EAN_LT.FieldNo(Code))), ErrorMessageTableCaption_L)
                then
                    Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ErrorMessageTableCaption_L);
            // ...BEDAV THK 29.01.16

            // BEDAV THK 11.02.16...
            RecRefToDelete_PTR.Name() in [PaymentTerms_LT.TableName(),
                                        CustomerPriceGroup_LT.TableName(),
                                        ShipmentMethod_LT.TableName(),
                                        PaymentMethod_LT.TableName(),
                                        ShippingAgent_LT.TableName(),
                                        ShippingAgentServices_LT.TableName(),
                                        SupplierCondition_LT.TableName(),
                                        ShiptoAddress_LT.TableName() //BEDAV SF 16.02.16
                                        ]:

                if FindDocument(RecRefToDelete_PTR, ErrorMessageTableCaption_L) then
                    Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ErrorMessageTableCaption_L);
        // ...BEDAV THK 11.02.16
        end;
    end;

    /// <summary>
    /// FindItemVariant.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemVariant(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemVariant_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            ColoursAssigned_LT.TableName():
                begin
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                    ItemVariant_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(ColoursAssigned_LT.FieldNo("Item No."))));
                    ItemVariant_LT.SetRange("BET FN Colour", Format(RecRefToFindWith_PTR.Field(ColoursAssigned_LT.FieldNo("Colour Code"))));
                end;
            SizeRunsAssigned_LT.TableName():
                begin
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant_LT.SetRange("BET FN Size Run", Format(RecRefToFindWith_PTR.Field(SizeRunsAssigned_LT.FieldNo("Size Run"))));
                    ItemVariant_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(SizeRunsAssigned_LT.FieldNo("Item No."))));
                end;
            SizesAssigned_LT.TableName():
                begin
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant_LT.SetRange("BET FN Size Run", Format(RecRefToFindWith_PTR.Field(SizesAssigned_LT.FieldNo("Size Run"))));
                    ItemVariant_LT.SetRange("BET FN Size", Format(RecRefToFindWith_PTR.Field(SizesAssigned_LT.FieldNo(Size))));
                end;
        end;
        exit(not ItemVariant_LT.IsEmpty());
    end;

    /// <summary>
    /// FindEAN.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindEAN(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        EAN_LT: Record "BET FN EAN";
        ItemVariant_LT: Record "Item Variant";
    begin
        EAN_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            ItemVariant_LT.TableName():
                begin
                    EAN_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
                    EAN_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
                    EAN_LT.SetRange("Variant Code", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo(Code))));
                end;
        end;
        exit(not EAN_LT.IsEmpty());
    end;

    /// <summary>
    /// FindLot.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindLot(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        ItemVariant_LT: Record "Item Variant";
    begin
        // BEDAV USC 19.01.17 Anpassung an neues Lot-Datenmodell (#824)
        LotDetailLine_LT.Reset();
        LotDetailLine_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
        LotDetailLine_LT.SetRange("Variant Code", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo(Code))));
        exit(not LotDetailLine_LT.IsEmpty());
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
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemReference(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemReference_LT: Record "Item Reference";
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemReference_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            ItemVariant_LT.TableName():
                begin
                    ItemReference_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
                    ItemReference_LT.SetRange("Variant Code", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo(Code))));
                end;
        end;
        exit(not ItemReference_LT.IsEmpty());
    end;

    /// <summary>
    /// FindItemOversize.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemOversize(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemOversize_LT: Record "BET FN Item Oversizes";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemOversize_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            ItemVariant_LT.TableName():
                begin
                    ItemOversize_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
                    ItemOversize_LT.SetRange("Size Run", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("BET FN Size Run"))));
                    ItemOversize_LT.SetRange(Size, Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("BET FN Size"))));
                end;
            SizeRunsAssigned_LT.TableName():
                begin
                    ItemOversize_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(SizeRunsAssigned_LT.FieldNo("Item No."))));
                    ItemOversize_LT.SetRange("Size Run", Format(RecRefToFindWith_PTR.Field(SizeRunsAssigned_LT.FieldNo("Size Run"))));
                end;
            SizesAssigned_LT.TableName():
                begin
                    ItemOversize_LT.SetRange("Size Run",
                                             Format(RecRefToFindWith_PTR.Field(SizesAssigned_LT.FieldNo(SizesAssigned_LT."Size Run"))));
                    ItemOversize_LT.SetRange(Size, Format(RecRefToFindWith_PTR.Field(SizesAssigned_LT.FieldNo(Size))));
                end;
        end;
        exit(not ItemOversize_LT.IsEmpty());
    end;

    /// <summary>
    /// FindItemSubstitution.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemSubstitution(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemSubstitution_LT: Record "Item Substitution";
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemSubstitution_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            ItemVariant_LT.TableName():
                begin
                    ItemSubstitution_LT.SetRange(Type, ItemSubstitution_LT.Type::Item);
                    ItemSubstitution_LT.SetRange("No.", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
                    ItemSubstitution_LT.SetRange("Variant Code", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo(Code))));
                    if ItemSubstitution_LT.FindFirst() then
                        exit(true);
                    ItemSubstitution_LT.Reset();
                    ItemSubstitution_LT.SetRange("Substitute Type", ItemSubstitution_LT."Substitute Type"::Item);
                    ItemSubstitution_LT.SetRange(ItemSubstitution_LT."Substitute No.",
                      Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
                    ItemSubstitution_LT.SetRange(ItemSubstitution_LT."Substitute Variant Code",
                      Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo(Code))));
                    if not ItemSubstitution_LT.IsEmpty() then
                        exit(true);
                end;
        end;
    end;

    /// <summary>
    /// FindDependenciesPerName.
    /// </summary>
    /// <param name="FieldRefToFindWith_P">FieldRef.</param>
    [Obsolete('Not used', '25.1')]
    procedure FindDependenciesPerName(FieldRefToFindWith_P: FieldRef)
    var
        TempObject_LT: Record AllObjWithCaption temporary;
        FieldSearch_LT: Record "Field";
        FieldToFindWith_LT: Record "Field";
        RecRefSearch_L: RecordRef;
        RecRefToFindWith_L: RecordRef;
        ViewText_L: Text[250];
    begin
        // not use

        RecRefToFindWith_L := FieldRefToFindWith_P.Record();
        FieldToFindWith_LT.Get(RecRefToFindWith_L.Number(), FieldRefToFindWith_P.Number());

        FieldSearch_LT.Reset();
        FieldSearch_LT.SetRange(FieldName, FieldToFindWith_LT.FieldName);
        if FieldSearch_LT.FindSet() then
            repeat
                RecRefSearch_L.Open(FieldSearch_LT.TableNo);
#pragma warning disable AA0217
                ViewText_L := CopyStr(StrSubstNo('SORTING(%1) WHERE(%2=%3)', RecRefSearch_L.CurrentKey(), FieldRefToFindWith_P.Caption(),
                  FieldRefToFindWith_P.Value()), 1, MaxStrLen(ViewText_L));
#pragma warning restore AA0217
                if RecRefSearch_L.FindFirst() then begin
                    TempObject_LT.Init();
                    TempObject_LT."Object Type" := TempObject_LT."Object Type"::Table;
                    TempObject_LT."Object ID" := RecRefSearch_L.Number();
                    TempObject_LT.Insert();
                end;
            until FieldSearch_LT.Next() = 0;
    end;

    /// <summary>
    /// FindTransactions.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="LotCode_P">Code[10].</param>
    /// <param name="SerialNo_P">Code[20].</param>
    /// <param name="LotNo_P">Code[20].</param>
    /// <param name="EANCode_P">Code[20].</param>
    /// <param name="TableCaption_P">VAR Text[250].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindTransactions(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LotCode_P: Code[10]; SerialNo_P: Code[20]; LotNo_P: Code[20]; EANCode_P: Code[20]; var TableCaption_P: Text[250]): Boolean
    var
        ItemJnlLine_LT: Record "Item Journal Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        PhysInvRecLine_LT: Record "Phys. Invt. Record Line";
        PurchLine_LT: Record "Purchase Line";
        ReservEntry_LT: Record "Reservation Entry";
        SalesLine_LT: Record "Sales Line";
        TransferLine_LT: Record "Transfer Line";
        CheckReservation_L: Boolean;
    begin
        ItemLedgerEntry_LT.Reset();
        SalesLine_LT.Reset();
        PurchLine_LT.Reset();
        ItemJnlLine_LT.Reset();
        TransferLine_LT.Reset();
        PhysInvRecLine_LT.Reset();
        ReservEntry_LT.Reset();
        case true of
            ItemNo_P <> '':
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Item No.");
                    ItemLedgerEntry_LT.SetRange("Item No.", ItemNo_P);

                    SalesLine_LT.SetCurrentKey(Type, "No.");
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetRange("No.", ItemNo_P);

                    PurchLine_LT.SetCurrentKey(Type, "No.");
                    PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                    PurchLine_LT.SetRange("No.", ItemNo_P);

                    ItemJnlLine_LT.SetCurrentKey("Item No.");
                    ItemJnlLine_LT.SetRange("Item No.", ItemNo_P);

                    TransferLine_LT.SetCurrentKey("Item No.");
                    TransferLine_LT.SetRange("Item No.", ItemNo_P);

                    PhysInvRecLine_LT.SetRange("Item No.", ItemNo_P);

                    if VariantCode_P <> '' then begin
                        ItemLedgerEntry_LT.SetRange("Variant Code", VariantCode_P);
                        SalesLine_LT.SetRange("Variant Code", VariantCode_P);
                        PurchLine_LT.SetRange("Variant Code", VariantCode_P);
                        ItemJnlLine_LT.SetRange("Variant Code", VariantCode_P);
                        TransferLine_LT.SetRange("Variant Code", VariantCode_P);
                        PhysInvRecLine_LT.SetRange("Variant Code", VariantCode_P);
                    end else
                        if LotCode_P <> '' then begin
                            SalesLine_LT.SetRange("BET FN Lot Code", LotCode_P);
                            PurchLine_LT.SetRange("BET FN Lot Code", LotCode_P);
                        end;
                end;
            (SerialNo_P <> '') and (LotNo_P <> ''):
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Lot No.", "Serial No.");
                    ItemLedgerEntry_LT.SetRange("Lot No.", LotNo_P);
                    ItemLedgerEntry_LT.SetRange("Serial No.", SerialNo_P);

                    ItemJnlLine_LT.SetCurrentKey("Lot No.", "Serial No.");
                    ItemJnlLine_LT.SetRange("Lot No.", LotNo_P);
                    ItemJnlLine_LT.SetRange("Serial No.", SerialNo_P);

                    PhysInvRecLine_LT.SetCurrentKey("Serial No.");
                    PhysInvRecLine_LT.SetRange("Lot No.", LotNo_P);
                    PhysInvRecLine_LT.SetRange("Serial No.", SerialNo_P);

                    CheckReservation_L := true;
                    ReservEntry_LT.SetCurrentKey("Lot No.", "Serial No.");
                    ReservEntry_LT.SetRange("Lot No.", LotNo_P);
                    ReservEntry_LT.SetRange("Serial No.", SerialNo_P);
                end;
            (SerialNo_P = '') and (LotNo_P <> ''):
                begin
                    ItemLedgerEntry_LT.SetCurrentKey("Lot No.");
                    ItemLedgerEntry_LT.SetRange("Lot No.", LotNo_P);

                    ItemJnlLine_LT.SetCurrentKey("Lot No.");
                    ItemJnlLine_LT.SetRange("Lot No.", LotNo_P);

                    PhysInvRecLine_LT.SetCurrentKey("Lot No.");
                    PhysInvRecLine_LT.SetRange("Lot No.", LotNo_P);

                    CheckReservation_L := true;
                    ReservEntry_LT.SetCurrentKey("Lot No.");
                    ReservEntry_LT.SetRange("Lot No.", LotNo_P);
                end;
            EANCode_P <> '':
                begin
                    ItemLedgerEntry_LT.SetRange("BET FN EAN Code", EANCode_P);
                    SalesLine_LT.SetRange("BET FN EAN Code", EANCode_P);
                    PurchLine_LT.SetRange("BET FN EAN Code", EANCode_P);
                    ItemJnlLine_LT.SetRange("BET FN EAN Code", EANCode_P);
                    // BEDAV THK 29.01.16...
                    TransferLine_LT.SetRange("BET FN EAN Code", EANCode_P);
                    PhysInvRecLine_LT.SetRange("BET FN EAN Code", EANCode_P);
                    // ...BEDAV THK 29.01.16
                end;
        end;

        case true of
            LotCode_P <> '':
                // Check T37 and T39 only
                case true of
                    SalesLine_LT.FindFirst():
                        begin
                            TableCaption_P := CopyStr(SalesLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                            exit(true);
                        end;
                    PurchLine_LT.FindFirst():
                        begin
                            TableCaption_P := CopyStr(PurchLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                            exit(true);
                        end;
                end;
            ItemLedgerEntry_LT.FindFirst():
                begin
                    TableCaption_P := CopyStr(ItemLedgerEntry_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    exit(true);
                end;
            SalesLine_LT.FindFirst():
                begin
                    TableCaption_P := CopyStr(SalesLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    exit(true);
                end;
            PurchLine_LT.FindFirst():
                begin
                    TableCaption_P := CopyStr(PurchLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    exit(true);
                end;
            ItemJnlLine_LT.FindFirst():
                begin
                    TableCaption_P := CopyStr(ItemJnlLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    exit(true);
                end;
            TransferLine_LT.FindFirst():
                begin
                    TableCaption_P := CopyStr(TransferLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    exit(true);
                end;
            PhysInvRecLine_LT.FindFirst():
                begin
                    TableCaption_P := CopyStr(PhysInvRecLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    exit(true);
                end;
            CheckReservation_L and ReservEntry_LT.FindFirst():
                begin
                    TableCaption_P := CopyStr(ReservEntry_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    exit(true);
                end;
        end;
    end;

    /// <summary>
    /// CheckModify.
    /// </summary>
    /// <param name="RecRefToModify_PTR">RecordRef.</param>
    procedure CheckModify(RecRefToModify_PTR: RecordRef)
    var
        EAN_LT: Record "BET FN EAN";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        ItemVariant_LT: Record "Item Variant";
        DependentEntryFoundErr: Label 'You cannot modify %1 [%2].\At least one dependent entry in table %3 has been found.', Comment = '%1 %2 %3';
        ErrorMessageTableCaption_L: Text[250];
    begin
        case true of
            RecRefToModify_PTR.Name() = ItemVariant_LT.TableName():
                case true of
                    FindEAN(RecRefToModify_PTR):
                        Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), EAN_LT.TableCaption());
                    FindTransactions(Format(RecRefToModify_PTR.Field(ItemVariant_LT.FieldNo("Item No."))),
                    Format(RecRefToModify_PTR.Field(ItemVariant_LT.FieldNo(Code))), '', '', '', '', ErrorMessageTableCaption_L):
                        Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), ErrorMessageTableCaption_L);
                end;
            RecRefToModify_PTR.Name() = EAN_LT.TableName():
                if FindTransactions('', '', '', '', '', Format(RecRefToModify_PTR.Field(EAN_LT.FieldNo(Code))),
                    ErrorMessageTableCaption_L)
                then
                    Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), ErrorMessageTableCaption_L);
            // BEDAV THK 14.04.16...
            RecRefToModify_PTR.Name() = LotDetailLine_LT.TableName():
                if FindTransactions(Format(RecRefToModify_PTR.Field(LotDetailLine_LT.FieldNo("Item No."))), '',
                    Format(RecRefToModify_PTR.Field(LotDetailLine_LT.FieldNo("Lot Code"))), '', '', '',
                    ErrorMessageTableCaption_L)
                then
                    Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), ErrorMessageTableCaption_L);
        /*
        RecRefToModify_PTR.Name() = LotLine_LT.TableName() : begin
          if FindTransactions(Format(RecRefToModify_PTR.Field(LotLine_LT.FieldNo("Item No."))),'',
             Format(RecRefToModify_PTR.Field(LotLine_LT.FieldNo("Lot Code"))),'','','',
             ErrorMessageTableCaption_L)
          then
            Error(Text001_L,RecRefToModify_PTR.CAPTION,RecRefToModify_PTR.GetPosition(),ErrorMessageTableCaption_L);
        end;
        */
        // ...BEDAV THK 14.04.16
        end;

    end;

    /// <summary>
    /// CheckEANCode.
    /// </summary>
    /// <param name="EANCode_P">Code[20].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckEANCode(EANCode_P: Code[20]; ThrowError_P: Boolean): Boolean
    var
        EANCheckDigitErr: Label 'EAN check digit error.';
        EANMustBeThirteenDigitsErr: Label 'The EAN must be 13-digit.';
        IsHandled, Result : Boolean;
    begin
        OnBeforeCheckEANCode(IsHandled, Result, EANCode_P, ThrowError_P);
        if IsHandled then
            exit(Result);

        case true of
            StrLen(EANCode_P) <> 13:
                begin
                    if ThrowError_P then
                        Error(EANMustBeThirteenDigitsErr);
                    exit(false);
                end;
            CopyStr(EANCode_P, 13, 1) <> Format(StrCheckSum(CopyStr(EANCode_P, 1, 12), '131313131313')):
                begin
                    if ThrowError_P then
                        Error(EANCheckDigitErr);
                    exit(false);
                end;
        end;

        exit(true);
    end;

    /// <summary>
    /// TestItemVariantDelete.
    /// </summary>
    /// <param name="ItemVariant_PT">Record "Item Variant".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure TestItemVariantDelete(ItemVariant_PT: Record "Item Variant"): Boolean
    var
        RecRefToDelete_LTR: RecordRef;
        ErrorMessageTableCaption_L: Text[250];
    begin
        RecRefToDelete_LTR.GetTable(ItemVariant_PT);

        case true of
            FindEAN(RecRefToDelete_LTR):
                exit(false);
            FindLot(RecRefToDelete_LTR):
                exit(false);
            FindSalesPrice2(RecRefToDelete_LTR):
                exit(false);
            FindItemReference(RecRefToDelete_LTR):
                exit(false);
            FindItemOversize(RecRefToDelete_LTR):
                exit(false);
            FindItemSubstitution(RecRefToDelete_LTR):
                exit(false);
            FindTransactions(Format(RecRefToDelete_LTR.Field(ItemVariant_PT.FieldNo("Item No."))),
            Format(RecRefToDelete_LTR.Field(ItemVariant_PT.FieldNo(Code))), '', '', '', '', ErrorMessageTableCaption_L):
                exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// FindItem.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItem(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        Brand_LT: Record "BET FN Brand";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Season_LT: Record "BET FN Season";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Vendor_LT: Record Vendor;
    begin
        Item_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            Division_LT.TableName():
                Item_LT.SetRange("BET FN Division", Format(RecRefToFindWith_PTR.Field(Division_LT.FieldNo(Code))));
            MainWaregroup_LT.TableName():
                Item_LT.SetRange("BET FN Main Waregroup", Format(RecRefToFindWith_PTR.Field(MainWaregroup_LT.FieldNo(Code))));
            ItemCategory_LT.TableName():
                begin
                    Item_LT.SetCurrentKey("Item Category Code");
                    Item_LT.SetRange("Item Category Code", Format(RecRefToFindWith_PTR.Field(ItemCategory_LT.FieldNo(Code))));
                end;
            Vendor_LT.TableName():
                begin
                    Item_LT.SetCurrentKey("Vendor No.");
                    Item_LT.SetRange("Vendor No.", Format(RecRefToFindWith_PTR.Field(Vendor_LT.FieldNo("No."))));
                end;
            Brand_LT.TableName():
                Item_LT.SetRange("BET FN Brand", Format(RecRefToFindWith_PTR.Field(Brand_LT.FieldNo(Code))));
            Season_LT.TableName():
                Item_LT.SetRange("BET FN Season", Format(RecRefToFindWith_PTR.Field(Season_LT.FieldNo(Code))));
        end;
        exit(not Item_LT.IsEmpty());
    end;

    /// <summary>
    /// FindMainWaregroup.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindMainWaregroup(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
    begin
        MainWaregroup_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            Division_LT.TableName():
                MainWaregroup_LT.SetRange(Division, Format(RecRefToFindWith_PTR.Field(Division_LT.FieldNo(Code))));
        end;
        exit(not MainWaregroup_LT.IsEmpty());
    end;

    /// <summary>
    /// FindItemCategory.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindItemCategory(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        ItemCategory_LT: Record "Item Category";
    begin
        ItemCategory_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            MainWaregroup_LT.TableName():
                ItemCategory_LT.SetRange("BET FN Main Waregroup", Format(RecRefToFindWith_PTR.Field(MainWaregroup_LT.FieldNo(Code))));
            Division_LT.TableName():
                ItemCategory_LT.SetRange("BET FN Division", Format(RecRefToFindWith_PTR.Field(Division_LT.FieldNo(Code))));
        end;
        exit(not ItemCategory_LT.IsEmpty());
    end;

    /// <summary>
    /// FindBrandsAssigned.
    /// </summary>
    /// <param name="RecRefToFindWith_PTR">RecordRef.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindBrandsAssigned(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        Brand_LT: Record "BET FN Brand";
        BrandsAssigned_LT: Record "BET FN Brands Assigned";
    begin
        BrandsAssigned_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            Brand_LT.TableName():
                begin
                    BrandsAssigned_LT.SetCurrentKey("Brand Code");
                    BrandsAssigned_LT.SetRange("Brand Code", Format(RecRefToFindWith_PTR.Field(Brand_LT.FieldNo(Code))));
                end;
        end;
        exit(not BrandsAssigned_LT.IsEmpty());
    end;

    /// <summary>
    /// CheckCompanyLocation.
    /// </summary>
    /// <param name="ItemJournalLine_PT">Record "Item Journal Line".</param>
    procedure CheckCompanyLocation(ItemJournalLine_PT: Record "Item Journal Line")
    var
        Location_LT: Record Location;
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        PostingNotAllowedErr: Label 'Posting is not allowed for location %1 in company %2.', Comment = '%1 %2';
    begin
        // BEDAV FN BSF 09.07.2015 ...
        if ItemJournalLine_PT."Location Code" = '' then
            exit;
        Location_LT.Get(ItemJournalLine_PT."Location Code");
        if Location_LT."BET FN Attached To Company" = '' then
            exit;
        if BETFNICDropShippingMgt.IsFNICDropShipping(Location_LT.Code) then
            exit;
        if Location_LT."BET FN Attached To Company" <> CompanyName() then
            Error(PostingNotAllowedErr, ItemJournalLine_PT."Location Code", CompanyName());
        // ... BEDAV FN BSF 09.07.2015
    end;

    local procedure FindDocument(RecRefToFindWith_PTR: RecordRef; var TableCaption_P: Text[250]): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SupplierCondition_LT: Record "BET FN Supplier Condition";
        CustLedgerEntry_LT: Record "Cust. Ledger Entry";
        Customer_LT: Record Customer;
        CustomerPriceGroup_LT: Record "Customer Price Group";
        PaymentMethod_LT: Record "Payment Method";
        PaymentTerms_LT: Record "Payment Terms";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PriceListLine_LT: Record "Price List Line";
        PurchCrMemoHdr_LT: Record "Purch. Cr. Memo Hdr.";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        SalesLineArchive_LT: Record "Sales Line Archive";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        ShiptoAddress_LT: Record "Ship-to Address";
        ShipmentMethod_LT: Record "Shipment Method";
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        Vendor_LT: Record Vendor;
        VendorLedgerEntry_LT: Record "Vendor Ledger Entry";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ShippingAgentCode_L: Code[10];
        Code_L: Code[20];
        CustomerNo_L: Code[20];
        SourceNo_L: Code[20];
        TypeString_L: Text;
    begin
        // BEDAV THK 11.02.16
        Clear(TableCaption_P);
        Clear(Code_L);
        case RecRefToFindWith_PTR.Name() of
            PaymentTerms_LT.TableName():
                begin
                    Code_L := Format(RecRefToFindWith_PTR.Field(PaymentTerms_LT.FieldNo(Code)));
                    Customer_LT.SetRange("Payment Terms Code", Code_L);
                    Vendor_LT.SetRange("Payment Terms Code", Code_L);
                    SalesHeader_LT.SetRange("Payment Terms Code", Code_L);
                    PurchaseHeader_LT.SetRange("Payment Terms Code", Code_L);
                    SalesShipmentHeader_LT.SetRange("Payment Terms Code", Code_L);
                    SalesInvoiceHeader_LT.SetRange("Payment Terms Code", Code_L);
                    SalesCrMemoHeader_LT.SetRange("Payment Terms Code", Code_L);
                    PurchRcptHeader_LT.SetRange("Payment Terms Code", Code_L);
                    PurchInvHeader_LT.SetRange("Payment Terms Code", Code_L);
                    PurchCrMemoHdr_LT.SetRange("Payment Terms Code", Code_L);
                    PaymentMethod_LT.SetRange("Direct Debit Pmt. Terms Code", Code_L);
                    SalesHeaderArchive_LT.SetRange("Payment Terms Code", Code_L);
                    PurchaseHeaderArchive_LT.SetRange("Payment Terms Code", Code_L);
                    ReturnReceiptHeader_LT.SetRange("Payment Terms Code", Code_L);
                    ReturnShipmentHeader_LT.SetRange("Payment Terms Code", Code_L);
                    WarehouseShipmentHeader_LT.SetRange("BET FN Payment Terms Code", Code_L);
                    SupplierCondition_LT.SetRange("Payment Terms Code", Code_L);

                    case true of
                        (not Customer_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Customer_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Vendor_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesInvoiceHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesCrMemoHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchRcptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchInvHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchInvHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchCrMemoHdr_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchCrMemoHdr_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PaymentMethod_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PaymentMethod_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(WarehouseShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SupplierCondition_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SupplierCondition_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    end;
                end;

            CustomerPriceGroup_LT.TableName():
                begin
                    Code_L := Format(RecRefToFindWith_PTR.Field(CustomerPriceGroup_LT.FieldNo(Code)));
                    Customer_LT.SetRange("Customer Price Group", Code_L);
                    SalesHeader_LT.SetRange("Customer Price Group", Code_L);
                    SalesLine_LT.SetRange("Customer Price Group", Code_L);
                    SalesShipmentHeader_LT.SetRange("Customer Price Group", Code_L);
                    SalesShipmentLine_LT.SetRange("Customer Price Group", Code_L);
                    SalesInvoiceHeader_LT.SetRange("Customer Price Group", Code_L);
                    SalesInvoiceLine_LT.SetRange("Customer Price Group", Code_L);
                    SalesCrMemoHeader_LT.SetRange("Customer Price Group", Code_L);
                    SalesCrMemoLine_LT.SetRange("Customer Price Group", Code_L);
                    SalesHeaderArchive_LT.SetRange("Price Group Code", Code_L);
                    SalesLineArchive_LT.SetRange("Price Group Code", Code_L);
                    ReturnReceiptHeader_LT.SetRange("Customer Price Group", Code_L);
                    ReturnReceiptLine_LT.SetRange("Customer Price Group", Code_L);
                    FashionSetup_LT.SetRange("Retail Price Group", Code_L);

                    PriceListLine_LT.SetRange("Source Type", PriceListLine_LT."Source Type"::"Customer Price Group");
                    PriceListLine_LT.SetRange("Source No.", Code_L);

                    case true of
                        (not Customer_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Customer_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesShipmentLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesShipmentLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesInvoiceHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesInvoiceLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesInvoiceLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesCrMemoHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesCrMemoLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesCrMemoLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesLineArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesLineArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnReceiptLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnReceiptLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not FashionSetup_LT.IsEmpty()):
                            TableCaption_P := CopyStr(FashionSetup_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PriceListLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PriceListLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    end;
                end;

            ShipmentMethod_LT.TableName():
                begin
                    Code_L := Format(RecRefToFindWith_PTR.Field(ShipmentMethod_LT.FieldNo(Code)));
                    Customer_LT.SetRange("Shipment Method Code", Code_L);
                    Vendor_LT.SetRange("Shipment Method Code", Code_L);
                    SalesHeader_LT.SetRange("Shipment Method Code", Code_L);
                    PurchaseHeader_LT.SetRange("Shipment Method Code", Code_L);
                    SalesShipmentHeader_LT.SetRange("Shipment Method Code", Code_L);
                    SalesInvoiceHeader_LT.SetRange("Shipment Method Code", Code_L);
                    SalesCrMemoHeader_LT.SetRange("Shipment Method Code", Code_L);
                    PurchRcptHeader_LT.SetRange("Shipment Method Code", Code_L);
                    PurchInvHeader_LT.SetRange("Shipment Method Code", Code_L);
                    PurchCrMemoHdr_LT.SetRange("Shipment Method Code", Code_L);
                    ShiptoAddress_LT.SetRange("Shipment Method Code", Code_L);
                    SalesHeaderArchive_LT.SetRange("Shipment Method Code", Code_L);
                    PurchaseHeaderArchive_LT.SetRange("Shipment Method Code", Code_L);
                    TransferHeader_LT.SetRange("Shipment Method Code", Code_L);
                    TransferReceiptHeader_LT.SetRange("Shipment Method Code", Code_L);
                    TransferShipmentHeader_LT.SetRange("Shipment Method Code", Code_L);
                    ReturnShipmentHeader_LT.SetRange("Shipment Method Code", Code_L);
                    ReturnReceiptHeader_LT.SetRange("Shipment Method Code", Code_L);
                    WarehouseShipmentHeader_LT.SetRange("Shipment Method Code", Code_L);
                    SupplierCondition_LT.SetRange("Shipment Method Code", Code_L);

                    case true of
                        (not Customer_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Customer_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Vendor_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesInvoiceHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesCrMemoHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchRcptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchInvHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchInvHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchCrMemoHdr_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchCrMemoHdr_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ShiptoAddress_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ShiptoAddress_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(WarehouseShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SupplierCondition_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SupplierCondition_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    end;
                end;

            PaymentMethod_LT.TableName():
                begin
                    Code_L := Format(RecRefToFindWith_PTR.Field(PaymentMethod_LT.FieldNo(Code)));
                    Customer_LT.SetRange("Payment Method Code", Code_L);
                    CustLedgerEntry_LT.SetRange("Payment Method Code", Code_L);
                    Vendor_LT.SetRange("Payment Method Code", Code_L);
                    VendorLedgerEntry_LT.SetRange("Payment Method Code", Code_L);
                    SalesHeader_LT.SetRange("Payment Method Code", Code_L);
                    PurchaseHeader_LT.SetRange("Payment Method Code", Code_L);
                    SalesShipmentHeader_LT.SetRange("Payment Method Code", Code_L);
                    SalesInvoiceHeader_LT.SetRange("Payment Method Code", Code_L);
                    SalesCrMemoHeader_LT.SetRange("Payment Method Code", Code_L);
                    PurchRcptHeader_LT.SetRange("Payment Method Code", Code_L);
                    PurchInvHeader_LT.SetRange("Payment Method Code", Code_L);
                    PurchCrMemoHdr_LT.SetRange("Payment Method Code", Code_L);
                    SalesHeaderArchive_LT.SetRange("Payment Method Code", Code_L);
                    PurchaseHeaderArchive_LT.SetRange("Payment Method Code", Code_L);
                    ReturnShipmentHeader_LT.SetRange("Payment Method Code", Code_L);
                    ReturnReceiptHeader_LT.SetRange("Payment Method Code", Code_L);

                    case true of
                        (not Customer_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Customer_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not CustLedgerEntry_LT.IsEmpty()):
                            TableCaption_P := CopyStr(CustLedgerEntry_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Vendor_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not VendorLedgerEntry_LT.IsEmpty()):
                            TableCaption_P := CopyStr(VendorLedgerEntry_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesInvoiceHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesCrMemoHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchRcptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchInvHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchInvHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchCrMemoHdr_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchCrMemoHdr_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ReturnReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    end;
                end;

            ShippingAgent_LT.TableName():
                begin
                    Code_L := Format(RecRefToFindWith_PTR.Field(ShippingAgent_LT.FieldNo(Code)));
                    Customer_LT.SetRange("Shipping Agent Code", Code_L);
                    Vendor_LT.SetRange("Shipping Agent Code", Code_L);
                    SalesHeader_LT.SetRange("Shipping Agent Code", Code_L);
                    SalesLine_LT.SetRange("Shipping Agent Code", Code_L);
                    PurchaseHeader_LT.SetRange("BET FN Shipping Agent Code", Code_L);
                    SalesShipmentHeader_LT.SetRange("Shipping Agent Code", Code_L);
                    SalesInvoiceHeader_LT.SetRange("Shipping Agent Code", Code_L);
                    PurchRcptHeader_LT.SetRange("BET FN Shipping Agent Code", Code_L);
                    ShiptoAddress_LT.SetRange("Shipping Agent Code", Code_L);
                    SalesHeaderArchive_LT.SetRange("Shipping Agent Code", Code_L);
                    SalesLineArchive_LT.SetRange("Shipping Agent Code", Code_L);
                    PurchaseHeaderArchive_LT.SetRange("BET FN Shipping Agent Code", Code_L);
                    TransferHeader_LT.SetRange("Shipping Agent Code", Code_L);
                    TransferLine_LT.SetRange("Shipping Agent Code", Code_L);
                    TransferReceiptHeader_LT.SetRange("Shipping Agent Code", Code_L);
                    TransferReceiptLine_LT.SetRange("Shipping Agent Code", Code_L);
                    TransferShipmentHeader_LT.SetRange("Shipping Agent Code", Code_L);
                    TransferShipmentLine_LT.SetRange("Shipping Agent Code", Code_L);
                    ShippingAgentServices_LT.SetRange("Shipping Agent Code", Code_L);
                    WarehouseReceiptHeader_LT.SetRange("BET FN Shipping Agent Code", Code_L);
                    WarehouseShipmentHeader_LT.SetRange("Shipping Agent Code", Code_L);
                    PostedWhseShipmentHeader_LT.SetRange("Shipping Agent Code", Code_L);

                    case true of
                        (not Customer_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Customer_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Vendor_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesInvoiceHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchRcptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ShiptoAddress_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ShiptoAddress_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesLineArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesLineArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferReceiptLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferReceiptLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferShipmentLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferShipmentLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ShippingAgentServices_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ShippingAgentServices_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not WarehouseReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(WarehouseReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(WarehouseShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PostedWhseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PostedWhseShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    end;
                end;

            ShippingAgentServices_LT.TableName():
                begin
                    ShippingAgentCode_L := Format(RecRefToFindWith_PTR.Field(ShippingAgentServices_LT.FieldNo("Shipping Agent Code")));
                    Code_L := Format(RecRefToFindWith_PTR.Field(ShippingAgentServices_LT.FieldNo(Code)));
                    Customer_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    Customer_LT.SetRange("Shipping Agent Service Code", Code_L);
                    SalesHeader_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    SalesHeader_LT.SetRange("Shipping Agent Service Code", Code_L);
                    SalesLine_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    SalesLine_LT.SetRange("Shipping Agent Service Code", Code_L);
                    PurchaseHeader_LT.SetRange("BET FN Shipping Agent Code", ShippingAgentCode_L);
                    PurchaseHeader_LT.SetRange("BET FN Shipping Agt Serv Code", Code_L);
                    SalesShipmentHeader_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    SalesShipmentHeader_LT.SetRange("Shipping Agent Service Code", Code_L);
                    PurchRcptHeader_LT.SetRange("BET FN Shipping Agent Code", ShippingAgentCode_L);
                    PurchRcptHeader_LT.SetRange("BET FN Shipping Agt Serv Code", Code_L);
                    ShiptoAddress_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    ShiptoAddress_LT.SetRange("Shipping Agent Service Code", Code_L);
                    SalesHeaderArchive_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    SalesHeaderArchive_LT.SetRange("Shipping Agent Service Code", Code_L);  // beterna USC 21.06.17 korrigiert auf "Shipping Agent Service Code" (#920)
                    SalesLineArchive_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    SalesLineArchive_LT.SetRange("Shipping Agent Service Code", Code_L);
                    PurchaseHeaderArchive_LT.SetRange("BET FN Shipping Agent Code", ShippingAgentCode_L);
                    PurchaseHeaderArchive_LT.SetRange("BET FN Shipping Agt Serv Code", Code_L);
                    TransferHeader_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    TransferHeader_LT.SetRange("Shipping Agent Service Code", Code_L);
                    TransferLine_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    TransferLine_LT.SetRange("Shipping Agent Service Code", Code_L);
                    TransferReceiptHeader_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    TransferReceiptHeader_LT.SetRange("Shipping Agent Service Code", Code_L);
                    TransferReceiptLine_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    TransferReceiptLine_LT.SetRange("Shipping Agent Service Code", Code_L);
                    TransferShipmentHeader_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    TransferShipmentHeader_LT.SetRange("Shipping Agent Service Code", Code_L);
                    TransferShipmentLine_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    TransferShipmentLine_LT.SetRange("Shipping Agent Service Code", Code_L);
                    WarehouseShipmentHeader_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    WarehouseShipmentHeader_LT.SetRange("Shipping Agent Service Code", Code_L);
                    PostedWhseShipmentHeader_LT.SetRange("Shipping Agent Code", ShippingAgentCode_L);
                    PostedWhseShipmentHeader_LT.SetRange("Shipping Agent Service Code", Code_L);

                    case true of
                        (not Customer_LT.IsEmpty()):
                            TableCaption_P := CopyStr(Customer_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        //(not Vendor_LT.IsEmpty()): TableCaption_P := Vendor_LT.TableCaption();
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchRcptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not ShiptoAddress_LT.IsEmpty()):
                            TableCaption_P := CopyStr(ShiptoAddress_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not SalesLineArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesLineArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PurchaseHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferReceiptLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferReceiptLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not TransferShipmentLine_LT.IsEmpty()):
                            TableCaption_P := CopyStr(TransferShipmentLine_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(WarehouseShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not PostedWhseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(PostedWhseShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    end;
                end;

            SupplierCondition_LT.TableName():
                begin
                    TypeString_L := Format(RecRefToFindWith_PTR.Field(SupplierCondition_LT.FieldNo(Type)), 1, '<Number>');
                    SourceNo_L := Format(RecRefToFindWith_PTR.Field(SupplierCondition_LT.FieldNo("Source No.")));   //beterne DAN 08.11.17
                    Code_L := Format(RecRefToFindWith_PTR.Field(SupplierCondition_LT.FieldNo(Code)));

                    case TypeString_L of
                        '0':
                            begin //Vendor
                                Vendor_LT.SetRange("No.", SourceNo_L);  //beterne DAN 08.11.17
                                Vendor_LT.SetRange("BET FN Def Condition", Code_L);
                                PurchaseHeader_LT.SetRange("Buy-from Vendor No.", SourceNo_L);  //beterne DAN 08.11.17
                                PurchaseHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                PurchRcptHeader_LT.SetRange("Buy-from Vendor No.", SourceNo_L);  //beterne DAN 08.11.17
                                PurchRcptHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                PurchInvHeader_LT.SetRange("Buy-from Vendor No.", SourceNo_L);  //beterne DAN 08.11.17
                                PurchInvHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                PurchCrMemoHdr_LT.SetRange("Buy-from Vendor No.", SourceNo_L);  //beterne DAN 08.11.17
                                PurchCrMemoHdr_LT.SetRange("BET FN Supplier Condition", Code_L);
                                PurchaseHeaderArchive_LT.SetRange("Buy-from Vendor No.", SourceNo_L);  //beterne DAN 08.11.17
                                PurchaseHeaderArchive_LT.SetRange("BET FN Supplier Condition", Code_L);
                                ReturnShipmentHeader_LT.SetRange("Buy-from Vendor No.", SourceNo_L);  //beterne DAN 08.11.17
                                ReturnShipmentHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                case true of
                                    (not Vendor_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(Vendor_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not PurchaseHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(PurchaseHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not PurchRcptHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(PurchRcptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not PurchInvHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(PurchInvHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not PurchCrMemoHdr_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(PurchCrMemoHdr_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not PurchaseHeaderArchive_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(PurchaseHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not ReturnShipmentHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(ReturnShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                end;
                            end;
                        '1':
                            begin //Customer
                                Customer_LT.SetRange("No.", SourceNo_L);  //beterne DAN 08.11.17
                                Customer_LT.SetRange("BET FN Def Condition", Code_L);
                                SalesHeader_LT.SetRange("Sell-to Customer No.", SourceNo_L);  //beterne DAN 08.11.17
                                SalesHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                SalesShipmentHeader_LT.SetRange("Sell-to Customer No.", SourceNo_L);  //beterne DAN 08.11.17
                                SalesShipmentHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                SalesInvoiceHeader_LT.SetRange("Sell-to Customer No.", SourceNo_L);  //beterne DAN 08.11.17
                                SalesInvoiceHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                SalesCrMemoHeader_LT.SetRange("Sell-to Customer No.", SourceNo_L);  //beterne DAN 08.11.17
                                SalesCrMemoHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                SalesHeaderArchive_LT.SetRange("Sell-to Customer No.", SourceNo_L);  //beterne DAN 08.11.17
                                SalesHeaderArchive_LT.SetRange("BET FN Supplier Condition", Code_L);
                                ReturnReceiptHeader_LT.SetRange("Sell-to Customer No.", SourceNo_L);  //beterne DAN 08.11.17
                                ReturnReceiptHeader_LT.SetRange("BET FN Supplier Condition", Code_L);
                                case true of
                                    (not Customer_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(Customer_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not SalesHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not SalesShipmentHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(SalesShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not SalesInvoiceHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(SalesInvoiceHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not SalesCrMemoHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(SalesCrMemoHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not SalesHeaderArchive_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(SalesHeaderArchive_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                    (not ReturnReceiptHeader_LT.IsEmpty()):
                                        TableCaption_P := CopyStr(ReturnReceiptHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                                end;
                            end;
                    end;
                end;

            //BEDAV SF 16.02.16...
            ShiptoAddress_LT.TableName():
                begin
                    CustomerNo_L := Format(RecRefToFindWith_PTR.Field(ShiptoAddress_LT.FieldNo("Customer No.")));
                    Code_L := Format(RecRefToFindWith_PTR.Field(ShiptoAddress_LT.FieldNo(Code)));

                    SalesHeader_LT.SetRange("Sell-to Customer No.", CustomerNo_L);
                    SalesHeader_LT.SetRange("Ship-to Code", Code_L);

                    WarehouseShipmentHeader_LT.SetRange("BET FN Destination Type", WarehouseShipmentHeader_LT."BET FN Destination Type"::Customer);
                    WarehouseShipmentHeader_LT.SetRange("BET FN Destination No", CustomerNo_L);
                    WarehouseShipmentHeader_LT.SetRange("BET FN Ship To Code", Code_L);

                    case true of
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(SalesHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := CopyStr(WarehouseShipmentHeader_LT.TableCaption(), 1, MaxStrLen(TableCaption_P));
                    end;
                end;
        //...BEDAV SF 16.02.16
        end;

        exit(TableCaption_P <> '');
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFashionChecks(ItemJournalLine: Record "Item Journal Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFashionChecks(ItemJournalLine: Record "Item Journal Line"; BETFNFashionSetup: Record "BET FN Fashion Setup")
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEANCode(var IsHandled: Boolean; var Result: Boolean; EANCode_P: Code[20]; ThrowError_P: Boolean)
    begin
    end;
}

