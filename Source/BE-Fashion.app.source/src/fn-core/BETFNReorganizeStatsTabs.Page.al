/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079335 "BET FN Reorganize Stats Tabs"
{
    // generell prüfen
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna CLI 09.12.2018 Objekt im Zuge Upgrade auf BC130 angepasst
    //                     - Feld "ProdGroupDel_G" und "ProdGroupCreate_G" entfernt
    //                     - Variablen "ProductGroup_GT", "ProdGroupCreate_G", "ProdGroupDel_G" gelöscht
    //                     - Fkt. "ProdGroupCreateGOnPush" gelöscht

    Caption = 'Reorganize statistic tables';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Fashion Setup";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Control1)
            {
                ShowCaption = false;
                fixed(Control1900116701)
                {
                    ShowCaption = false;
                    group(Add)
                    {
                        Caption = 'Add';
                        field("Item Cat. Vendor Create"; ItemCatVendorCreate_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if Item Category for the Vendor is created.';
                            Caption = 'Item Category Vendor';

                            trigger OnValidate()
                            begin
                                ItemCatVendorCreateGOnPush();
                            end;
                        }
                        field("Item Cat. Size Run Create"; ItemCatSizeRunCreate_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if Item Category Size Runs are created.';
                            Caption = 'Item Category Size Runs';

                            trigger OnValidate()
                            begin
                                ItemCatSizeRunCreateGOnPush();
                            end;
                        }
                    }
                    group("Delete at first")
                    {
                        Caption = 'Delete at first';
                        field("Item Cat. Vendor Del"; ItemCatVendorDel_G)
                        {
                            ApplicationArea = All;
                            Caption = 'Item Category Vendor Deletion.';
                            Tooltip = 'Specifies if Item Category Vendor Deletion.';
                        }
                        field("Item Cat. Size Run Del"; ItemCatSizeRunDel_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if Item Category Size Run Deletion';
                            Caption = 'Item Category Size Run Deletion';

                            trigger OnValidate()
                            begin
                                ItemCatSizeRunDelGOnPush();
                            end;
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Start")
            {
                ApplicationArea = All;
                Caption = '&Start';
                Tooltip = '&Start';
                Image = Start;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    ItemLedgerEntriesLbl: Label 'Item Ledger Entries @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
                    StartQst: Label 'Start?';
                    DeleteLbl: Label 'Delete #1###############################', Comment = '#1';
                    ItemCategoryVendorTxt: Label 'Item category Vendor';
                    ItemCategorySizeRunsTxt: Label 'Item Category Size Runs';
                begin
                    if not Confirm(StartQst, false) then
                        exit;

                    DialWindow_G.Open(DeleteLbl);
                    if ItemCatVendorDel_G then begin
                        DialWindow_G.Update(1, ItemCategoryVendorTxt);
                        ItemCatVendor_GT.DeleteAll();
                    end;
                    // beterna CLI 09.12.2018...
                    // if ProdGroupDel_G then begin
                    //  DialWindow_G.Update(1,Text003_G);
                    //  ProductGroup_GT.DeleteAll();
                    // end;
                    // ...beterna CLI 09.12.2018
                    if ItemCatSizeRunDel_G then begin
                        DialWindow_G.Update(1, ItemCategorySizeRunsTxt);
                        ItemCatSizeRun_GT.DeleteAll();
                    end;

                    DialWindow_G.Close();

                    ItemLedgerEntry_GT.Reset();
                    TotalQty_G := ItemLedgerEntry_GT.Count();
                    i_G := 0;
                    DialWindow_G.Open(ItemLedgerEntriesLbl);

                    if ItemLedgerEntry_GT.Find('-') then
                        repeat
                            i_G := i_G + 1;
                            DialWindow_G.Update(1, Round(i_G / TotalQty_G * 10000, 1));
                            if ItemCatVendorCreate_G then begin
                                Item_LT.Get(ItemLedgerEntry_GT."Item No.");
                                if not ItemCatVendor_GT.Get(ItemCatVendor_GT."Item Category Code", Item_LT."Vendor No.") then begin
                                    ItemCatVendor_GT."Item Category Code" := ItemLedgerEntry_GT."Item Category Code";
                                    ItemCatVendor_GT."Vendor No." := Item_LT."Vendor No.";
                                    ItemCatVendor_GT.Insert();
                                end;
                            end;
                            // beterna CLI 09.12.2018...
                            //    if ProdGroupCreate_G then begin
                            //      if not ProductGroup_GT.Get(ItemLedgerEntry_GT."Item Category Code",ItemLedgerEntry_GT."Product Group Code") then begin
                            //        ProductGroup_GT."Item Category Code":=ItemLedgerEntry_GT."Item Category Code";
                            //        ProductGroup_GT.Code:=ItemLedgerEntry_GT."Product Group Code";
                            //        ProductGroup_GT.Insert();
                            //      end;
                            //    end;
                            // ...beterna CLI 09.12.2018
                            if ItemCatSizeRunCreate_G then
                                if not ItemCatSizeRun_GT.Get(ItemLedgerEntry_GT."Item Category Code", ItemLedgerEntry_GT."BET FN Size Run") then begin
                                    ItemCatSizeRun_GT."Item Category Code" := ItemLedgerEntry_GT."Item Category Code";
                                    ItemCatSizeRun_GT."Size Run" := ItemLedgerEntry_GT."BET FN Size Run";
                                    ItemCatSizeRun_GT.Insert();
                                end;
                        until ItemLedgerEntry_GT.Next() = 0;

                    DialWindow_G.Close();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Start_Promoted"; "&Start")
                {
                }
            }
        }
    }

    var
        ItemCatVendor_GT: Record "BET FN Item Category Vendor";
        ItemCatSizeRun_GT: Record "BET FN Item Category Size Run";
        ItemLedgerEntry_GT: Record "Item Ledger Entry";
        ItemCatVendorCreate_G: Boolean;
        ItemCatSizeRunCreate_G: Boolean;
        ItemCatVendorDel_G: Boolean;
        ItemCatSizeRunDel_G: Boolean;
        DialWindow_G: Dialog;
        TotalQty_G: Decimal;
        i_G: Decimal;

    local procedure ItemCatVendorCreateGOnPush()
    begin
        ItemCatVendorDel_G := ItemCatVendorCreate_G;
    end;

    local procedure ItemCatSizeRunCreateGOnPush()
    begin
        ItemCatSizeRunDel_G := ItemCatSizeRunCreate_G;
    end;

    local procedure ItemCatSizeRunDelGOnPush()
    begin
        ItemCatSizeRunDel_G := ItemCatSizeRunCreate_G;
    end;
}

