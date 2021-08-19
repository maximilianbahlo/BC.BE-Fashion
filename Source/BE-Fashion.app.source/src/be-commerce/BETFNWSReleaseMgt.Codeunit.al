/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407545 "BET FN WS Release Mgt"
{
    // [be-commerce]
    // BEDAV SF 17.04.15 Filter
    // beterna CLI 05.11.2018 #1062 Key CheckPicture


    trigger OnRun()
    begin
        CheckRelease();   // für NAS
    end;

    var
        IsEmptyLbl: Label '%1 is empty.', Comment = '%1';
        NoItemVariantsMarkedForWebshopMsg: Label 'No Item Variants marked for Webshop.';
        ItemLongDescriptionLbl: Label 'Item Long Description';
        ItemShortDescriptionLbl: Label 'Item Short Description';

    procedure CheckRelease()
    var
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CheckItemsLbl: Label 'Check Items';
    begin
        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        if Item_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(Item_LT.Count(), CheckItemsLbl);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                CheckSingleItem(Item_LT, false);
            until Item_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CheckSingleItem(Item_PT: Record Item; ShowDialog: Boolean)
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CheckItemsLbl: Label 'Check Items';
        StartReleaseOfItemQst: Label 'Do you want to release item %1 for the webshop?\Continue.', Comment = '%1';
        CancelledByUserErr: Label 'Cancelled by User.';
        ReleaseProcessedMsg: Label 'Release is processed.';
    begin
        if ShowDialog then
            if not Confirm(StartReleaseOfItemQst, false, Item_PT."No.") then
                Error(CancelledByUserErr);

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetRange("Source Type", Database::Item);
        WebshopItemSelection_LT.SetRange("Source Code 1", Item_PT."No.");
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if WebshopItemSelection_LT.FindSet() then begin

            if ShowDialog then
                DialogMgt_LC.OpenDialog(WebshopItemSelection_LT.Count(), CheckItemsLbl);

            repeat
                if ShowDialog then
                    DialogMgt_LC.UpdateDialog(0);

                CheckItemPerWebshopChannel(WebshopItemSelection_LT, ShowDialog);

            until WebshopItemSelection_LT.Next() = 0;

            if ShowDialog then
                DialogMgt_LC.CloseDialog();

        end;

        if ShowDialog then
            Message(ReleaseProcessedMsg);
    end;

    procedure CheckItemPerWebshopChannel(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; SingleCall_P: Boolean)
    var
        WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
        TempItemError_LTT: Record Item temporary;
        TempItemVariantError_LTT: Record "Item Variant" temporary;
        TempColoursAssigned_LTT: Record "BET FN Colours Assigned" temporary;
        WebshopItemSelectionColour_LT: Record "BET FN WS Item Selection";
        Item_LT: Record Item;
        WebshopDailySalesPriceMgt_LC: Codeunit "BET FN WS Daily Sales Pr Mgt";
        WebshopAvailabilityMgt_LC: Codeunit "BET FN WS Availability Mgt";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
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
        CheckBrand(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung der Saison
        CheckSeason(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung der Beschreibung
        CheckDescription(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung Default Store Category
        CheckAssignedWebshopCategory(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung Meta-Titel
        CheckMetaTitel(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung Kurzbeschreibung
        CheckShortDescription(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung Langbeschreibung
        CheckLongDescription(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung Preise
        CheckSalesPrices(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung Bilder
        CheckPicture(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        // Prüfung Webshop-Farbschreibung
        CheckWebshopColourDescription(WebshopItemSelectionItem_PT, WebshopItemSelectionVariant_LT, ErrorExist_L, TempItemError_LTT, TempItemVariantError_LTT);

        //Freigabe setzen
        WebshopItemSelectionVariant_LT.FindSet();
        repeat
            Clear(Modify_L);
            if not TempItemVariantError_LTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT."Variant Code") then begin   // Variante hat keinen Fehler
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
                end else begin
                    if WebshopItemSelectionVariant_LT.Released then begin
                        Modify_L := true;
                        WebshopItemSelectionVariant_LT.Released := false;
                    end;
                end;
            end else begin  // Fehler
                if WebshopItemSelectionVariant_LT.Released then begin
                    Modify_L := true;
                    WebshopItemSelectionVariant_LT.Released := false;
                end;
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

            if not TempColoursAssigned_LTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT.Colour) then begin
                TempColoursAssigned_LTT.Init();
                TempColoursAssigned_LTT."Item No." := WebshopItemSelectionVariant_LT."Item No.";
                TempColoursAssigned_LTT."Colour Code" := WebshopItemSelectionVariant_LT.Colour;
                TempColoursAssigned_LTT."NOS Starting Date" := WebshopItemSelectionVariant_LT."First Released Date";
                TempColoursAssigned_LTT.NOS := WebshopItemSelectionVariant_LT.Released;
                TempColoursAssigned_LTT.Insert();
            end else begin
                if WebshopItemSelectionVariant_LT."First Released Date" < TempColoursAssigned_LTT."NOS Starting Date" then
                    TempColoursAssigned_LTT."NOS Starting Date" := WebshopItemSelectionVariant_LT."First Released Date";
                if WebshopItemSelectionVariant_LT.Released then
                    TempColoursAssigned_LTT.NOS := WebshopItemSelectionVariant_LT.Released;
                TempColoursAssigned_LTT.Modify();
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

        if TempColoursAssigned_LTT.FindSet() then
            repeat
                WebshopItemSelectionColour_LT.Get(WebshopItemSelectionItem_PT."Webshop Channel Code", Database::"BET FN Colours Assigned", TempColoursAssigned_LTT."Item No.", TempColoursAssigned_LTT."Colour Code", '');
                WebshopItemSelectionColour_LT."First Released Date" := TempColoursAssigned_LTT."NOS Starting Date";
                WebshopItemSelectionColour_LT.Released := TempColoursAssigned_LTT.NOS;
                WebshopItemSelectionColour_LT.Modify();

                // BEDAV [be-commerce] 08.01.15  if (WebshopItemSelectionItem_PT."First Released Date" = 0D) OR (TempColoursAssigned_LTT."NOS Starting Date" < WebshopItemSelectionItem_PT."First Released Date") then
                if (WebshopItemSelectionItem_PT."First Released Date" = 0D) or ((TempColoursAssigned_LTT."NOS Starting Date" < WebshopItemSelectionItem_PT."First Released Date") and (TempColoursAssigned_LTT."NOS Starting Date" <> 0D)) then
                    // BEDAV [be-commerce] 08.01.
                    WebshopItemSelectionItem_PT."First Released Date" := TempColoursAssigned_LTT."NOS Starting Date";
                if TempColoursAssigned_LTT.NOS then
                    WebshopItemSelectionItem_PT.Released := TempColoursAssigned_LTT.NOS;
            until TempColoursAssigned_LTT.Next() = 0;

        WebshopItemSelectionItem_PT.Modify();
    end;

    procedure CheckBrand(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        if Item_LT."BET FN Brand" = '' then begin
            ErrorText_L := StrSubstNo(IsEmptyLbl, Item_LT.FieldCaption("BET FN Brand"));
            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                      Item_LT."No.",
                                                      0,              // Source Type 0 = Artikel
                                                      '',             // Source No.
                                                      ErrorText_L,
                                                      Database::"BET FN Brand",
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

    procedure CheckSeason(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        if Item_LT."BET FN Season" = '' then begin
            ErrorText_L := StrSubstNo(IsEmptyLbl, Item_LT.FieldCaption("BET FN Season"));
            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                      Item_LT."No.",
                                                      0,              // Source Type 0 = Artikel
                                                      '',             // Source No.
                                                      ErrorText_L,
                                                      Database::"BET FN Season",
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

    procedure CheckDescription(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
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

    procedure CheckAssignedWebshopCategory(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        WebshopCategoryAssigned_LT: Record "BET FN WS Category Assigned";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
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
                                                      Database::"BET FN WS Category",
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

    procedure CheckMetaTitel(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        ErrorText_L: Text[100];
        MetaTitleTxt: Label 'Meta Title';
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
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

    procedure CheckShortDescription(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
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

    procedure CheckLongDescription(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        TableTranslation_LT: Record "BET FN Table Translation";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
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

    procedure CheckSalesPrices(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
        PriceGroupLbl: Label ' Price Group %1', Comment = '%1';
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");

        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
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
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                          '',//Customer
                                                          WebshopItemSelectionVariant_PT."Item No.",
                                                          ItemVariant_LT,
                                                          '',
                                                          CustomerPriceGroup_LT."BET FN Currency Code",//Currency
                                                          '',//Season
                                                          CustomerPriceGroup_LT.Code,
                                                          WorkDate());

                    if TempSalesLine_LTT."Unit Price" <= 0 then begin
                        ErrorText_L := StrSubstNo(IsEmptyLbl, TempSalesLine_LTT.FieldCaption("Unit Price")) + StrSubstNo(PriceGroupLbl, CustomerPriceGroup_LT.Code);

                        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then begin
                            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                                      Item_LT."No.",
                                                                      2,                    // Source Type 2 = Variante
                                                                      ItemVariant_LT.Code,  // Source No.
                                                                      ErrorText_L,
                                                                      Database::"Price List Line",
                                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                                      '');   // Sprache
                        end else begin
                            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                                      Item_LT."No.",
                                                                      2,                    // Source Type 2 = Variante
                                                                      ItemVariant_LT.Code,  // Source No.
                                                                      ErrorText_L,
                                                                      Database::"Sales Price",
                                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                                      '');   // Sprache
                        end;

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

    procedure CheckPicture(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        TempColoursAssigned_LTT: Record "BET FN Colours Assigned" temporary;
        FashionDocument_LT: Record "BET FN Fashion Document";
        WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        ErrorText_L: Text[100];
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        // Alle Farben der Webshop-Varianten
        WebshopItemSelectionVariant_PT.FindSet();
        repeat
            if not TempColoursAssigned_LTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT.Colour) then begin
                TempColoursAssigned_LTT.Init();
                TempColoursAssigned_LTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                TempColoursAssigned_LTT."Colour Code" := WebshopItemSelectionVariant_PT.Colour;
                TempColoursAssigned_LTT.Insert();
            end;
        until WebshopItemSelectionVariant_PT.Next() = 0;

        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"BET FN Attachment Type");
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then begin    // für alle dem Kanal zugeordneten Dateianhangstypen
            repeat

                if TempColoursAssigned_LTT.FindSet() then begin
                    repeat
                        FashionDocument_LT.Reset();
                        FashionDocument_LT.SetCurrentKey("Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Source Table");  // beterna CLI 05.11.2018 #1062
                        FashionDocument_LT.SetRange("Source Table", Database::"BET FN Colours Assigned");
                        FashionDocument_LT.SetRange("Source Field 1", TempColoursAssigned_LTT."Item No.");
                        FashionDocument_LT.SetRange("Source Field 2", TempColoursAssigned_LTT."Colour Code");
                        FashionDocument_LT.SetRange("Attachment Type", WebshopPropertiesAssigned_LT."Destination Code 1");
                        if FashionDocument_LT.IsEmpty() then begin
                            ErrorText_L := StrSubstNo(IsEmptyLbl, FashionDocument_LT.TableCaption() + ' Bild für Dateianhangstyp ' + WebshopPropertiesAssigned_LT."Destination Code 1");
                            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                                      TempColoursAssigned_LTT."Item No.",
                                                                      1,                                  // Source Type 1 = Farbe
                                                                      TempColoursAssigned_LTT."Colour Code",  // Source No.
                                                                      ErrorText_L,
                                                                      Database::Attachment,
                                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                                      '');   // Sprache
                            ErrorExist_P := true;

                            // alle Varianten zur Farbe
                            Clear(WebshopItemSelectionVariant_LT);
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", WebshopItemSelectionItem_PT."Webshop Channel Code");
                            WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                            WebshopItemSelectionVariant_LT.SetRange("Source Code 1", TempColoursAssigned_LTT."Item No.");
                            WebshopItemSelectionVariant_LT.SetRange(Colour, TempColoursAssigned_LTT."Colour Code");
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Item", true);    // nur Webshop-Varianten prüfen

                            if WebshopItemSelectionVariant_LT.FindSet() then begin
                                repeat
                                    if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT."Variant Code") then begin
                                        ItemVariantError_PTT.Init();
                                        ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_LT."Item No.";
                                        ItemVariantError_PTT.Code := WebshopItemSelectionVariant_LT."Variant Code";
                                        ItemVariantError_PTT.Insert();
                                    end;
                                until WebshopItemSelectionVariant_LT.Next() = 0;
                            end;
                            if not ItemError_PTT.Get(Item_LT."No.") then begin
                                ItemError_PTT := Item_LT;
                                ItemError_PTT.Insert();
                            end;
                        end;
                    until TempColoursAssigned_LTT.Next() = 0;
                end;

            until WebshopPropertiesAssigned_LT.Next() = 0;
        end;
    end;

    procedure CheckWebshopColourDescription(WebshopItemSelectionItem_PT: Record "BET FN WS Item Selection"; var WebshopItemSelectionVariant_PT: Record "BET FN WS Item Selection"; var ErrorExist_P: Boolean; var ItemError_PTT: Record Item temporary; var ItemVariantError_PTT: Record "Item Variant" temporary)
    var
        Item_LT: Record Item;
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
        TempColoursAssigned_LTT: Record "BET FN Colours Assigned" temporary;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        WebshopItemSelectionVariant_LT: Record "BET FN WS Item Selection";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        ErrorText_L: Text[100];
        WebshopDescriptionLbl: Label 'Webshop Description';
    begin
        Item_LT.Get(WebshopItemSelectionItem_PT."Item No.");
        // Alle Farben der Webshop-Varianten
        WebshopItemSelectionVariant_PT.FindSet();
        repeat
            if not TempColoursAssigned_LTT.Get(WebshopItemSelectionVariant_PT."Item No.", WebshopItemSelectionVariant_PT.Colour) then begin
                TempColoursAssigned_LTT.Init();
                TempColoursAssigned_LTT."Item No." := WebshopItemSelectionVariant_PT."Item No.";
                TempColoursAssigned_LTT."Colour Code" := WebshopItemSelectionVariant_PT.Colour;
                TempColoursAssigned_LTT.Insert();
            end;
        until WebshopItemSelectionVariant_PT.Next() = 0;

        // über alle dem Webshopkanal zugeordneten Sprachen
        Clear(WebshopPropertiesAssigned_LT);
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelectionItem_PT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::Language);
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        if WebshopPropertiesAssigned_LT.FindSet() then begin
            repeat

                if TempColoursAssigned_LTT.FindSet() then begin
                    repeat
                        ColoursAssigned_LT.Get(TempColoursAssigned_LTT."Item No.", TempColoursAssigned_LTT."Colour Code");
                        if WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Colours Assigned",
                                                                   ColoursAssigned_LT."Item No.",
                                                                   ColoursAssigned_LT."Colour Code",
                                                                   '',
                                                                   WebshopPropertiesAssigned_LT."Destination Code 1",
                                                                   ColoursAssigned_LT.FieldNo("Colour Description")) = '' then begin

                            ErrorText_L := StrSubstNo(IsEmptyLbl, WebshopDescriptionLbl + ' Farbe');
                            WebshopMgt_LC.CreateItemEventJournalEntry(ItemEventJournal_LT,
                                                                      TempColoursAssigned_LTT."Item No.",
                                                                      1,                                  // Source Type 1 = Farbe
                                                                      TempColoursAssigned_LTT."Colour Code",  // Source No.
                                                                      ErrorText_L,
                                                                      Database::"BET FN Colours Assigned",
                                                                      WebshopItemSelectionItem_PT."Webshop Channel Code",
                                                                      WebshopPropertiesAssigned_LT."Destination Code 1");   // Sprache
                            ErrorExist_P := true;

                            // Fehlerhafte Varianten markieren
                            Clear(WebshopItemSelectionVariant_LT);
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Channel Code", WebshopItemSelectionItem_PT."Webshop Channel Code");
                            WebshopItemSelectionVariant_LT.SetRange("Source Type", Database::"Item Variant");
                            WebshopItemSelectionVariant_LT.SetRange("Source Code 1", TempColoursAssigned_LTT."Item No.");
                            WebshopItemSelectionVariant_LT.SetRange(Colour, TempColoursAssigned_LTT."Colour Code");
                            WebshopItemSelectionVariant_LT.SetRange("Webshop Item", true);    // nur Webshop-Varianten prüfen

                            if WebshopItemSelectionVariant_LT.FindSet() then begin
                                repeat
                                    if not ItemVariantError_PTT.Get(WebshopItemSelectionVariant_LT."Item No.", WebshopItemSelectionVariant_LT."Variant Code") then begin
                                        ItemVariantError_PTT.Init();
                                        ItemVariantError_PTT."Item No." := WebshopItemSelectionVariant_LT."Item No.";
                                        ItemVariantError_PTT.Code := WebshopItemSelectionVariant_LT."Variant Code";
                                        ItemVariantError_PTT.Insert();
                                    end;
                                until WebshopItemSelectionVariant_LT.Next() = 0;
                            end;

                            if not ItemError_PTT.Get(Item_LT."No.") then begin
                                ItemError_PTT := Item_LT;
                                ItemError_PTT.Insert();
                            end;
                        end;
                    until TempColoursAssigned_LTT.Next() = 0;
                end;
            until WebshopPropertiesAssigned_LT.Next() = 0;
        end;
    end;

    procedure ResetLineStatus(var ItemEventJournal_PT: Record "BET FN Item Event Journal")
    var
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
    begin
        if ItemEventJournal_PT.FindSet(true, false) then
            repeat
                ItemEventJournal_LT.Get(ItemEventJournal_PT."Event No.");
                ItemEventJournal_LT.Checked := false;
                ItemEventJournal_LT.Modify();
            until ItemEventJournal_LT.Next() = 0;

    end;

    procedure SetLineStatusToChecked(var ItemEventJournal_PT: Record "BET FN Item Event Journal")
    var
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
    begin
        if ItemEventJournal_PT.FindSet(true, false) then
            repeat
                ItemEventJournal_LT.Get(ItemEventJournal_PT."Event No.");
                ItemEventJournal_LT.Checked := true;
                ItemEventJournal_LT.Modify();
            until ItemEventJournal_PT.Next() = 0;
    end;

    procedure SetCheckedToOldJournalEntries(WebshopItemSelection_PT: Record "BET FN WS Item Selection")
    var
        ItemEventJournal_LT: Record "BET FN Item Event Journal";
    begin
        Clear(ItemEventJournal_LT);
        ItemEventJournal_LT.SetCurrentKey("Item No.", Checked);
        ItemEventJournal_LT.SetRange("Item No.", WebshopItemSelection_PT."Item No.");
        ItemEventJournal_LT.SetRange("Webshop Channel Code", WebshopItemSelection_PT."Webshop Channel Code");
        ItemEventJournal_LT.SetRange(Checked, false);
        SetLineStatusToChecked(ItemEventJournal_LT);
    end;
}

