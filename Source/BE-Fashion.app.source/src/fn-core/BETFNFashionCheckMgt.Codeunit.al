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

        if rec.Adjustment or (rec."Value Entry Type" = rec."Value Entry Type"::Rounding) then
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
            if not FashSetup_GT."PostWithemptGen.Bus.PosGr.allo" then begin
                Rec.TestField("Gen. Bus. Posting Group");
            end;
            //...BEDAV SF 18.03.16
            if not FashSetup_GT.PostWithEmptVATBusPosGrAllowed then begin
                if not Rec.Adjustment and
                   not (Rec."Value Entry Type" = Rec."Value Entry Type"::Rounding) then
                    Rec.TestField("BET FN VAT Bus Posting Gr Pr");
            end;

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
        ItemCat_GT: Record "Item Category";
        ItemVar_GT: Record "Item Variant";
        Item_GT: Record Item;
        ItemTrackCode_GT: Record "Item Tracking Code";
        FashSetup_GT: Record "BET FN Fashion Setup";

    procedure CheckDelete(RecRefToDelete_PTR: RecordRef)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        EAN_LT: Record "BET FN EAN";
        LotLine_LT: Record "BET FN Lot Line";
        SalesPrice_LT: Record "Sales Price";
        ItemCrossRef_LT: Record "Item Cross Reference";
        ItemReference_LT: Record "Item Reference";
        ItemOversize_LT: Record "BET FN Item Oversizes";
        ItemSubstitution_LT: Record "Item Substitution";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        ItemCategory_LT: Record "Item Category";
        Vendor_LT: Record Vendor;
        Brand_LT: Record "BET FN Brand";
        Season_LT: Record "BET FN Season";
        BrandsAssigned_LT: Record "BET FN Brands Assigned";
        Item_LT: Record Item;
        PaymentTerms_LT: Record "Payment Terms";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        ShipmentMethod_LT: Record "Shipment Method";
        PaymentMethod_LT: Record "Payment Method";
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        SupplierCondition_LT: Record "BET FN Supplier Condition";
        ShiptoAddress_LT: Record "Ship-to Address";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        PriceListLine_LT: Record "Price List Line";
        ErrorMessageTableCaption_L: Text[250];
        DependentEntryFoundErr: Label 'You cannot delete %1 [%2]. \At least one dependent entry in table %3 has been found.', Comment = '%1 %2 %3';
    begin
        case true of
            RecRefToDelete_PTR.Name() = ColoursAssigned_LT.TableName():
                begin
                    if FindItemVariant(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemVariant_LT.TableCaption());
                end;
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
                begin
                    case true of
                        FindEAN(RecRefToDelete_PTR):
                            Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), EAN_LT.TableCaption());
                        FindLot(RecRefToDelete_PTR):
                            Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), LotLine_LT.TableCaption());
                        FindSalesPrice2(RecRefToDelete_PTR): // V16
                            Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), PriceListLine_LT.TableCaption());
                        FindSalesPrice(RecRefToDelete_PTR): // V15
                            Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), SalesPrice_LT.TableCaption());
                        FindItemCrossRef(RecRefToDelete_PTR):
                            Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ItemCrossRef_LT.TableCaption());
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
                end;
            // BEDAV THK 14.04.16...
            RecRefToDelete_PTR.Name() = LotDetailLine_LT.TableName():
                begin
                    if FindTransactions(Format(RecRefToDelete_PTR.Field(LotDetailLine_LT.FieldNo("Item No."))), '',
                        Format(RecRefToDelete_PTR.Field(LotDetailLine_LT.FieldNo("Lot Code"))), '', '', '',
                        ErrorMessageTableCaption_L)
                    then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ErrorMessageTableCaption_L);
                end;
            /*
            RecRefToDelete_PTR.Name() = LotLine_LT.TABLENAME : BEGIN
              if FindTransactions(FORMAT(RecRefToDelete_PTR.Field(LotLine_LT.FieldNo("Item No."))),'',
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
                begin
                    if FindItem(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = Vendor_LT.TableName():
                begin
                    if FindItem(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = Brand_LT.TableName():
                begin
                    if FindItem(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
                    if FindBrandsAssigned(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), BrandsAssigned_LT.TableCaption());
                end;
            RecRefToDelete_PTR.Name() = Season_LT.TableName():
                begin
                    if FindItem(RecRefToDelete_PTR) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), Item_LT.TableCaption());
                end;
            // BEDAV THK 29.01.16...
            RecRefToDelete_PTR.Name() = EAN_LT.TableName():
                begin
                    if FindTransactions('', '', '', '', '',
                                        Format(RecRefToDelete_PTR.Field(EAN_LT.FieldNo(Code))), ErrorMessageTableCaption_L)
                    then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ErrorMessageTableCaption_L);
                end;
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
                begin
                    if FindDocument(RecRefToDelete_PTR, ErrorMessageTableCaption_L) then
                        Error(DependentEntryFoundErr, RecRefToDelete_PTR.Caption(), RecRefToDelete_PTR.GetPosition(), ErrorMessageTableCaption_L);
                end;
        // ...BEDAV THK 11.02.16
        end;

    end;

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

    procedure FindEAN(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        EAN_LT: Record "BET FN EAN";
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

    [Obsolete('Replaced by V16 Price Calculation FindSalesPrice2().', '17.0')]
    procedure FindSalesPrice(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
    begin
        SalesPrice_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            ItemVariant_LT.TableName():
                begin
                    SalesPrice_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
                    SalesPrice_LT.SetRange("Variant Code", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo(Code))));
                end;
        end;
        exit(not SalesPrice_LT.IsEmpty());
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

    [Obsolete('Replaced by FindItemReference().', '17.0')]
    procedure FindItemCrossRef(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        ItemCrossRef_LT: Record "Item Cross Reference";
    begin
        ItemCrossRef_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            ItemVariant_LT.TableName():
                begin
                    ItemCrossRef_LT.SetRange("Item No.", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo("Item No."))));
                    ItemCrossRef_LT.SetRange("Variant Code", Format(RecRefToFindWith_PTR.Field(ItemVariant_LT.FieldNo(Code))));
                end;
        end;
        exit(not ItemCrossRef_LT.IsEmpty());
    end;

    procedure FindItemReference(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        ItemReference_LT: Record "Item Reference";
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

    procedure FindItemOversize(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemOversize_LT: Record "BET FN Item Oversizes";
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

    procedure FindItemSubstitution(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        ItemSubstitution_LT: Record "Item Substitution";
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
                    if not ItemSubstitution_LT.IsEmpty() then begin
                        exit(true);
                    end;
                end;
        end;
    end;

    procedure FindDependenciesPerName(FieldRefToFindWith_P: FieldRef)
    var
        TempObject_LT: Record "AllObjWithCaption" temporary;
        FieldToFindWith_LT: Record "Field";
        FieldSearch_LT: Record "Field";
        RecRefToFindWith_L: RecordRef;
        RecRefSearch_L: RecordRef;
        ViewText_L: Text[250];
    begin
        // not use

        RecRefToFindWith_L := FieldRefToFindWith_P.Record();
        FieldToFindWith_LT.Get(RecRefToFindWith_L.Number(), FieldRefToFindWith_P.Number());

        FieldSearch_LT.Reset();
        FieldSearch_LT.SetRange(FieldName, FieldToFindWith_LT.FieldName);
        if FieldSearch_LT.FindFirst() then begin
            repeat
                RecRefSearch_L.Open(FieldSearch_LT.TableNo);
                ViewText_L := StrSubstNo('SORTING(%1) WHERE(%2=%3)', RecRefSearch_L.CurrentKey(), FieldRefToFindWith_P.Caption(),
                  FieldRefToFindWith_P.Value());
                if RecRefSearch_L.FindFirst() then begin
                    TempObject_LT.Init();
                    TempObject_LT."Object Type" := TempObject_LT."Object Type"::Table;
                    TempObject_LT."Object ID" := RecRefSearch_L.Number();
                    TempObject_LT.Insert();
                end;
            until FieldSearch_LT.Next() = 0;
        end;
    end;

    procedure FindTransactions(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LotCode_P: Code[10]; SerialNo_P: Code[20]; LotNo_P: Code[20]; EANCode_P: Code[20]; var TableCaption_P: Text[250]): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        SalesLine_LT: Record "Sales Line";
        PurchLine_LT: Record "Purchase Line";
        ItemJnlLine_LT: Record "Item Journal Line";
        TransferLine_LT: Record "Transfer Line";
        PhysInvRecLine_LT: Record "Phys. Invt. Record Line";
        ReservEntry_LT: Record "Reservation Entry";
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
                    end else begin
                        if LotCode_P <> '' then begin
                            SalesLine_LT.SetRange("BET FN Lot Code", LotCode_P);
                            PurchLine_LT.SetRange("BET FN Lot Code", LotCode_P);
                        end;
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
                begin
                    // Check T37 and T39 only
                    case true of
                        SalesLine_LT.FindFirst():
                            begin
                                TableCaption_P := SalesLine_LT.TableCaption();
                                exit(true);
                            end;
                        PurchLine_LT.FindFirst():
                            begin
                                TableCaption_P := PurchLine_LT.TableCaption();
                                exit(true);
                            end;
                    end;
                end;
            ItemLedgerEntry_LT.FindFirst():
                begin
                    TableCaption_P := ItemLedgerEntry_LT.TableCaption();
                    exit(true);
                end;
            SalesLine_LT.FindFirst():
                begin
                    TableCaption_P := SalesLine_LT.TableCaption();
                    exit(true);
                end;
            PurchLine_LT.FindFirst():
                begin
                    TableCaption_P := PurchLine_LT.TableCaption();
                    exit(true);
                end;
            ItemJnlLine_LT.FindFirst():
                begin
                    TableCaption_P := ItemJnlLine_LT.TableCaption();
                    exit(true);
                end;
            TransferLine_LT.FindFirst():
                begin
                    TableCaption_P := TransferLine_LT.TableCaption();
                    exit(true);
                end;
            PhysInvRecLine_LT.FindFirst():
                begin
                    TableCaption_P := PhysInvRecLine_LT.TableCaption();
                    exit(true);
                end;
            CheckReservation_L and ReservEntry_LT.FindFirst():
                begin
                    TableCaption_P := ReservEntry_LT.TableCaption();
                    exit(true);
                end;
        end;
    end;

    procedure CheckModify(RecRefToModify_PTR: RecordRef)
    var
        ItemVariant_LT: Record "Item Variant";
        EAN_LT: Record "BET FN EAN";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        ErrorMessageTableCaption_L: Text[250];
        DependentEntryFoundErr: Label 'You cannot modify %1 [%2].\At least one dependent entry in table %3 has been found.', Comment = '%1 %2 %3';
    begin
        case true of
            RecRefToModify_PTR.Name() = ItemVariant_LT.TableName():
                begin
                    case true of
                        FindEAN(RecRefToModify_PTR):
                            Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), EAN_LT.TableCaption());
                        FindTransactions(Format(RecRefToModify_PTR.Field(ItemVariant_LT.FieldNo("Item No."))),
                        Format(RecRefToModify_PTR.Field(ItemVariant_LT.FieldNo(Code))), '', '', '', '', ErrorMessageTableCaption_L):
                            Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), ErrorMessageTableCaption_L);
                    end;
                end;
            RecRefToModify_PTR.Name() = EAN_LT.TableName():
                begin
                    if FindTransactions('', '', '', '', '', Format(RecRefToModify_PTR.Field(EAN_LT.FieldNo(Code))),
                        ErrorMessageTableCaption_L)
                    then
                        Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), ErrorMessageTableCaption_L);
                end;
            // BEDAV THK 14.04.16...
            RecRefToModify_PTR.Name() = LotDetailLine_LT.TableName():
                begin
                    if FindTransactions(Format(RecRefToModify_PTR.Field(LotDetailLine_LT.FieldNo("Item No."))), '',
                        Format(RecRefToModify_PTR.Field(LotDetailLine_LT.FieldNo("Lot Code"))), '', '', '',
                        ErrorMessageTableCaption_L)
                    then
                        Error(DependentEntryFoundErr, RecRefToModify_PTR.Caption(), RecRefToModify_PTR.GetPosition(), ErrorMessageTableCaption_L);
                end;
        /*
        RecRefToModify_PTR.NAME = LotLine_LT.TABLENAME : BEGIN
          if FindTransactions(FORMAT(RecRefToModify_PTR.Field(LotLine_LT.FieldNo("Item No."))),'',
             Format(RecRefToModify_PTR.Field(LotLine_LT.FieldNo("Lot Code"))),'','','',
             ErrorMessageTableCaption_L)
          then
            Error(Text001_L,RecRefToModify_PTR.CAPTION,RecRefToModify_PTR.GetPosition(),ErrorMessageTableCaption_L);
        end;
        */
        // ...BEDAV THK 14.04.16
        end;

    end;

    procedure CheckEANCode(EANCode_P: Code[20]; ThrowError_P: Boolean): Boolean
    var
        EANMustBeThirteenDigitsErr: Label 'The EAN must be 13-digit.';
        EANCheckDigitErr: Label 'EAN check digit error.';
    begin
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
            FindSalesPrice(RecRefToDelete_LTR):
                exit(false);
            FindSalesPrice2(RecRefToDelete_LTR):
                exit(false);
            FindItemCrossRef(RecRefToDelete_LTR):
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

    procedure FindItem(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        Item_LT: Record Item;
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        ItemCategory_LT: Record "Item Category";
        Vendor_LT: Record Vendor;
        Brand_LT: Record "BET FN Brand";
        Season_LT: Record "BET FN Season";
    begin
        Item_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            Division_LT.TableName():
                begin
                    Item_LT.SetRange("BET FN Division", Format(RecRefToFindWith_PTR.Field(Division_LT.FieldNo(Code))));
                end;
            MainWaregroup_LT.TableName():
                begin
                    Item_LT.SetRange("BET FN Main Waregroup", Format(RecRefToFindWith_PTR.Field(MainWaregroup_LT.FieldNo(Code))));
                end;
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
                begin
                    Item_LT.SetRange("BET FN Brand", Format(RecRefToFindWith_PTR.Field(Brand_LT.FieldNo(Code))));
                end;
            Season_LT.TableName():
                begin
                    Item_LT.SetRange("BET FN Season", Format(RecRefToFindWith_PTR.Field(Season_LT.FieldNo(Code))));
                end;
        end;
        exit(not Item_LT.IsEmpty());
    end;

    procedure FindMainWaregroup(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Division_LT: Record "BET FN Division";
    begin
        MainWaregroup_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            Division_LT.TableName():
                begin
                    MainWaregroup_LT.SetRange(Division, Format(RecRefToFindWith_PTR.Field(Division_LT.FieldNo(Code))));
                end;
        end;
        exit(not MainWaregroup_LT.IsEmpty());
    end;

    procedure FindItemCategory(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        ItemCategory_LT: Record "Item Category";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Division_LT: Record "BET FN Division";
    begin
        ItemCategory_LT.Reset();
        case RecRefToFindWith_PTR.Name() of
            MainWaregroup_LT.TableName():
                begin
                    ItemCategory_LT.SetRange("BET FN Main Waregroup", Format(RecRefToFindWith_PTR.Field(MainWaregroup_LT.FieldNo(Code))));
                end;
            Division_LT.TableName():
                begin
                    ItemCategory_LT.SetRange("BET FN Division", Format(RecRefToFindWith_PTR.Field(Division_LT.FieldNo(Code))));
                end;
        end;
        exit(not ItemCategory_LT.IsEmpty());
    end;

    procedure FindBrandsAssigned(RecRefToFindWith_PTR: RecordRef): Boolean
    var
        BrandsAssigned_LT: Record "BET FN Brands Assigned";
        Brand_LT: Record "BET FN Brand";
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

    procedure CheckCompanyLocation(ItemJournalLine_PT: Record "Item Journal Line")
    var
        Location_LT: Record Location;
        PostingNotAllowedErr: Label 'Posting is not allowed for location %1 in company %2.', Comment = '%1 %2';
    begin
        // BEDAV FN BSF 09.07.2015 ...
        if ItemJournalLine_PT."Location Code" = '' then
            exit;
        Location_LT.Get(ItemJournalLine_PT."Location Code");
        if Location_LT."BET FN Attached To Company" = '' then
            exit;
        if Location_LT."BET FN Attached To Company" <> CompanyName() then
            Error(PostingNotAllowedErr, ItemJournalLine_PT."Location Code", CompanyName());
        // ... BEDAV FN BSF 09.07.2015
    end;

    local procedure FindDocument(RecRefToFindWith_PTR: RecordRef; var TableCaption_P: Text): Boolean
    var
        Customer_LT: Record Customer;
        CustLedgerEntry_LT: Record "Cust. Ledger Entry";
        Vendor_LT: Record Vendor;
        VendorLedgerEntry_LT: Record "Vendor Ledger Entry";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        PurchaseHeader_LT: Record "Purchase Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchCrMemoHdr_LT: Record "Purch. Cr. Memo Hdr.";
        ShiptoAddress_LT: Record "Ship-to Address";
        PaymentMethod_LT: Record "Payment Method";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLineArchive_LT: Record "Sales Line Archive";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        SalesPrice_LT: Record "Sales Price";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SupplierCondition_LT: Record "BET FN Supplier Condition";
        PaymentTerms_LT: Record "Payment Terms";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        ShipmentMethod_LT: Record "Shipment Method";
        ShippingAgent_LT: Record "Shipping Agent";
        PriceListLine_LT: Record "Price List Line";
        Code_L: Code[20];
        ShippingAgentCode_L: Code[10];
        TypeString_L: Text;
        CustomerNo_L: Code[20];
        SourceNo_L: Code[20];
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
                            TableCaption_P := Customer_LT.TableCaption();
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := Vendor_LT.TableCaption();
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := SalesHeader_LT.TableCaption();
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeader_LT.TableCaption();
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := SalesShipmentHeader_LT.TableCaption();
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := SalesInvoiceHeader_LT.TableCaption();
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := SalesCrMemoHeader_LT.TableCaption();
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := PurchRcptHeader_LT.TableCaption();
                        (not PurchInvHeader_LT.IsEmpty()):
                            TableCaption_P := PurchInvHeader_LT.TableCaption();
                        (not PurchCrMemoHdr_LT.IsEmpty()):
                            TableCaption_P := PurchCrMemoHdr_LT.TableCaption();
                        (not PaymentMethod_LT.IsEmpty()):
                            TableCaption_P := PaymentMethod_LT.TableCaption();
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := SalesHeaderArchive_LT.TableCaption();
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeaderArchive_LT.TableCaption();
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := ReturnReceiptHeader_LT.TableCaption();
                        (not ReturnShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := ReturnShipmentHeader_LT.TableCaption();
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := WarehouseShipmentHeader_LT.TableCaption();
                        (not SupplierCondition_LT.IsEmpty()):
                            TableCaption_P := SupplierCondition_LT.TableCaption();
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
                    SalesPrice_LT.SetRange("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
                    SalesPrice_LT.SetRange("Sales Code", Code_L);
                    FashionSetup_LT.SetRange("Retail Price Group", Code_L);

                    PriceListLine_LT.SetRange("Source Type", PriceListLine_LT."Source Type"::"Customer Price Group");
                    PriceListLine_LT.SetRange("Source No.", Code_L);

                    case true of
                        (not Customer_LT.IsEmpty()):
                            TableCaption_P := Customer_LT.TableCaption();
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := SalesHeader_LT.TableCaption();
                        (not SalesLine_LT.IsEmpty()):
                            TableCaption_P := SalesLine_LT.TableCaption();
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := SalesShipmentHeader_LT.TableCaption();
                        (not SalesShipmentLine_LT.IsEmpty()):
                            TableCaption_P := SalesShipmentLine_LT.TableCaption();
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := SalesInvoiceHeader_LT.TableCaption();
                        (not SalesInvoiceLine_LT.IsEmpty()):
                            TableCaption_P := SalesInvoiceLine_LT.TableCaption();
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := SalesCrMemoHeader_LT.TableCaption();
                        (not SalesCrMemoLine_LT.IsEmpty()):
                            TableCaption_P := SalesCrMemoLine_LT.TableCaption();
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := SalesHeaderArchive_LT.TableCaption();
                        (not SalesLineArchive_LT.IsEmpty()):
                            TableCaption_P := SalesLineArchive_LT.TableCaption();
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := ReturnReceiptHeader_LT.TableCaption();
                        (not ReturnReceiptLine_LT.IsEmpty()):
                            TableCaption_P := ReturnReceiptLine_LT.TableCaption();
                        (not SalesPrice_LT.IsEmpty()):
                            TableCaption_P := SalesPrice_LT.TableCaption();
                        (not FashionSetup_LT.IsEmpty()):
                            TableCaption_P := FashionSetup_LT.TableCaption();
                        (not PriceListLine_LT.IsEmpty()):
                            TableCaption_P := PriceListLine_LT.TableCaption();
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
                            TableCaption_P := Customer_LT.TableCaption();
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := Vendor_LT.TableCaption();
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := SalesHeader_LT.TableCaption();
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeader_LT.TableCaption();
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := SalesShipmentHeader_LT.TableCaption();
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := SalesInvoiceHeader_LT.TableCaption();
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := SalesCrMemoHeader_LT.TableCaption();
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := PurchRcptHeader_LT.TableCaption();
                        (not PurchInvHeader_LT.IsEmpty()):
                            TableCaption_P := PurchInvHeader_LT.TableCaption();
                        (not PurchCrMemoHdr_LT.IsEmpty()):
                            TableCaption_P := PurchCrMemoHdr_LT.TableCaption();
                        (not ShiptoAddress_LT.IsEmpty()):
                            TableCaption_P := ShiptoAddress_LT.TableCaption();
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := SalesHeaderArchive_LT.TableCaption();
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeaderArchive_LT.TableCaption();
                        (not TransferHeader_LT.IsEmpty()):
                            TableCaption_P := TransferHeader_LT.TableCaption();
                        (not TransferReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := TransferReceiptHeader_LT.TableCaption();
                        (not TransferShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := TransferShipmentHeader_LT.TableCaption();
                        (not ReturnShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := ReturnShipmentHeader_LT.TableCaption();
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := ReturnReceiptHeader_LT.TableCaption();
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := WarehouseShipmentHeader_LT.TableCaption();
                        (not SupplierCondition_LT.IsEmpty()):
                            TableCaption_P := SupplierCondition_LT.TableCaption();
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
                            TableCaption_P := Customer_LT.TableCaption();
                        (not CustLedgerEntry_LT.IsEmpty()):
                            TableCaption_P := CustLedgerEntry_LT.TableCaption();
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := Vendor_LT.TableCaption();
                        (not VendorLedgerEntry_LT.IsEmpty()):
                            TableCaption_P := VendorLedgerEntry_LT.TableCaption();
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := SalesHeader_LT.TableCaption();
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeader_LT.TableCaption();
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := SalesShipmentHeader_LT.TableCaption();
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := SalesInvoiceHeader_LT.TableCaption();
                        (not SalesCrMemoHeader_LT.IsEmpty()):
                            TableCaption_P := SalesCrMemoHeader_LT.TableCaption();
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := PurchRcptHeader_LT.TableCaption();
                        (not PurchInvHeader_LT.IsEmpty()):
                            TableCaption_P := PurchInvHeader_LT.TableCaption();
                        (not PurchCrMemoHdr_LT.IsEmpty()):
                            TableCaption_P := PurchCrMemoHdr_LT.TableCaption();
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := SalesHeaderArchive_LT.TableCaption();
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeaderArchive_LT.TableCaption();
                        (not ReturnShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := ReturnShipmentHeader_LT.TableCaption();
                        (not ReturnReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := ReturnReceiptHeader_LT.TableCaption();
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
                            TableCaption_P := Customer_LT.TableCaption();
                        (not Vendor_LT.IsEmpty()):
                            TableCaption_P := Vendor_LT.TableCaption();
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := SalesHeader_LT.TableCaption();
                        (not SalesLine_LT.IsEmpty()):
                            TableCaption_P := SalesLine_LT.TableCaption();
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeader_LT.TableCaption();
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := SalesShipmentHeader_LT.TableCaption();
                        (not SalesInvoiceHeader_LT.IsEmpty()):
                            TableCaption_P := SalesInvoiceHeader_LT.TableCaption();
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := PurchRcptHeader_LT.TableCaption();
                        (not ShiptoAddress_LT.IsEmpty()):
                            TableCaption_P := ShiptoAddress_LT.TableCaption();
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := SalesHeaderArchive_LT.TableCaption();
                        (not SalesLineArchive_LT.IsEmpty()):
                            TableCaption_P := SalesLineArchive_LT.TableCaption();
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeaderArchive_LT.TableCaption();
                        (not TransferHeader_LT.IsEmpty()):
                            TableCaption_P := TransferHeader_LT.TableCaption();
                        (not TransferLine_LT.IsEmpty()):
                            TableCaption_P := TransferLine_LT.TableCaption();
                        (not TransferReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := TransferReceiptHeader_LT.TableCaption();
                        (not TransferReceiptLine_LT.IsEmpty()):
                            TableCaption_P := TransferReceiptLine_LT.TableCaption();
                        (not TransferShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := TransferShipmentHeader_LT.TableCaption();
                        (not TransferShipmentLine_LT.IsEmpty()):
                            TableCaption_P := TransferShipmentLine_LT.TableCaption();
                        (not ShippingAgentServices_LT.IsEmpty()):
                            TableCaption_P := ShippingAgentServices_LT.TableCaption();
                        (not WarehouseReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := WarehouseReceiptHeader_LT.TableCaption();
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := WarehouseShipmentHeader_LT.TableCaption();
                        (not PostedWhseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := PostedWhseShipmentHeader_LT.TableCaption();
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
                            TableCaption_P := Customer_LT.TableCaption();
                        //(NOT Vendor_LT.IsEmpty()): TableCaption_P := Vendor_LT.TABLECAPTION;
                        (not SalesHeader_LT.IsEmpty()):
                            TableCaption_P := SalesHeader_LT.TableCaption();
                        (not SalesLine_LT.IsEmpty()):
                            TableCaption_P := SalesLine_LT.TableCaption();
                        (not PurchaseHeader_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeader_LT.TableCaption();
                        (not SalesShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := SalesShipmentHeader_LT.TableCaption();
                        (not PurchRcptHeader_LT.IsEmpty()):
                            TableCaption_P := PurchRcptHeader_LT.TableCaption();
                        (not ShiptoAddress_LT.IsEmpty()):
                            TableCaption_P := ShiptoAddress_LT.TableCaption();
                        (not SalesHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := SalesHeaderArchive_LT.TableCaption();
                        (not SalesLineArchive_LT.IsEmpty()):
                            TableCaption_P := SalesLineArchive_LT.TableCaption();
                        (not PurchaseHeaderArchive_LT.IsEmpty()):
                            TableCaption_P := PurchaseHeaderArchive_LT.TableCaption();
                        (not TransferHeader_LT.IsEmpty()):
                            TableCaption_P := TransferHeader_LT.TableCaption();
                        (not TransferLine_LT.IsEmpty()):
                            TableCaption_P := TransferLine_LT.TableCaption();
                        (not TransferReceiptHeader_LT.IsEmpty()):
                            TableCaption_P := TransferReceiptHeader_LT.TableCaption();
                        (not TransferReceiptLine_LT.IsEmpty()):
                            TableCaption_P := TransferReceiptLine_LT.TableCaption();
                        (not TransferShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := TransferShipmentHeader_LT.TableCaption();
                        (not TransferShipmentLine_LT.IsEmpty()):
                            TableCaption_P := TransferShipmentLine_LT.TableCaption();
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := WarehouseShipmentHeader_LT.TableCaption();
                        (not PostedWhseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := PostedWhseShipmentHeader_LT.TableCaption();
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
                                        TableCaption_P := Vendor_LT.TableCaption();
                                    (not PurchaseHeader_LT.IsEmpty()):
                                        TableCaption_P := PurchaseHeader_LT.TableCaption();
                                    (not PurchRcptHeader_LT.IsEmpty()):
                                        TableCaption_P := PurchRcptHeader_LT.TableCaption();
                                    (not PurchInvHeader_LT.IsEmpty()):
                                        TableCaption_P := PurchInvHeader_LT.TableCaption();
                                    (not PurchCrMemoHdr_LT.IsEmpty()):
                                        TableCaption_P := PurchCrMemoHdr_LT.TableCaption();
                                    (not PurchaseHeaderArchive_LT.IsEmpty()):
                                        TableCaption_P := PurchaseHeaderArchive_LT.TableCaption();
                                    (not ReturnShipmentHeader_LT.IsEmpty()):
                                        TableCaption_P := ReturnShipmentHeader_LT.TableCaption();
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
                                        TableCaption_P := Customer_LT.TableCaption();
                                    (not SalesHeader_LT.IsEmpty()):
                                        TableCaption_P := SalesHeader_LT.TableCaption();
                                    (not SalesShipmentHeader_LT.IsEmpty()):
                                        TableCaption_P := SalesShipmentHeader_LT.TableCaption();
                                    (not SalesInvoiceHeader_LT.IsEmpty()):
                                        TableCaption_P := SalesInvoiceHeader_LT.TableCaption();
                                    (not SalesCrMemoHeader_LT.IsEmpty()):
                                        TableCaption_P := SalesCrMemoHeader_LT.TableCaption();
                                    (not SalesHeaderArchive_LT.IsEmpty()):
                                        TableCaption_P := SalesHeaderArchive_LT.TableCaption();
                                    (not ReturnReceiptHeader_LT.IsEmpty()):
                                        TableCaption_P := ReturnReceiptHeader_LT.TableCaption();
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
                            TableCaption_P := SalesHeader_LT.TableCaption();
                        (not WarehouseShipmentHeader_LT.IsEmpty()):
                            TableCaption_P := WarehouseShipmentHeader_LT.TableCaption();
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
}

