/// <summary>
/// [inventory-matrix]
/// Modules: 
/// </summary>
report 5079389 "BET FN Copy Keep In Stock Qty"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Copy Keep in Stock Quantity';
    ProcessingOnly = true;
    ObsoleteState = Pending;
    ObsoleteReason = 'replaced by BETFNCopyKeepInStckQty.Report.al';
    ObsoleteTag = '21.5';
#pragma warning disable AL0432

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "Item Category Code", "BET FN Brand";

            trigger OnAfterGetRecord()
            var
                CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
            begin
                Clear(CreateInventoryMatrix_LC);
                CreateInventoryMatrix_LC.CopyKeepInStockQty(TempInventoryMatrixRec_GTT, TempInventoryMatrix_GTT, Item, IgnoreColours_P,
                                                            DeleteExistingKeepInStockQty_G, LocationFilter_G);


                CurrReport.Break();
            end;

            trigger OnPreDataItem()
            var
                ConfirmManagement: Codeunit "Confirm Management";
            begin
                if LocationFilter_G = '' then
                    if not ConfirmManagement.GetResponse(CopyWithoutLocationFilterQst, false) then
                        Error(CancelledByUserErr);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(LocationFilter; LocationFilter_G)
                    {
                        ApplicationArea = All;
                        Caption = 'From Location filter';
                        ToolTip = 'Specifies the From Location Filter.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Location_LT: Record Location;
                        begin
                            LocationFilter_G := '';
                            Location_LT.Reset();
                            if Page.RunModal(0, Location_LT) = Action::LookupOK then
                                LocationFilter_G := Location_LT.Code;
                        end;
                    }
                    field(IgnoreColours; IgnoreColours_P)
                    {
                        ApplicationArea = All;
                        Caption = 'Ignore Colours';
                        ToolTip = 'Specifies whether to ignore colours.';
                    }
                    field(DeleteExistingKeepInStockQty; DeleteExistingKeepInStockQty_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies whether to delete keep in stock quantities at the beginning for item selection.';
                        Caption = 'For item selection delete keep in stock quantities at beginning.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        TempInventoryMatrix_GTT: Record "BET FN Inventory Matrix" temporary;
        TempInventoryMatrixRec_GTT: Record "BET FN Inventory Matrix" temporary;
        DeleteExistingKeepInStockQty_G: Boolean;
        IgnoreColours_P: Boolean;
        LocationFilter_G: Code[50];
        CancelledByUserErr: Label 'Cancelled by user.';
        CopyWithoutLocationFilterQst: Label 'Do you really want to copy without Location Filter?';

    procedure SetMatrix(var InventoryMatrixRec_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix")
    begin
        TempInventoryMatrixRec_GTT := InventoryMatrixRec_PT;
        InventoryMatrix_PT.Reset();
        if InventoryMatrix_PT.Find('-') then
            repeat
                TempInventoryMatrix_GTT.Init();
                TempInventoryMatrix_GTT.TransferFields(InventoryMatrix_PT);
                TempInventoryMatrix_GTT.Insert();
            until InventoryMatrix_PT.Next() = 0;
    end;
}

