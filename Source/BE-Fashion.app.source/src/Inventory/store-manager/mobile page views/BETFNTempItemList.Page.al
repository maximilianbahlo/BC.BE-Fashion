/// <summary>
/// Page BET FN Temp Item List (ID 5407568).
/// </summary>
page 5407568 "BET FN Temp Item List"
{
    Caption = 'Item List';
    CardPageId = "Item Card";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Item,History,Special Prices & Discounts,Request Approval,Periodic Activities,Inventory,Attributes';
    SourceTable = Item;
    SourceTableTemporary = true;
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            repeater(Item)
            {
                Caption = 'Item';
                FreezeColumn = Description;
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the item.';
                }
                field(No2; Rec."No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the No. 2 field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the item.';
                }
                field(Description2; Rec."Description 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the Description 2 field.';
                    ApplicationArea = All;
                }
                field(ItemCategoryCode; Rec."Item Category Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the Item Category Code field.';
                    ApplicationArea = All;
                }
                field(ItemCategoryDescription; Rec."BET FN Item Category Desc")
                {
                    ToolTip = 'Specifies the value of the Item Category Description field.';
                    ApplicationArea = All;
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies how many units, such as pieces, boxes, or cans, of the item are in inventory.';
                }
                field(BaseUnitOfMeasure; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Base Unit of Measure field.';
                    ApplicationArea = All;
                }
                field(UnitPrice; Rec."Unit Price")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the price for one unit of the item, in LCY.';
                }
                field(Blocked; Rec.Blocked)
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the Blocked field.';
                    ApplicationArea = All;
                }
                field(VendorNo; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Vendor No. field.';
                    ApplicationArea = All;
                }
                field(VendorName; Rec."BET FN Vendor Name")
                {
                    ToolTip = 'Specifies the value of the Vendor Name field.';
                    ApplicationArea = All;
                }
                field(VendorItemNo; Rec."Vendor Item No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the Vendor Item No. field.';
                    ApplicationArea = All;
                }
                field(Brand; Rec."BET FN Brand")
                {
                    ToolTip = 'Specifies the value of the Brand Code field.';
                    ApplicationArea = All;
                }
                field(BrandDescription; Rec."BET FN Brand Description")
                {
                    ToolTip = 'Specifies the value of the Brand Description field.';
                    ApplicationArea = All;
                }
                field(Season; Rec."BET FN Season")
                {
                    ToolTip = 'Specifies the value of the Season Code field.';
                    ApplicationArea = All;
                }
                field(GrossWeight; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies the value of the Gross Weight field.';
                    ApplicationArea = All;
                }
                field(NetWeight; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the value of the Net Weight field.';
                    ApplicationArea = All;
                }
                field(Picture; Rec.Picture)
                {
                    ToolTip = 'Specifies the value of the Picture field.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        //     area(navigation)
        //     {
        //         action(ShowCard)
        //         {
        //             ApplicationArea = All;
        //             Caption = 'Card';
        //             Image = View;
        //             Promoted = true;
        //             PromotedCategory = Process;
        //             PromotedIsBig = true;
        //             PromotedOnly = true;
        //             ToolTip = 'Opens card page for selected line to edit';

        //             trigger OnAction()
        //             var
        //             //AddressSearchLine_LT: Record "BET BE-Search Address Line";
        //             begin
        //                 LookupRecord;
        //             end;
        //         }
        //     }
        area(Processing)
        {
            action(ShowInventoryLoc)
            {
                Caption = 'Inventory Store';
                Image = ItemAvailability;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Shows the inventory for that store.';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    OpenMatrix(BETFNMobileStoremanagerMgt.GetStore(true), true, false, false);
                end;
            }
            action(ShowInventoryAll)
            {
                Caption = 'Inventory Company';
                Image = ItemAvailbyLoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Shows the inventory for the company.';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    OpenMatrix('', true, false, false);
                end;
            }
            action(ShowItemInformation)
            {
                Caption = 'Item Info Matrix';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Shows the item info matrix.';
                Visible = false;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    OpenMatrix(BETFNMobileStoremanagerMgt.GetStore(true), true, true, true);
                end;
            }
        }
    }


    trigger OnOpenPage()
    begin
        Rec.SetFilter(Rec."Location Filter", BETFNMobileStoremanagerMgt.GetStore(true));
    end;

    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";

    // procedure LookupRecord()
    // var
    //     BEStoreManagement_LC: Codeunit "BE-Store Management";
    // begin
    //     BEStoreManagement_LC.OpenItemPage("No.");
    // end;

    /// <summary>
    /// SetItemsFromFilteredItems.
    /// </summary>
    /// <param name="ItemParam">VAR Record Item.</param>
    procedure SetItemsFromFilteredItems(var ItemParam: Record Item)
    var
        Item_LT: Record Item;
    begin
        Rec.Reset();
        Rec.DeleteAll();

        if ItemParam.FindSet() then
            repeat
                Item_LT.Get(Item_LT."No.");
                Rec := Item_LT;
                Rec.Insert();
            until ItemParam.Next() = 0;
    end;

    /// <summary>
    /// SetItemsFromStatisticView.
    /// </summary>
    /// <param name="BEStoreStatisticView">VAR Record "BET FN Contact Statistic View".</param>
    procedure SetItemsFromStatisticView(var BEStoreStatisticView: Record "BET FN Contact Statistic View")
    var
        Item_LT: Record Item;
    begin
        Rec.Reset();
        Rec.DeleteAll();
        BEStoreStatisticView.SetRange("Source Table", Database::Item);
        if BEStoreStatisticView.FindSet() then
            repeat
                Item_LT.Get(BEStoreStatisticView."Source No.");
                Rec := Item_LT;
                Rec.Insert();
            until BEStoreStatisticView.Next() = 0;
    end;

    local procedure OpenMatrix(LocationFilter: Code[250]; ShowInventory: Boolean; ShowSales: Boolean; ShowPurchOrder: Boolean)
    var
        Item_LT: Record Item;
    begin
        Item_LT.Get(Rec."No.");
        if LocationFilter <> '' then
            Item_LT.SetFilter("Location Filter", LocationFilter);

        BETFNMobileStoremanagerMgt.OpenItemInfoMatrix(Item_LT, ShowInventory, ShowSales, ShowPurchOrder);
    end;
}

