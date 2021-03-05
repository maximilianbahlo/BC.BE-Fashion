/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407546 "BET FN WS Item Selection Mgt"
{
    // [be-commerce]
    // BEDAV BC CW 11.05.15 WebshopChannel durchweg auf Code20


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure StartCalculateWebshopItem(Item_PT: Record Item; AskConfirm_P: Boolean)
    var
        WebshopChannel_LT: Record "BET FN WS Channel";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DialogArray_L: array[5] of Text[100];
        SortingNo_L: Integer;
        BuildWebshopAssignmentsQst: Label 'Do you want to build the Webshop Item Assignments? \ Continue.';
        CancelledByUserErr: Label 'Cancelled by user.';
        CalculateWebshopItemAssignmentsLbl: Label 'Calculate Webshop Item Assignments ...';
    begin
        //Item_PT.TestField("Webshop Item");

        if AskConfirm_P then
            if not Confirm(BuildWebshopAssignmentsQst) then
                Error(CancelledByUserErr);

        //Kanal muss existieren
        WebshopChannel_LT.Reset();
        WebshopChannel_LT.FindSet();

        Clear(SortingNo_L);

        Clear(DialogArray_L);
        DialogArray_L[1] := WebshopChannel_LT.TableCaption();
        DialogArray_L[2] := ColoursAssigned_LT.TableCaption();
        DialogArray_L[3] := ItemVariant_LT.TableCaption();

        DialogMgt_LC.OpenDialogMultiLine(3, DialogArray_L, CalculateWebshopItemAssignmentsLbl);
        DialogMgt_LC.UpdateCountArray(1, WebshopChannel_LT.Count(), false);
        repeat

            DialogMgt_LC.UpdateDialogMultiLine(1, 0);

            //Farben müssen vorhanden sein!!!
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
            ColoursAssigned_LT.FindSet();

            DialogMgt_LC.UpdateCountArray(2, ColoursAssigned_LT.Count(), false);

            //Artikelebene eintragen!
            FindOrInsertWebshopAssignedLine(WebshopChannel_LT.Code,
                                            Database::Item,
                                            Item_PT."No.",
                                            '',
                                            '',
                                            SortingNo_L,
                                            Item_PT."BET FN WS Item");

            repeat
                DialogMgt_LC.UpdateDialogMultiLine(2, 0);

                //Farbebene eintragen!
                FindOrInsertWebshopAssignedLine(WebshopChannel_LT.Code,
                                                Database::"BET FN Colours Assigned",
                                                ColoursAssigned_LT."Item No.",
                                                ColoursAssigned_LT."Colour Code",
                                                '',
                                                SortingNo_L,
                                                Item_PT."BET FN WS Item");

                ItemVariant_LT.Reset();
                ItemVariant_LT.SetRange("Item No.", ColoursAssigned_LT."Item No.");
                ItemVariant_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                if ItemVariant_LT.FindSet() then begin
                    DialogMgt_LC.UpdateCountArray(3, ItemVariant_LT.Count(), false);

                    repeat
                        DialogMgt_LC.UpdateDialogMultiLine(3, 0);

                        //Variante eintragen
                        FindOrInsertWebshopAssignedLine(WebshopChannel_LT.Code,
                                                        Database::"Item Variant",
                                                        ItemVariant_LT."Item No.",
                                                        ItemVariant_LT.Code,
                                                        '',
                                                        SortingNo_L,
                                                        Item_PT."BET FN WS Item");

                    until ItemVariant_LT.Next() = 0;
                end;
            until ColoursAssigned_LT.Next() = 0;
        until WebshopChannel_LT.Next() = 0;

        DialogMgt_LC.CloseDialog();
    end;

    [Scope('OnPrem')]
    procedure FindOrInsertWebshopAssignedLine(WebshopChannel_P: Code[20]; SourceType_P: Integer; SourceCode1_P: Code[20]; SourceCode2_P: Code[20]; SourceCode3_P: Code[20]; var SortingNo_P: Integer; WebshopItem_P: Boolean)
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        SortingNo_P += 1;
        if not WebshopItemSelection_LT.Get(WebshopChannel_P, SourceType_P, SourceCode1_P, SourceCode2_P, SourceCode3_P) then begin
            WebshopItemSelection_LT.Init();
            WebshopItemSelection_LT."Webshop Channel Code" := WebshopChannel_P;
            WebshopItemSelection_LT."Source Type" := SourceType_P;
            WebshopItemSelection_LT."Source Code 1" := SourceCode1_P;
            WebshopItemSelection_LT."Source Code 2" := SourceCode2_P;
            WebshopItemSelection_LT."Source Code 3" := SourceCode3_P;
            WebshopItemSelection_LT.Sorting := SortingNo_P;          //Für die Sortierung im Tree !!
            WebshopItemSelection_LT.Insert();

            case WebshopItemSelection_LT."Source Type" of
                27:
                    begin
                        WebshopItemSelection_LT.Indentation := 0;
                        Item_LT.Get(SourceCode1_P);
                        WebshopItemSelection_LT."Item No." := Item_LT."No.";
                        WebshopItemSelection_LT.Description := Item_LT.Description;
                        WebshopItemSelection_LT."Webshop Item" := WebshopItem_P;
                        WebshopItemSelection_LT."Item No. 2" := Item_LT."No. 2";
                    end;

                5079216: //Colours Assigned
                    begin
                        WebshopItemSelection_LT.Indentation := 1;
                        Item_LT.Get(SourceCode1_P);
                        WebshopItemSelection_LT."Item No." := Item_LT."No.";
                        WebshopItemSelection_LT.Description := Item_LT.Description;

                        ColoursAssigned_LT.Get(SourceCode1_P, SourceCode2_P);
                        WebshopItemSelection_LT.Colour := ColoursAssigned_LT."Colour Code";
                        WebshopItemSelection_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        WebshopItemSelection_LT."Webshop Item" := WebshopItem_P;
                        WebshopItemSelection_LT."Item No. 2" := Item_LT."No. 2";
                    end;

                5401:   //Item Variant
                    begin
                        WebshopItemSelection_LT.Indentation := 2;
                        Item_LT.Get(SourceCode1_P);
                        WebshopItemSelection_LT."Item No." := Item_LT."No.";
                        WebshopItemSelection_LT.Description := Item_LT.Description;

                        ItemVariant_LT.Get(SourceCode1_P, SourceCode2_P);
                        WebshopItemSelection_LT."Size Run" := ItemVariant_LT."BET FN Size Run";
                        WebshopItemSelection_LT.Size := ItemVariant_LT."BET FN Size";
                        WebshopItemSelection_LT."Variant Code" := ItemVariant_LT.Code;

                        ColoursAssigned_LT.Get(ItemVariant_LT."Item No.", ItemVariant_LT."BET FN Colour");
                        WebshopItemSelection_LT.Colour := ColoursAssigned_LT."Colour Code";
                        WebshopItemSelection_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        WebshopItemSelection_LT."Webshop Item" := WebshopItem_P;
                        WebshopItemSelection_LT."Item No. 2" := Item_LT."No. 2";

                    end;
            end;
            WebshopItemSelection_LT.Modify();
        end else begin
            if (WebshopItemSelection_LT.Sorting <> SortingNo_P) or
               (WebshopItemSelection_LT."Webshop Item" <> WebshopItem_P)
            then begin
                WebshopItemSelection_LT.Sorting := SortingNo_P;
                //WebshopItemSelection_LT."Webshop Item" := WebshopItem_P;
                WebshopItemSelection_LT.Modify();
            end;
        end;
    end;
}

