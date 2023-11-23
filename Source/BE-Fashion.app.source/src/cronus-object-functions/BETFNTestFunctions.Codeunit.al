/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5407683 "BET FN Test Functions"
{
    // beterna CLI 18.11.2018 Variable Session_LT in Funktion SalesOrder_Random gelöscht
    // beterna KWE 10.07.19 - Fkt. CreateDummyInventoryForWhseShptDocument, CreateDummyInventoryForZone entfernt

    ObsoleteState = Pending;
    ObsoleteReason = 'replaced with demo data module.';
    ObsoleteTag = '22.0';


    var
        Datenart: Integer;
        "Länge": Integer;
        MyStyleVar: Integer;
        StyleText: Text;

    local procedure CheckTestDatabase()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.IsTestDatabase(true);
    end;

    local procedure SetMinMaxValuesForBinContents(LocationFilter_P: Text; ZoneFilter_P: Text; ItemNoFilter_P: Text; SetMinQuantity_P: Boolean; SetMaxQuantity_P: Boolean; AskQuestion_P: Boolean)
    var
        BinContent_LT: Record "Bin Content";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        MaxQuantity_L: Decimal;
        MinQuantity_L: Decimal;
        SetMinMaxValuesForBinContentsQst: Label 'Set min/max values for the selected Bin Contents. Continue?';
    begin
        // BEDAV FL 18.03.16...
        CheckTestDatabase();

        if AskQuestion_P then
            if not ConfirmManagement.GetResponse(SetMinMaxValuesForBinContentsQst, false) then
                exit;

        if (not SetMinQuantity_P) and (not SetMaxQuantity_P) then
            exit;

        BinContent_LT.Reset();
        BinContent_LT.SetFilter("Location Code", LocationFilter_P);
        BinContent_LT.SetFilter("Zone Code", ZoneFilter_P);
        BinContent_LT.SetFilter("Item No.", ItemNoFilter_P);
        DialogMgt_LC.OpenDialog(BinContent_LT.Count(), '');
        if BinContent_LT.FindSet(true) then
            repeat
                DialogMgt_LC.UpdateDialog(10);

                MinQuantity_L := 0;
                if SetMinQuantity_P then
                    Evaluate(MinQuantity_L, GetRandomValue(2, 'N'));

                MaxQuantity_L := 0;
                if SetMaxQuantity_P then
                    Evaluate(MaxQuantity_L, GetRandomValue(2, 'N'));

                if SetMinQuantity_P and SetMaxQuantity_P and (MaxQuantity_L < MinQuantity_L) then begin
                    BinContent_LT."Min. Qty." := MaxQuantity_L;
                    BinContent_LT."Max. Qty." := MinQuantity_L;
                end else begin
                    BinContent_LT."Min. Qty." := MinQuantity_L;
                    BinContent_LT."Max. Qty." := MaxQuantity_L;
                end;
                BinContent_LT.Modify();

            until BinContent_LT.Next() = 0;
        DialogMgt_LC.CloseDialog();
        // ...BEDAV FL 18.03.16
    end;

    [Obsolete('replaced with demo data module', '22.0')]
    procedure Post_Random_WithRequestPage(AskQuestion_P: Boolean)
    var
        MaxNoOfItemVariants_LT: Record "Integer";
        MaxNoOfPostingEntriesPerItemVariant_LT: Record "Integer";
        MaxQtyPerPosting_LT: Record "Integer";
        Item_LT: Record Item;
        ItemJournalLine_LT: Record "Item Journal Line";
        Location_LT: Record Location;
        FilterPageBuilder_L: FilterPageBuilder;
        EntryTypeLbl: Label 'Recording - Entry Type';
        ItemFilterLbl: Label 'Recording - Item filter';
        LocationFilterLbl: Label 'Recording - Location filter';
        LocationMustExistErr: Label 'You must select a location.';
        MaxNumberOfEntriesPerItemVariantErr: Label 'You must enter the max. number of Entries per Item Variant.';
        MaxNumberOfEntriesPerItemVariantLbl: Label 'Recording - Max. number of Entries per Item Variant';
        MaxNumberOfItemsErr: Label 'You must enter the max. quantity per Item posting.';
        MaxNumberOfItemVariantsErr: Label 'You must enter the max. number of Item Variants.';
        MaxNumberOfItemVariantsLbl: Label 'Recording - Max. number of Item Variants';
        MaxQuantityPerPostLbl: Label 'Recording - Max. quantity per posting';
    begin
        FilterPageBuilder_L.AddTable(EntryTypeLbl, Database::"Item Journal Line");
        FilterPageBuilder_L.AddField(EntryTypeLbl, ItemJournalLine_LT."Entry Type");

        FilterPageBuilder_L.AddTable(ItemFilterLbl, Database::Item);
        FilterPageBuilder_L.AddField(ItemFilterLbl, Item_LT."No.");
        FilterPageBuilder_L.AddTable(LocationFilterLbl, Database::Location);
        FilterPageBuilder_L.AddField(LocationFilterLbl, Location_LT.Code);
        FilterPageBuilder_L.AddTable(MaxNumberOfItemVariantsLbl, Database::Integer);
        FilterPageBuilder_L.AddField(MaxNumberOfItemVariantsLbl, MaxNoOfItemVariants_LT.Number);
        FilterPageBuilder_L.AddTable(MaxNumberOfEntriesPerItemVariantLbl, Database::Integer);
        FilterPageBuilder_L.AddField(MaxNumberOfEntriesPerItemVariantLbl, MaxNoOfPostingEntriesPerItemVariant_LT.Number);
        FilterPageBuilder_L.AddTable(MaxQuantityPerPostLbl, Database::Integer);
        FilterPageBuilder_L.AddField(MaxQuantityPerPostLbl, MaxQtyPerPosting_LT.Number);

        if not FilterPageBuilder_L.RunModal() then
            Error('Abbruch');

        ItemJournalLine_LT.SetView(FilterPageBuilder_L.GetView(EntryTypeLbl));
        Evaluate(ItemJournalLine_LT."Entry Type", ItemJournalLine_LT.GetFilter("Entry Type"));
        ItemJournalLine_LT.Validate("Entry Type");

        Item_LT.SetView(FilterPageBuilder_L.GetView(ItemFilterLbl));
        MaxNoOfItemVariants_LT.SetView(FilterPageBuilder_L.GetView(MaxNumberOfItemVariantsLbl));
        MaxNoOfPostingEntriesPerItemVariant_LT.SetView(FilterPageBuilder_L.GetView(MaxNumberOfEntriesPerItemVariantLbl));
        Location_LT.SetView(FilterPageBuilder_L.GetView(LocationFilterLbl));
        MaxQtyPerPosting_LT.SetView(FilterPageBuilder_L.GetView(MaxQuantityPerPostLbl));

        if Location_LT.Count() <> 1 then
            Error(LocationMustExistErr);

        if MaxNoOfItemVariants_LT.Count() <> 1 then
            Error(MaxNumberOfItemVariantsErr);

        if MaxNoOfPostingEntriesPerItemVariant_LT.Count() <> 1 then
            Error(MaxNumberOfEntriesPerItemVariantErr);

        if MaxQtyPerPosting_LT.Count() <> 1 then
            Error(MaxNumberOfItemsErr);

        Location_LT.FindFirst();
        MaxNoOfItemVariants_LT.FindFirst();
        MaxNoOfPostingEntriesPerItemVariant_LT.FindFirst();
        MaxQtyPerPosting_LT.FindFirst();

#pragma warning disable AL0432
        Post_Random(ItemJournalLine_LT."Entry Type", Item_LT, Location_LT.Code, MaxNoOfItemVariants_LT.Number, MaxNoOfPostingEntriesPerItemVariant_LT.Number, MaxQtyPerPosting_LT.Number, true);
#pragma warning restore AL0432
    end;

    [Obsolete('replaced with demo data module', '22.0')]
    procedure Post_Random(EntryType_P: Enum "Item Ledger Entry Type"; var Item_PT: Record Item; LocationCode_P: Code[10]; MaxNoOfItemVariants_P: Integer; MaxNoOfPostsPerItemVariant_P: Integer; MaxInventorQuantityPerPosting_P: Integer; ShowDialog_P: Boolean)
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemVariant_LT: Record "Item Variant";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        a: Integer;
        CountItem_L: Integer;
        i: Integer;
        FormatTxt: Label '''<-%1T>''', Comment = '%1';
        ProcessFinishedMsg: Label 'Processing completed.';
        "Const": Text;
    begin
        CheckTestDatabase();

        if (LocationCode_P = '') or
         (MaxNoOfItemVariants_P < 1) or
         (MaxNoOfPostsPerItemVariant_P < 1)
        then
            exit;

        if MaxInventorQuantityPerPosting_P = 0 then
            MaxInventorQuantityPerPosting_P := 10;
        if ShowDialog_P then begin
            DialogMgt_LC.OpenDialog(CountItem_L, '');
            CountItem_L := Item_PT.Count();
        end;

        if Item_PT.FindSet(false) then
            repeat
                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(Round(CountItem_L / 100, 1));
                for i := 1 to MaxNoOfPostsPerItemVariant_P do begin
                    a := 0;
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
                    if ItemVariant_LT.FindSet(false) then
                        repeat
                            a += 1;

                            Clear(ItemJournalLine_LT);
                            ItemJournalLine_LT.Init();
                            ItemJournalLine_LT."Journal Template Name" := '1';
                            ItemJournalLine_LT."Journal Batch Name" := 'Artikel';
                            ItemJournalLine_LT."Document No." := 'Batch Pos. ' + Format(WorkDate());
                            ItemJournalLine_LT.Validate("Entry Type", EntryType_P);
                            ItemJournalLine_LT.Validate("Item No.", ItemVariant_LT."Item No.");
                            ItemJournalLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                            ItemJournalLine_LT.Validate("Location Code", LocationCode_P);

                            ItemJournalLine_LT.Validate(Quantity, Random(MaxInventorQuantityPerPosting_P)); //Max 10 Qty

                            Const := StrSubstNo(FormatTxt, Random(90));//Zufall 3 Monate zurück
                            ItemJournalLine_LT.Validate("Posting Date", CalcDate(Const, WorkDate()));//Zufall 3 Monate zurück

                            ItemJnlPostLine_LC.Run(ItemJournalLine_LT);

                            if a >= MaxNoOfItemVariants_P then
                                ItemVariant_LT.Find('+');
                        until ItemVariant_LT.Next() = 0;

                end;
            until Item_PT.Next() = 0;
        if ShowDialog_P then
            DialogMgt_LC.CloseDialog();

        if ShowDialog_P then
            Message(ProcessFinishedMsg);
    end;

    [Obsolete('replaced with demo data module', '22.0')]
    procedure PurchOrder_Random(Versuch_P: Text; NoOfDocuments_P: Integer; NoOfLines_P: Integer; MaxRandomQtyPerLine_P: Decimal; LocationCode_P: Code[10]; OrderTypeVariable_P: Code[10]; ItemNo_P: Code[20]; PostPurch_P: Boolean)
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        GetItemVariant_L: Integer;
        I_L: Integer;
        l_L: Integer;
        NextLineNo_L: Integer;
        FormatTxt: Label '''<+%1T>''', Comment = '%1';
        "Const": Text;
    begin
        CheckTestDatabase();

        if NoOfDocuments_P < 1 then
            exit;

        if NoOfLines_P < 1 then
            exit;

        if MaxRandomQtyPerLine_P < 1 then
            exit;


        Item_LT.Get(ItemNo_P);
        Item_LT.TestField("Vendor No.");
        for I_L := 0 to NoOfDocuments_P do begin
            Commit();

            PurchaseHeader_LT.Init();
            PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::Order;
            PurchaseHeader_LT."No." := '';
            PurchaseHeader_LT.Insert(true);

            PurchaseHeader_LT.Validate("Buy-from Vendor No.", Item_LT."Vendor No.");

            Const := StrSubstNo(FormatTxt, Random(60));//Zufall 2 Monate vor
            PurchaseHeader_LT.Validate("Expected Receipt Date", CalcDate(Const, WorkDate()));
            PurchaseHeader_LT."Vendor Order No." := Versuch_P + 'Batch SammBestellung ' + Format(WorkDate());
            PurchaseHeader_LT.Validate("BET FN Order Type Variable", OrderTypeVariable_P);
            PurchaseHeader_LT.Validate("Location Code", LocationCode_P);
            PurchaseHeader_LT.Modify();

            //zeilen anlegen
            Clear(NextLineNo_L);
            for l_L := 1 to NoOfLines_P do begin
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetRange("Item No.", ItemNo_P);

                GetItemVariant_L := Random(ItemVariant_LT.Count());
                ItemVariant_LT.FindFirst();
                ItemVariant_LT.Next(GetItemVariant_L);
                NextLineNo_L := NextLineNo_L + 10000;

                PurchaseLine_LT.Init();
                PurchaseLine_LT."Document Type" := PurchaseHeader_LT."Document Type";
                PurchaseLine_LT."Document No." := PurchaseHeader_LT."No.";
                PurchaseLine_LT."Line No." := NextLineNo_L;
                PurchaseLine_LT.Insert(true);
                PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::Item);
                PurchaseLine_LT.Validate("No.", ItemVariant_LT."Item No.");
                PurchaseLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                PurchaseLine_LT.Validate(Quantity, Random(MaxRandomQtyPerLine_P));
                PurchaseLine_LT.Modify();

            end;
        end;

        if PostPurch_P then begin
            PurchaseHeader_LT.Reset();
            PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Order);
            PurchaseHeader_LT.SetRange("Vendor Order No.", Versuch_P + 'Batch SammBestellung ' + Format(WorkDate()));
            PurchaseHeader_LT.SetRange(Status, PurchaseHeader_LT.Status::Open);
            PurchaseHeader_LT.FindSet();
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(PurchaseHeader_LT.Count(), Versuch_P + 'Bestellungen freigeben');
            repeat
                DialogMgt_LC.UpdateDialog(0);
                Clear(ReleasePurchaseDocument_LC);
                ReleasePurchaseDocument_LC.Run(PurchaseHeader_LT);
                Commit();
            until PurchaseHeader_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();

            Commit();

            PurchaseHeader_LT.Reset();
            PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Order);
            PurchaseHeader_LT.SetRange("Vendor Order No.", Versuch_P + 'Batch SammBestellung ' + Format(WorkDate()));
            PurchaseHeader_LT.SetRange(Status, PurchaseHeader_LT.Status::Released);
            PurchaseHeader_LT.FindSet();
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(PurchaseHeader_LT.Count(), 'Bestellungen buchen');
            repeat
                DialogMgt_LC.UpdateDialog(0);
                PurchaseHeader_LT.Receive := true;

                Clear(BETFNPurchasePostingFuncs);
                BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader_LT);
                Commit();
            until PurchaseHeader_LT.Next() = 0;
        end;

        Commit();
    end;

    [Obsolete('replaced with demo data module', '22.0')]
    procedure SalesOrder_Random(Versuch_P: Text; NoOfDocuments_P: Integer; NoOfLines_P: Integer; MaxRandomQtyPerLine_P: Decimal; CustomerNo_P: Code[20]; LocationCode_P: Code[10]; OrderTypeVariable_P: Code[10]; ItemNo_P: Code[20]; CreateWhseShpt_P: Boolean; PostSale_P: Boolean)
    var
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        GetSourceDocOutbound_LC: Codeunit "Get Source Doc. Outbound";
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
        FinCustomer_L: Integer;
        FindCustomer_L: Integer;
        GetItemVariant_L: Integer;
        I_L: Integer;
        l_L: Integer;
        NextLineNo_L: Integer;
        FormatTxt: Label '''<+%1T>''', Comment = '%1';
        "Const": Text;
    begin
        CheckTestDatabase();

        if NoOfDocuments_P < 1 then
            exit;

        if NoOfLines_P < 1 then
            exit;

        if MaxRandomQtyPerLine_P < 1 then
            exit;

        if CreateWhseShpt_P and PostSale_P then
            Error('WA Erstellung und Buchung Auftrag können nicht zusammen gesetzt werden.');


        Item_LT.Get(ItemNo_P);
        Item_LT.TestField("Vendor No.");
        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(500, 'Aufträge erstellen');
        for I_L := 0 to NoOfDocuments_P do begin
            Commit();
            DialogMgt_LC.UpdateDialog(0);
            SalesHeader_LT.Init();
            SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::Order;
            SalesHeader_LT."No." := '';
            SalesHeader_LT.Insert(true);

            if CustomerNo_P <> '' then
                Customer_LT.Get(CustomerNo_P)
            else begin
                FindCustomer_L := Random(5);
                Customer_LT.Reset();
                Customer_LT.FindFirst();
                Customer_LT.Next(FinCustomer_L);
            end;
            SalesHeader_LT.Validate("Sell-to Customer No.", Customer_LT."No.");
            SalesHeader_LT.Validate("BET FN Order Type Variable", OrderTypeVariable_P);
            Const := StrSubstNo(FormatTxt, Random(60));//Zufall 2 Monate vor
            SalesHeader_LT.Validate("Location Code", LocationCode_P);
            SalesHeader_LT.Validate("Shipment Date", CalcDate(Const, WorkDate()));
            SalesHeader_LT."External Document No." := Versuch_P + 'Batch SammAuftrag ' + Format(WorkDate());
            SalesHeader_LT.Ship := true;
            SalesHeader_LT.Modify();

            //zeilen anlegen
            Clear(NextLineNo_L);
            for l_L := 1 to NoOfLines_P do begin
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetRange("Item No.", ItemNo_P);

                GetItemVariant_L := Random(ItemVariant_LT.Count());
                ItemVariant_LT.FindFirst();
                ItemVariant_LT.Next(GetItemVariant_L);
                NextLineNo_L := NextLineNo_L + 10000;

                SalesLine_LT.Init();
                SalesLine_LT."Document Type" := SalesHeader_LT."Document Type";
                SalesLine_LT."Document No." := SalesHeader_LT."No.";
                SalesLine_LT."Line No." := NextLineNo_L;
                SalesLine_LT.Insert(true);
                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.Validate("No.", ItemVariant_LT."Item No.");
                SalesLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                SalesLine_LT.Validate(Quantity, Random(MaxRandomQtyPerLine_P));
                SalesLine_LT.Validate("Unit Price", 3);
                SalesLine_LT.Validate("Qty. to Ship", SalesLine_LT.Quantity);
                SalesLine_LT.Modify();

            end;

            if CreateWhseShpt_P then begin
                ReleaseSalesDocument_LC.PerformManualRelease(SalesHeader_LT);
                GetSourceDocOutbound_LC.CreateFromSalesOrderHideDialog(SalesHeader_LT);
            end;
        end;
        DialogMgt_LC.CloseDialog();
        Commit();

        if PostSale_P then begin
            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
            SalesHeader_LT.SetRange("External Document No.", Versuch_P + 'Batch SammAuftrag ' + Format(WorkDate()));
            SalesHeader_LT.SetRange(Status, SalesHeader_LT.Status::Open);
            //SalesHeader_LT.SetFilter("Outstanding Order Qty. Item",'>%1',0);
            SalesHeader_LT.FindSet();
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(SalesHeader_LT.Count(), 'Aufträge freigeben');
            repeat
                DialogMgt_LC.UpdateDialog(0);
                Clear(ReleaseSalesDocument_LC);
                ReleaseSalesDocument_LC.Run(SalesHeader_LT);
                Commit();
            until SalesHeader_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
            Commit();

            SalesHeader_LT.Reset();
            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
            SalesHeader_LT.SetRange("External Document No.", Versuch_P + 'Batch SammAuftrag ' + Format(WorkDate()));
            SalesHeader_LT.SetRange(Status, SalesHeader_LT.Status::Released);
            //!!SalesHeader_LT.SetFilter("Outstanding Order Qty. Item",'>%1',0);
            SalesHeader_LT.FindSet();
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(SalesHeader_LT.Count(), 'Aufträge buchen');
            repeat
                DialogMgt_LC.UpdateDialog(0);

                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);
                Commit();
            until SalesHeader_LT.Next() = 0;

        end;

        Commit();
    end;

    [Obsolete('replaced with demo data module', '22.0')]
    procedure PostedSales_Random(ItemNo_P: Code[20])
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemVariant_LT: Record "Item Variant";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        i_L: Integer;
        FormatTxt: Label '''<-%1T>''', Comment = '%1';
        "Const": Text;
    begin

        for i_L := 0 to 30 do begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
            ItemVariant_LT.FindSet();
            repeat

                ItemJournalLine_LT.Init();
                ItemJournalLine_LT."Journal Template Name" := '1';
                ItemJournalLine_LT."Journal Batch Name" := 'Artikel';
                ItemJournalLine_LT."Document No." := 'Batch Sale ' + Format(WorkDate());
                ItemJournalLine_LT.Validate("Entry Type", ItemJournalLine_LT."Entry Type"::Sale);
                ItemJournalLine_LT.Validate("Item No.", ItemVariant_LT."Item No.");
                ItemJournalLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                ItemJournalLine_LT.Validate("Location Code", '2801');

                ItemJournalLine_LT.Validate(Quantity, Random(3)); //Max 3 Qty

                Const := StrSubstNo(FormatTxt, Random(90));//Zufall 3 Monate zurück
                ItemJournalLine_LT.Validate("Posting Date", CalcDate(Const, WorkDate()));//Zufall 3 Monate zurück

                ItemJnlPostLine_LC.Run(ItemJournalLine_LT);

            until ItemVariant_LT.Next() = 0;
        end;
    end;

    local procedure GetRandomValue(Length_P: Integer; DataType_P: Code[1]) Return_L: Text
    begin
        if Length_P <= 0 then
            exit;
        if Length_P > 1000 then
            Length_P := 1000;
        while StrLen(Return_L) < Length_P do
            case DataType_P of
                'A':
                    Return_L := Return_L + DelChr(CreateGuid(), '=', '{} -');                              // alphanumerisch (Zahlen und ABCDEF)
                'N':
                    Return_L := Return_L + DelChr(CreateGuid(), '=', '{} -ABCDEF');                        // numerisch
                'C':
                    Return_L := Return_L + ConvertGuidToChar();                                          // alphanumerisch nur Buchstaben
                else
                    Return_L := Return_L + Format(CreateGuid());
            end;
        Return_L := CopyStr(Return_L, 1, Length_P);
        StyleText := Format(MyStyleVar);
    end;

    local procedure ConvertGuidToChar() Return_L: Text
    var
        ThisChar_L: Char;
        i_L: Integer;
        Int_L: Integer;
        GuidText_L: Text;
    begin
        GuidText_L := DelChr(CreateGuid(), '=', '{} -');
        for i_L := 1 to StrLen(GuidText_L) do
            if Evaluate(Int_L, Format(GuidText_L[i_L])) then begin
                Randomize();
                case Random(2) of
                    1:
                        ThisChar_L := 65 + Int_L + Random(16);
                    2:
                        ThisChar_L := 97 + Int_L + Random(16);
                end;
                Return_L := Return_L + Format(ThisChar_L);
            end else begin
                Randomize();
                case Random(2) of
                    1:
                        Return_L := Return_L + Format(GuidText_L[i_L]);
                    2:
                        Return_L := Return_L + LowerCase(Format(GuidText_L[i_L]));
                end;
            end;
    end;

    local procedure "Würfeln"(var Zufallswert_P: Text)
    begin
        Randomize();
        MyStyleVar := Random(10) - 1;
        Randomize();
        Länge := Random(50);
        Randomize();
        Datenart := Random(3) - 1;

        Zufallswert_P := GetRandomValue(Länge, Format(Datenart));
    end;
}

