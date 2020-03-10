codeunit 5407545 "Webshop Release Mgt."
{
    // BE.Commerce
    // BEDAV SF 17.04.15 Filter
    // beterna CLI 05.11.2018 #1062 Key CheckPicture


    trigger OnRun()
    begin
        CheckRelease();   // für NAS
    end;

    var
        IsEmptyLbl: Label '%1 is empty.';
        NoItemVariantsMarkedForWebshopMsg: Label 'No Item Variants marked for Webshop.';
        ItemLongDescriptionLbl: Label 'Item Long Description';
        ItemShortDescriptionLbl: Label 'Item Short Description';

    [Scope('OnPrem')]
    procedure CheckRelease()
    var
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        CheckItemsLbl: Label 'Check Items';
    begin
        Item_LT.Reset();
        Item_LT.SetRange("Webshop Item", true);
        if Item_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(Item_LT.Count(), CheckItemsLbl);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                CheckSingleItem(Item_LT, false);
            until Item_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckSingleItem(Item_PT: Record Item; SingleCall_P: Boolean)
    var
        WebshopItemSelection_LT: Record "Webshop Item Selection";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        CheckItemsLbl: Label 'Check Items';
        StartReleaseOfItemQst: Label 'Do you want to start the release of item %1 for the webshop?\Continue.', Comment = '%1';
        CancelledByUserErr: Label 'Cancelled by User.';
        ReleaseProcessedMsg: Label 'Release is being processed.';
    begin
        if SingleCall_P then
            if not Confirm(StartReleaseOfItemQst, false, Item_PT."No.") then
                Error(CancelledByUserErr);

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
        WebshopItemSelection_LT.SetRange("Source Code 1", Item_PT."No.");
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if WebshopItemSelection_LT.FindSet() then begin

            if SingleCall_P then
                DialogMgt_LC.OpenDialog(WebshopItemSelection_LT.Count(), CheckItemsLbl);

            repeat
                if SingleCall_P then
                    DialogMgt_LC.UpdateDialog(0);

                CheckItemPerWebshopChannel(WebshopItemSelection_LT, SingleCall_P);

            until WebshopItemSelection_LT.Next() = 0;

            if SingleCall_P then
                DialogMgt_LC.CloseDialog();

        end;

        if SingleCall_P then
            Message(ReleaseProcessedMsg);
    end;

    [Scope('OnPrem')]
    procedure CheckItemPerWebshopChannel(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; SingleCall_P: Boolean)
    var
        WebshopItemSelectionVariant_LT: Record "Webshop Item Selection";
        ItemError_LTT: Record Item temporary;
        ItemVariantError_LTT: Record "Item Variant" temporary;
        ColoursAssigned_LTT: Record "Colours Assigned" temporary;
        WebshopItemSelectionColour_LT: Record "Webshop Item Selection";
        Item_LT: Record Item;
        WebshopDailySalesPriceMgt_LC: Codeunit "Webshop Daily Sales Price Mgt.";
        WebshopAvailabilityMgt_LC: Codeunit "Webshop Availability Mgt.";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        Modify_L: Boolean;
        ErrorExist_L: Boolean;
    begin
        SetCheckedToOldJournalEntries(WebshopItemSelectionItem_PT);

        // Variantenzeilen in der Webshop Selection
        Clear(WebshopItemSelectionVariant_LT);
        WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
        WebshopItemSelectionVariant_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Source Code 1");
        WebshopItemSelectionVariant_LT.SetRange("Webshop Item", true);    // nur Webshop-Varianten prüfen
        WebshopItemSelectionVariant_LT.SetRange("Manually Reset Released", false); //BEDAV SF 17.04.15 //Zurückgesetzte müssen nicht geprüft werden
        if WebshopItemSelectionVariant_LT.IsEmpty() then begin
            if SingleCall_P then
                Message(NoItemVariantsMarkedForWebshopMsg);
            exit;
        end;

        ErrorExist_L := false;

        // Prüfung der Marke
        CheckBrand(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung der Saison
        CheckSeason(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung der Beschreibung
        // CheckDescription(WebshopItemSelectionItem_PT,WebshopItemSelectionVariant_LT,ErrorExist_L,ItemError_LTT,ItemVariantError_LTT);

        // Prüfung Default Store Category
        CheckAssignedWebshopCategory(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung Meta-Titel
        CheckMetaTitel(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung Kurzbeschreibung
        CheckShortDescription(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung Langbeschreibung
        CheckLongDescription(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung Preise
        CheckSalesPrices(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung Bilder
        CheckPicture(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        // Prüfung Webshop-Farbschreibung
        CheckWebshopColourDescription(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, ItemError_LTT, ItemVariantError_LTT);

        //Freigabe setzen
        WebshopItemSelectionVariant_LT.FindSet();
        repeat
            Clear(Modify_L);
            if not ItemVariantError_LTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT."Variant Code") then begin   // Variante hat keinen Fehler
                                                                                                                                                   //Nur freigeben, wenn Freigabe nicht zurückgesetzt wurde
                if (not WebshopItemSelectionVariant_LT."Manually Reset Released") and (WebshopItemSelectionVariant_LT."Release as from date" <= WorkDate()) then begin
                    if WebshopItemSelectionVariant_LT."First Released Date" = 0D then begin
                        WebshopItemSelectionVariant_LT."First Released Date" := WorkDate();
                        Modify_L := true;
                    end;
                    if not WebshopItemSelectionVariant_LT.Released then begin
                        Modify_L := true;
                        WebshopItemSelectionVariant_LT.Released := true;
                    end;
                end else
                    if WebshopItemSelectionVariant_LT.Released then begin
                        Modify_L := true;
                        WebshopItemSelectionVariant_LT.Released := false;
                    end;
            end else    // Fehler
                if WebshopItemSelectionVariant_LT.Released then begin
                    Modify_L := true;
                    WebshopItemSelectionVariant_LT.Released := false;
                end;
            if Modify_L then begin
                WebshopItemSelectionVariant_LT.Modify(true);
                WebshopMgt_LC.SetUpdateItem(WebshopItemSelectionItem_PT."Item No.", WebshopItemSelectionItem_PT."Webshop Channel Code");

                if WebshopItemSelectionVariant_LT.Released then begin
                    if WebshopDailySalesPriceMgt_LC.CalcItemVariantSelection(WebshopItemSelectionVariant_LT) then begin
                        Clear(WebshopMgt_LC);
                        WebshopMgt_LC.SetUpdatePrice(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT."Webshop Channel Code");
                    end;

                    Clear(WebshopAvailabilityMgt_LC);
                    Item_LT.Get(WebshopItemSelectionVariant_LT."Item No.");
                    WebshopAvailabilityMgt_LC.CalcSingleWebshopItemAvailability(Item_LT, true, false, WebshopItemSelectionColour_LT."Variant Code");

                end;
            end;

            if not ColoursAssigned_LTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT.Colour) then begin
                ColoursAssigned_LTT.Init();
                ColoursAssigned_LTT."Item No." := WebshopItemSelectionVariant_LT."Item No.";
                ColoursAssigned_LTT."Colour Code" := WebshopItemSelectionVariant_LT.Colour;
                ColoursAssigned_LTT."NOS Starting Date" := WebshopItemSelectionVariant_LT."First Released Date";
                ColoursAssigned_LTT.NOS := WebshopItemSelectionVariant_LT.Released;
                ColoursAssigned_LTT.Insert();
            end else begin
                if WebshopItemSelectionVariant_LT."First Released Date" < ColoursAssigned_LTT."NOS Starting Date" then
                    ColoursAssigned_LTT."NOS Starting Date" := WebshopItemSelectionVariant_LT."First Released Date";
                if WebshopItemSelectionVariant_LT.Released then
                    ColoursAssigned_LTT.NOS := WebshopItemSelectionVariant_LT.Released;
                ColoursAssigned_LTT.Modify();
            end;

        until WebshopItemSelectionVariant_LT.Next() = 0;

        //Da in Fkt. SetUpdateItem Sent to Shop auf false zurück gesetzt wird!! Muss dieser Datensatz neu geholt werden!
        WebshopItemSelectionItem_PT.Get(WebshopItemSelectionItem_PT."Webshop Channel Code",
                                        WebshopItemSelectionItem_PT."Source Type",
                                        WebshopItemSelectionItem_PT."Source Code 1",
                                        WebshopItemSelectionItem_PT."Source Code 2",
                                        WebshopItemSelectionItem_PT."Source Code 3");

        WebshopItemSelectionItem_PT."First Released Date" := 0D;
        WebshopItemSelectionItem_PT.Released := false;

        if ColoursAssigned_LTT.FindSet() then
            repeat
                WebshopItemSelectionColour_LT.Get(WebshopItemSelectionItem_PT."Webshop Channel Code", Database::"Colours Assigned", ColoursAssigned_LTT."Item No.", ColoursAssigned_LTT."Colour Code", '');
                WebshopItemSelectionColour_LT."First Released Date" := ColoursAssigned_LTT."NOS Starting Date";
                WebshopItemSelectionColour_LT.Released := ColoursAssigned_LTT.NOS;
                WebshopItemSelectionColour_LT.Modify();

                // BEDAV BE.Commerce 08.01.15  IF (WebshopItemSelectionItem_PT."First Released Date" = 0D) OR (ColoursAssigned_LTT."NOS Starting Date" < WebshopItemSelectionItem_PT."First Released Date") THEN
                if (WebshopItemSelectionItem_PT."First Released Date" = 0D) or ((ColoursAssigned_LTT."NOS Starting Date" < WebshopItemSelectionItem_PT."First Released Date") and (ColoursAssigned_LTT."NOS Starting Date" <> 0D)) then
                    // BEDAV BE.Commerce 08.01.
                    WebshopItemSelectionItem_PT."First Released Date" := ColoursAssigned_LTT."NOS Starting Date";
                if ColoursAssigned_LTT.NOS then
                    WebshopItemSelectionItem_PT.Released := ColoursAssigned_LTT.NOS;
            until ColoursAssigned_LTT.Next() = 0;

        WebshopItemSelectionItem_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CheckBrand(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        if Item_LT.Brand = '' then begin
            ErrorText_L := StrSubstNo(IsEmptyLbl, Item_LT.FieldCaption(Brand));
            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                      Item_LT."No.",
                                                      0,              // Source Type 0 = Artikel
                                                      '',             // Source No.
                                                      ErrorText_L,
                                                      Database::Brand,
                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                      '');
            ErrorExist_P := true;
            if not ItemError_PTT.Get(Item_LT."No.") then begin
                ItemError_PTT := Item_LT;
                ItemError_PTT.Insert();
            end;
            WebshopItemSelectionVariant_PT.FindSet();
            repeat
                if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                    ItemVariantError_PTT.Init();
                    ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                    ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                    ItemVariantError_PTT.Insert();
                end;
            until WebshopItemSelectionVariant_PT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckSeason(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        if Item_LT.Season = '' then begin
            ErrorText_L := StrSubstNo(IsEmptyLbl, Item_LT.FieldCaption(Season));
            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                      Item_LT."No.",
                                                      0,              // Source Type 0 = Artikel
                                                      '',             // Source No.
                                                      ErrorText_L,
                                                      Database::Season,
                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                      '');
            ErrorExist_P := true;
            if not ItemError_PTT.Get(Item_LT."No.") then begin
                ItemError_PTT := Item_LT;
                ItemError_PTT.Insert();
            end;
            WebshopItemSelectionVariant_PT.FindSet();
            repeat
                if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                    ItemVariantError_PTT.Init();
                    ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                    ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                    ItemVariantError_PTT.Insert();
                end;
            until WebshopItemSelectionVariant_PT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckDescription(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        if Item_LT.Description = '' then begin
            ErrorText_L := StrSubstNo(IsEmptyLbl, Item_LT.FieldCaption(Description));
            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                      Item_LT."No.",
                                                      0,              // Source Type 0 = Artikel
                                                      '',             // Source No.
                                                      ErrorText_L,
                                                      Database::Item,
                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                      '');
            ErrorExist_P := true;
            if not ItemError_PTT.Get(Item_LT."No.") then begin
                ItemError_PTT := Item_LT;
                ItemError_PTT.Insert();
            end;
            WebshopItemSelectionVariant_PT.FindSet();
            repeat
                if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                    ItemVariantError_PTT.Init();
                    ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                    ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                    ItemVariantError_PTT.Insert();
                end;
            until WebshopItemSelectionVariant_PT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckAssignedWebshopCategory(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        WebshopCategoryAssigned_LT: Record "Webshop Category Assigned";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        WebshopCategoryAssigned_LT.Reset();
        WebshopCategoryAssigned_LT.SetRange("Item No.", WebshopItemSelectionItem_PT."Item No.");
        WebshopCategoryAssigned_LT.SetRange("Webshop Channel Code", WebshopItemSelectionItem_PT."Webshop Channel Code");
        if WebshopCategoryAssigned_LT.IsEmpty() then begin
            ErrorText_L := StrSubstNo(IsEmptyLbl, WebshopCategoryAssigned_LT.TableCaption());
            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                      Item_LT."No.",
                                                      0,              // Source Type 0 = Artikel
                                                      '',             // Source No.
                                                      ErrorText_L,
                                                      Database::"Webshop Category",
                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                      '');
            ErrorExist_P := true;
            if not ItemError_PTT.Get(Item_LT."No.") then begin
                ItemError_PTT := Item_LT;
                ItemError_PTT.Insert();
            end;
            WebshopItemSelectionVariant_PT.FindSet();
            repeat
                if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                    ItemVariantError_PTT.Init();
                    ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                    ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                    ItemVariantError_PTT.Insert();
                end;
            until WebshopItemSelectionVariant_PT.Next() = 0;

        end;
    end;

    [Scope('OnPrem')]
    procedure CheckMetaTitel(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        WebshopPropertiesAssigned_LT: Record "Webshop Properties Assigned";
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
        MetaTitleTxt: Label 'Meta Title';
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"Webshop Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::Language);
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then
            repeat

                if WebshopTextMgt_LC.GetMetaTitle(Item_LT, WebshopPropertiesAssigned_LT."Destination Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code") = '' then begin
                    ErrorText_L := StrSubstNo(IsEmptyLbl, MetaTitleTxt);
                    WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                              Item_LT."No.",
                                                              0,              // Source Type 0 = Artikel
                                                              '',             // Source No.
                                                              ErrorText_L,
                                                              Database::Item,
                                                              WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                              WebshopPropertiesAssigned_LT."Destination Code 1");   // Sprache
                    ErrorExist_P := true;
                    if not ItemError_PTT.Get(Item_LT."No.") then begin
                        ItemError_PTT := Item_LT;
                        ItemError_PTT.Insert();
                    end;
                    WebshopItemSelectionVariant_PT.FindSet();
                    repeat
                        if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                            ItemVariantError_PTT.Init();
                            ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                            ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                            ItemVariantError_PTT.Insert();
                        end;
                    until WebshopItemSelectionVariant_PT.Next() = 0;
                end;
            until WebshopPropertiesAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckShortDescription(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        WebshopPropertiesAssigned_LT: Record "Webshop Properties Assigned";
        TableTranslation_LT: Record "Table Translation";
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"Webshop Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::Language);
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then
            repeat

                if not WebshopTextMgt_LC.GetText(Item_LT, '', WebshopPropertiesAssigned_LT."Destination Code 1", 6, WebshopItemSelectionItem_PT."Webshop Channel Code", TableTranslation_LT) then begin
                    ErrorText_L := StrSubstNo(IsEmptyLbl, ItemShortDescriptionLbl);
                    WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                              Item_LT."No.",
                                                              0,              // Source Type 0 = Artikel
                                                              '',             // Source No.
                                                              ErrorText_L,
                                                              Database::Item,
                                                              WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                              WebshopPropertiesAssigned_LT."Destination Code 1");   // Sprache
                    ErrorExist_P := true;
                    if not ItemError_PTT.Get(Item_LT."No.") then begin
                        ItemError_PTT := Item_LT;
                        ItemError_PTT.Insert();
                    end;
                    WebshopItemSelectionVariant_PT.FindSet();
                    repeat
                        if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                            ItemVariantError_PTT.Init();
                            ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                            ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                            ItemVariantError_PTT.Insert();
                        end;
                    until WebshopItemSelectionVariant_PT.Next() = 0;
                end;

            until WebshopPropertiesAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckLongDescription(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        TableTranslation_LT: Record "Table Translation";
        WebshopPropertiesAssigned_LT: Record "Webshop Properties Assigned";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"Webshop Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::Language);
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then
            repeat

                if not WebshopTextMgt_LC.GetText(Item_LT, '', WebshopPropertiesAssigned_LT."Destination Code 1", 7, WebshopItemSelectionItem_PT."Webshop Channel Code", TableTranslation_LT) then begin
                    ErrorText_L := StrSubstNo(IsEmptyLbl, ItemLongDescriptionLbl);
                    WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                              Item_LT."No.",
                                                              0,              // Source Type 0 = Artikel
                                                              '',             // Source No.
                                                              ErrorText_L,
                                                              Database::Item,
                                                              WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                              WebshopPropertiesAssigned_LT."Destination Code 1");   // Sprache
                    ErrorExist_P := true;
                    if not ItemError_PTT.Get(Item_LT."No.") then begin
                        ItemError_PTT := Item_LT;
                        ItemError_PTT.Insert();
                    end;
                    WebshopItemSelectionVariant_PT.FindSet();
                    repeat
                        if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                            ItemVariantError_PTT.Init();
                            ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                            ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                            ItemVariantError_PTT.Insert();
                        end;
                    until WebshopItemSelectionVariant_PT.Next() = 0;
                end;
            until WebshopPropertiesAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckSalesPrices(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        ItemEventJournal_LT: Record "Item Event Journal";
        SalesLine_LTT: Record "Sales Line" temporary;
        ItemVariant_LT: Record "Item Variant";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        WebshopPropertiesAssigned_LT: Record "Webshop Properties Assigned";
        Item_LT: Record Item;
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
        ErrorText_L: Text[100];
        PriceGroupLbl: Label ' Price Group %1', Comment = '%1';
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"Webshop Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Customer Price Group");
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then    // für alle dem Kanal zugeordneten Preisgruppen
            repeat
                CustomerPriceGroup_LT.Get(WebshopPropertiesAssigned_LT."Destination Code 1");

                WebshopItemSelectionVariant_PT.FindSet();
                repeat

                    ItemVariant_LT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code");
                    Clear(SalesPriceCalcMgt_LC);
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LTT,
                                                          '',//Customer
                                                          WebshopItemSelectionVariant_PT."Item No.",
                                                          ItemVariant_LT,
                                                          CustomerPriceGroup_LT."Currency Code",//Currency
                                                          '',//Season
                                                          CustomerPriceGroup_LT.Code,
                                                          WorkDate());

                    if SalesLine_LTT."Unit Price" <= 0 then begin
                        ErrorText_L := StrSubstNo(IsEmptyLbl, SalesLine_LTT.FieldCaption("Unit Price")) + StrSubstNo(PriceGroupLbl, CustomerPriceGroup_LT.Code);
                        WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                                  Item_LT."No.",
                                                                  2,                    // Source Type 2 = Variante
                                                                  ItemVariant_LT.Code,  // Source No.
                                                                  ErrorText_L,
                                                                  Database::"Sales Price",
                                                                  WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                                  '');   // Sprache
                        ErrorExist_P := true;

                        if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT."Variant Code") then begin
                            ItemVariantError_PTT.Init();
                            ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                            ItemVariantError_PTT.Code := WebshopItemSelectionVariant_PT."Variant Code";
                            ItemVariantError_PTT.Insert();
                        end;

                        if not ItemError_PTT.Get(Item_LT."No.") then begin
                            ItemError_PTT := Item_LT;
                            ItemError_PTT.Insert();
                        end;

                    end;

                until WebshopItemSelectionVariant_PT.Next() = 0;
            until WebshopPropertiesAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckPicture(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        ColoursAssigned_LLT: Record "Colours Assigned" temporary;
        FashionDocument_LT: Record "Fashion Document";
        WebshopItemSelectionVariant_LT: Record "Webshop Item Selection";
        WebshopPropertiesAssigned_LT: Record "Webshop Properties Assigned";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        // Alle Farben der Webshop-Varianten
        WebshopItemSelectionVariant_PT.FindSet();
        repeat
            if not ColoursAssigned_LLT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT.Colour) then begin
                ColoursAssigned_LLT.Init();
                ColoursAssigned_LLT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                ColoursAssigned_LLT."Colour Code" := WebshopItemSelectionVariant_PT.Colour;
                ColoursAssigned_LLT.Insert();
            end;
        until WebshopItemSelectionVariant_PT.Next() = 0;

        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"Webshop Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Attachment Type");
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then    // für alle dem Kanal zugeordneten Dateianhangstypen
            repeat

                if ColoursAssigned_LLT.FindSet() then
                    repeat
                        FashionDocument_LT.Reset();
                        FashionDocument_LT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");  // beterna CLI 05.11.2018 #1062
                        FashionDocument_LT.SetRange("Source Table", Database::"Colours Assigned");
                        FashionDocument_LT.SetRange("Source Field 1", ColoursAssigned_LLT."Item No.");
                        FashionDocument_LT.SetRange("Source Field 2", ColoursAssigned_LLT."Colour Code");
                        FashionDocument_LT.SetRange("Attachment Type", WebshopPropertiesAssigned_LT."Destination Code 1");
                        if FashionDocument_LT.IsEmpty() then begin
                            ErrorText_L := StrSubstNo(IsEmptyLbl, FashionDocument_LT.TableCaption() + ' Bild für Dateianhangstyp ' + WebshopPropertiesAssigned_LT."Destination Code 1");
                            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                                      ColoursAssigned_LLT."Item No.",
                                                                      1,                                  // Source Type 1 = Farbe
                                                                      ColoursAssigned_LLT."Colour Code",  // Source No.
                                                                      ErrorText_L,
                                                                      Database::Attachment,
                                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                                      '');   // Sprache
                            ErrorExist_P := true;

                            // alle Varianten zur Farbe
                            Clear(WebshopItemSelectionVariant_LT);
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", WebshopItemSelectionItem_PT."Webshop Channel Code");
                            WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                            WebshopItemSelectionVariant_LT.SetRange("Source Code 1", ColoursAssigned_LLT."Item No.");
                            WebshopItemSelectionVariant_LT.SetRange(Colour, ColoursAssigned_LLT."Colour Code");
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Item", true);    // nur Webshop-Varianten prüfen

                            if WebshopItemSelectionVariant_LT.FindSet() then
                                repeat
                                    if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT."Variant Code") then begin
                                        ItemVariantError_PTT.Init();
                                        ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_LT."Item No.";
                                        ItemVariantError_PTT.Code := WebshopItemSelectionVariant_LT."Variant Code";
                                        ItemVariantError_PTT.Insert();
                                    end;
                                until WebshopItemSelectionVariant_LT.Next() = 0;
                            if not ItemError_PTT.Get(Item_LT."No.") then begin
                                ItemError_PTT := Item_LT;
                                ItemError_PTT.Insert();
                            end;
                        end;
                    until ColoursAssigned_LLT.Next() = 0;

            until WebshopPropertiesAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CheckWebshopColourDescription(WebshopItemSelectionItem_PT: Record "Webshop Item Selection"; var WebshopItemSelectionVariant_PT: Record "Webshop Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "Item Event Journal";
        ColoursAssigned_LLT: Record "Colours Assigned" temporary;
        ColoursAssigned_LT: Record "Colours Assigned";
        WebshopItemSelectionVariant_LT: Record "Webshop Item Selection";
        WebshopPropertiesAssigned_LT: Record "Webshop Properties Assigned";
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        ErrorText_L: Text[100];
        WebshopDescriptionLbl: Label 'Webshop Description';
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        // Alle Farben der Webshop-Varianten
        WebshopItemSelectionVariant_PT.FindSet();
        repeat
            if not ColoursAssigned_LLT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT.Colour) then begin
                ColoursAssigned_LLT.Init();
                ColoursAssigned_LLT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                ColoursAssigned_LLT."Colour Code" := WebshopItemSelectionVariant_PT.Colour;
                ColoursAssigned_LLT.Insert();
            end;
        until WebshopItemSelectionVariant_PT.Next() = 0;

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"Webshop Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::Language);
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then
            repeat

                if ColoursAssigned_LLT.FindSet() then
                    repeat
                        ColoursAssigned_LT.Get(ColoursAssigned_LLT."Item No.", ColoursAssigned_LLT."Colour Code");
                        if WebshopTextMgt_LC.GetWebshopDescription(Database::"Colours Assigned",
                                                                   ColoursAssigned_LT."Item No.",
                                                                   ColoursAssigned_LT."Colour Code",
                                                                   '',
                                                                   WebshopPropertiesAssigned_LT."Destination Code 1",
                                                                   ColoursAssigned_LT.FieldNo("Colour Description")) = '' then begin

                            ErrorText_L := StrSubstNo(IsEmptyLbl, WebshopDescriptionLbl + ' Farbe');
                            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                                      ColoursAssigned_LLT."Item No.",
                                                                      1,                                  // Source Type 1 = Farbe
                                                                      ColoursAssigned_LLT."Colour Code",  // Source No.
                                                                      ErrorText_L,
                                                                      Database::"Colours Assigned",
                                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                                      WebshopPropertiesAssigned_LT."Destination Code 1");   // Sprache
                            ErrorExist_P := true;

                            // Fehlerhafte Varianten markieren
                            Clear(WebshopItemSelectionVariant_LT);
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", WebshopItemSelectionItem_PT."Webshop Channel Code");
                            WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                            WebshopItemSelectionVariant_LT.SetRange("Source Code 1", ColoursAssigned_LLT."Item No.");
                            WebshopItemSelectionVariant_LT.SetRange(Colour, ColoursAssigned_LLT."Colour Code");
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Item", true);    // nur Webshop-Varianten prüfen

                            if WebshopItemSelectionVariant_LT.FindSet() then
                                repeat
                                    if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT."Variant Code") then begin
                                        ItemVariantError_PTT.Init();
                                        ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_LT."Item No.";
                                        ItemVariantError_PTT.Code := WebshopItemSelectionVariant_LT."Variant Code";
                                        ItemVariantError_PTT.Insert();
                                    end;
                                until WebshopItemSelectionVariant_LT.Next() = 0;

                            if not ItemError_PTT.Get(Item_LT."No.") then begin
                                ItemError_PTT := Item_LT;
                                ItemError_PTT.Insert();
                            end;
                        end;
                    until ColoursAssigned_LLT.Next() = 0;
            until WebshopPropertiesAssigned_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure ResetLineStatus(var ItemEventJournal_PT: Record "Item Event Journal")
    var
        ItemEventJournal_LT: Record "Item Event Journal";
    begin
        if ItemEventJournal_PT.FindSet(true, false) then
            repeat
                ItemEventJournal_LT.Get(ItemEventJournal_PT."Event No.");
                ItemEventJournal_LT.Checked := false;
                ItemEventJournal_LT.Modify();
            until ItemEventJournal_LT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure SetLineStatusToChecked(var ItemEventJournal_PT: Record "Item Event Journal")
    var
        ItemEventJournal_LT: Record "Item Event Journal";
    begin
        if ItemEventJournal_PT.FindSet(true, false) then
            repeat
                ItemEventJournal_LT.Get(ItemEventJournal_PT."Event No.");
                ItemEventJournal_LT.Checked := true;
                ItemEventJournal_LT.Modify();
            until ItemEventJournal_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetCheckedToOldJournalEntries(WebshopItemSelection_PT: Record "Webshop Item Selection")
    var
        ItemEventJournal_LT: Record "Item Event Journal";
    begin
        Clear(ItemEventJournal_LT);
        ItemEventJournal_LT.SetCurrentKey("Item No.", Checked);
        ItemEventJournal_LT.SetRange("Item No.", WebshopItemSelection_PT."Item No.");
        ItemEventJournal_LT.SetRange("Webshop Channel Code", WebshopItemSelection_PT."Webshop Channel Code");
        ItemEventJournal_LT.SetRange(Checked, false);
        SetLineStatusToChecked(ItemEventJournal_LT);
    end;
}

