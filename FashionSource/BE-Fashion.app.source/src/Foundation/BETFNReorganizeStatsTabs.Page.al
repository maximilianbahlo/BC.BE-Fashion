/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079335 "BET FN Reorganize Stats Tabs"
{
    Caption = 'Reorganize statistic tables';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Fashion Setup";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Item Category Size Run" = rid,
                      tabledata "BET FN Item Category Vendor" = rid,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r;

    layout
    {
        area(Content)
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
                        field("Item Cat. Vendor Create"; this.ItemCatVendorCreate)
                        {
                            ToolTip = 'Specifies if Item Category for the Vendor is created.';
                            Caption = 'Item Category Vendor';

                            trigger OnValidate()
                            begin
                                this.ItemCatVendorCreateGOnPush();
                            end;
                        }
                        field("Item Cat. Size Run Create"; this.ItemCatSizeRunCreate)
                        {
                            ToolTip = 'Specifies if Item Category Size Runs are created.';
                            Caption = 'Item Category Size Runs';

                            trigger OnValidate()
                            begin
                                this.ItemCatSizeRunCreateGOnPush();
                            end;
                        }
                    }
                    group("Delete at first")
                    {
                        Caption = 'Delete at first';
                        field("Item Cat. Vendor Del"; this.ItemCatVendorDel)
                        {
                            Caption = 'Item Category Vendor Deletion.';
                            ToolTip = 'Specifies if Item Category Vendor Deletion.';
                        }
                        field("Item Cat. Size Run Del"; this.ItemCatSizeRunDel)
                        {
                            ToolTip = 'Specifies if Item Category Size Run Deletion';
                            Caption = 'Item Category Size Run Deletion';

                            trigger OnValidate()
                            begin
                                this.ItemCatSizeRunDelGOnPush();
                            end;
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Start")
            {
                Caption = 'Start';
                ToolTip = 'Start';
                Image = Start;

                trigger OnAction()
                var
                    Item: Record Item;
                    ConfirmManagement: Codeunit "Confirm Management";
                    DeleteLbl: Label 'Delete #1###############################', Comment = '#1';
                    ItemCategorySizeRunsTxt: Label 'Item Category Size Runs';
                    ItemCategoryVendorTxt: Label 'Item category Vendor';
                    ItemLedgerEntriesLbl: Label 'Item Ledger Entries @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
                    StartQst: Label 'Start?';
                begin
                    if not ConfirmManagement.GetResponse(StartQst, false) then
                        exit;

                    this.Dialog.Open(DeleteLbl);
                    if this.ItemCatVendorDel then begin
                        this.Dialog.Update(1, ItemCategoryVendorTxt);
                        this.BETFNItemCategoryVendor.DeleteAll();
                    end;

                    if this.ItemCatSizeRunDel then begin
                        this.Dialog.Update(1, ItemCategorySizeRunsTxt);
                        this.BETFNItemCategorySizeRun.DeleteAll();
                    end;

                    this.Dialog.Close();

                    this.ItemLedgerEntry.Reset();
                    this.TotalQty := this.ItemLedgerEntry.Count();
                    this.i := 0;
                    this.Dialog.Open(ItemLedgerEntriesLbl);

                    if this.ItemLedgerEntry.Find('-') then
                        repeat
                            this.i := this.i + 1;
                            this.Dialog.Update(1, Round(this.i / this.TotalQty * 10000, 1));
                            if this.ItemCatVendorCreate then begin
                                Item.Get(this.ItemLedgerEntry."Item No.");
                                if not this.BETFNItemCategoryVendor.Get(this.BETFNItemCategoryVendor."Item Category Code", Item."Vendor No.") then begin
                                    this.BETFNItemCategoryVendor.Init();
                                    this.BETFNItemCategoryVendor."Item Category Code" := this.ItemLedgerEntry."Item Category Code";
                                    this.BETFNItemCategoryVendor."Vendor No." := Item."Vendor No.";
                                    this.BETFNItemCategoryVendor.Insert();
                                end;
                            end;
                            if this.ItemCatSizeRunCreate then
                                if not this.BETFNItemCategorySizeRun.Get(this.ItemLedgerEntry."Item Category Code", this.ItemLedgerEntry."BET FN Size Run") then begin
                                    this.BETFNItemCategorySizeRun.Init();
                                    this.BETFNItemCategorySizeRun."Item Category Code" := this.ItemLedgerEntry."Item Category Code";
                                    this.BETFNItemCategorySizeRun."Size Run" := this.ItemLedgerEntry."BET FN Size Run";
                                    this.BETFNItemCategorySizeRun.Insert();
                                end;
                        until this.ItemLedgerEntry.Next() = 0;

                    this.Dialog.Close();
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
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNItemCategoryVendor: Record "BET FN Item Category Vendor";
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemCatSizeRunCreate: Boolean;
        ItemCatSizeRunDel: Boolean;
        ItemCatVendorCreate: Boolean;
        ItemCatVendorDel: Boolean;
        i: Decimal;
        TotalQty: Decimal;
        Dialog: Dialog;

    local procedure ItemCatVendorCreateGOnPush()
    begin
        this.ItemCatVendorDel := this.ItemCatVendorCreate;
    end;

    local procedure ItemCatSizeRunCreateGOnPush()
    begin
        this.ItemCatSizeRunDel := this.ItemCatSizeRunCreate;
    end;

    local procedure ItemCatSizeRunDelGOnPush()
    begin
        this.ItemCatSizeRunDel := this.ItemCatSizeRunCreate;
    end;
}

