page 5407852 "BET FN It. Search GTIN FactBox"
{

    Caption = 'GTIN';
    PageType = ListPart;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Item Reference";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Reference" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {
                ShowCaption = false;

                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Lot Code"; Rec."Reference Type No.")
                {
                    Visible = false;
                    Caption = 'Lot Code';
                    ToolTip = 'Specifies the Lot Code.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                }
                field(Size; Rec."BET FN Size")
                {
                }
                field(TotalInv_Ctrl; TotalInv)
                {
                    ToolTip = 'Specifies the Total Inventory.';
                    BlankZero = true;
                    Caption = 'Total Inventory';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Visible = TotalInv_CtrlVisible;
                }
                field(CentralWhseInv_Ctrl; CentralWhseInv)
                {
                    ToolTip = 'Specifies the Central Warehouse Inventory.';
                    BlankZero = true;
                    Caption = 'Central Warehouse Inventory';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    Visible = CentralWhseInv_CtrlVisible;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("BET FN Create &GTIN Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create GTIN Codes';
                ToolTip = 'Create GTIN Numbers';
                Image = BarCode;

                trigger OnAction()
                var
                    Item: Record Item;
                    BETFNItemFunctions: Codeunit "BET FN Item Functions";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateGTINCardQst: Label 'Create GTIN Codes now?';
                    ItemNotFoundErr: Label 'Item %1 was not found.', Comment = '%1 = Item No.';
                begin
                    if not ConfirmManagement.GetResponse(CreateGTINCardQst, false) then
                        exit;

                    if not Item.Get(Rec."Item No.") then
                        Error(ItemNotFoundErr, Rec."Item No.");

                    BETFNItemFunctions.CreateGTINs(Item);
                end;
            }
            action("GTIN List")
            {
                Caption = 'GTIN List';
                ToolTip = 'GTIN List';
                Image = EditList;

                trigger OnAction()
                var
                    ItemReference: Record "Item Reference";
                begin
                    ItemReference.Reset();
                    CurrPage.GetRecord(ItemReference);
                    Page.Run(Page::"Item Reference List", ItemReference);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if CalcInventory then
            CalcInventories(Rec);
    end;

    var
        CalcInventory: Boolean;
        CentralWhseInv_CtrlVisible: Boolean;
        TotalInv_CtrlVisible: Boolean;
        CentralWhseInv: Decimal;
        TotalInv: Decimal;

    /// <summary>
    /// SetCalcInv.
    /// </summary>
    /// <param name="CalcInv_P">Boolean.</param>
    procedure SetCalcInv(CalcInv: Boolean)
    begin
        CalcInventory := CalcInv;
        TotalInv_CtrlVisible := CalcInv;
        CentralWhseInv_CtrlVisible := CalcInv;
    end;

    local procedure CalcInventories(ItemReference: Record "Item Reference")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        CentralWhseInv := 0;
        TotalInv := 0;

        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetCurrentKey("Item No.", "Location Code", "Variant Code");
        ItemLedgerEntry.SetRange("Item No.", ItemReference."Item No.");
        ItemLedgerEntry.SetRange("Variant Code", ItemReference."Variant Code");

        if not ItemLedgerEntry.IsEmpty() then begin
            ItemLedgerEntry.CalcSums(Quantity);
            TotalInv := ItemLedgerEntry.Quantity;
        end;

        if BETFNFashionSetup."Central Warehouse Whole Sale" <> '' then begin
            ItemLedgerEntry.SetRange("Location Code", BETFNFashionSetup."Central Warehouse Whole Sale");

            if not ItemLedgerEntry.IsEmpty() then begin
                ItemLedgerEntry.CalcSums(Quantity);
                CentralWhseInv := ItemLedgerEntry.Quantity;
            end;
        end;
    end;
}

