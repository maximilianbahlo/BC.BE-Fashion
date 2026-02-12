/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407807 "BET FN Restacking Statistics"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Restacking Statistics';
    Editable = false;
    Extensible = true;
    Permissions = tabledata "BET FN Inventory Rstkg Lns" = ri;

    layout
    {
        area(Content)
        {
            field(USERID; UserId())
            {
                ToolTip = 'Specifies the User.';
                Caption = 'User';
            }
            field("No. Of Items In Restacking"; NoOfItemsInRestacking_G)
            {
                ToolTip = 'Specifies the number of Items.';
                Caption = 'No. of Items';

                trigger OnDrillDown()
                begin
                    DrillDownLines();
                end;
            }
            field("No. Of Transfers In Restacking"; NoOfTransfersInRestacking_G)
            {
                ToolTip = 'Specifies the number of Transfers.';
                Caption = 'No. of Transfers';

                trigger OnDrillDown()
                begin
                    DrillDownLines();
                end;
            }
            field("Qty. In Restacking"; QtyInRestacking_G)
            {
                ToolTip = 'Specifies the Quantity.';
                Caption = 'Quantity';

                trigger OnDrillDown()
                begin
                    DrillDownLines();
                end;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        UpdateRestackingStatistics();
    end;

    var
        QtyInRestacking_G: Decimal;
        NoOfItemsInRestacking_G: Integer;
        NoOfTransfersInRestacking_G: Integer;

    procedure UpdateRestackingStatistics()
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        TempInvRestackingLines_LTT: Record "BET FN Inventory Rstkg Lns" temporary;
        TempItem_LTT: Record Item temporary;
        NextLineNo_L: Integer;
    begin
        NoOfItemsInRestacking_G := 0;
        NoOfTransfersInRestacking_G := 0;
        QtyInRestacking_G := 0;
        InvRestackingLines_LT.Reset();
        InvRestackingLines_LT.SetRange("User ID", UserId());
        if InvRestackingLines_LT.Find('-') then begin
            NextLineNo_L := 1;
            repeat
                if not TempItem_LTT.Get(InvRestackingLines_LT."Item No.") then begin
                    NoOfItemsInRestacking_G := NoOfItemsInRestacking_G + 1;
                    TempItem_LTT.Init();
                    TempItem_LTT."No." := InvRestackingLines_LT."Item No.";
                    TempItem_LTT.Insert();
                end;

                TempInvRestackingLines_LTT.Reset();
                TempInvRestackingLines_LTT.SetRange("From Location", InvRestackingLines_LT."From Location");
                TempInvRestackingLines_LTT.SetRange("To Location", InvRestackingLines_LT."To Location");
                if TempInvRestackingLines_LTT.IsEmpty() then begin
                    NoOfTransfersInRestacking_G := NoOfTransfersInRestacking_G + 1;
                    TempInvRestackingLines_LTT.Init();
                    TempInvRestackingLines_LTT."From Location" := InvRestackingLines_LT."From Location";
                    TempInvRestackingLines_LTT."To Location" := InvRestackingLines_LT."To Location";
                    TempInvRestackingLines_LTT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 1;
                    TempInvRestackingLines_LTT.Insert();
                end;

                QtyInRestacking_G := QtyInRestacking_G + InvRestackingLines_LT.Quantity;
            until InvRestackingLines_LT.Next() = 0;
        end;
    end;

    local procedure DrillDownLines()
    var
        InventoryRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        PageManagement: Codeunit "Page Management";
    begin
        InventoryRestackingLines_LT.Reset();
        InventoryRestackingLines_LT.SetRange("User ID", UserId());
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(InventoryRestackingLines_LT), InventoryRestackingLines_LT);
    end;
}

