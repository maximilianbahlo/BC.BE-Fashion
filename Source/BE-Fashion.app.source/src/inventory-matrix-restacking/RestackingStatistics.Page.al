page 5407807 "Restacking Statistics"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Restacking Statistics';
    Editable = false;

    layout
    {
        area(content)
        {
            field(USERID; UserId())
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User.';
                Caption = 'User';
            }
            field("No. Of Items In Restacking"; NoOfItemsInRestacking_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Items.';
                Caption = 'No. of Items';

                trigger OnDrillDown()
                begin
                    DrillDownLines();
                end;
            }
            field("No. Of Transfers In Restacking"; NoOfTransfersInRestacking_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Transfers.';
                Caption = 'No. of Transfers';

                trigger OnDrillDown()
                begin
                    DrillDownLines();
                end;
            }
            field("Qty. In Restacking"; QtyInRestacking_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Quantity.';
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
        NoOfItemsInRestacking_G: Integer;
        QtyInRestacking_G: Decimal;
        NoOfTransfersInRestacking_G: Integer;

    [Scope('OnPrem')]
    procedure UpdateRestackingStatistics()
    var
        InvRestackingLines_LT: Record "Inventory Restacking Lines";
        ItemTemp_LTT: Record Item temporary;
        InvRestackingLinesTemp_LTT: Record "Inventory Restacking Lines" temporary;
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
                if not ItemTemp_LTT.Get(InvRestackingLines_LT."Item No.") then begin
                    NoOfItemsInRestacking_G := NoOfItemsInRestacking_G + 1;
                    ItemTemp_LTT.Init();
                    ItemTemp_LTT."No." := InvRestackingLines_LT."Item No.";
                    ItemTemp_LTT.Insert();
                end;

                InvRestackingLinesTemp_LTT.Reset();
                InvRestackingLinesTemp_LTT.SetRange("From Location", InvRestackingLines_LT."From Location");
                InvRestackingLinesTemp_LTT.SetRange("To Location", InvRestackingLines_LT."To Location");
                if InvRestackingLinesTemp_LTT.IsEmpty() then begin
                    NoOfTransfersInRestacking_G := NoOfTransfersInRestacking_G + 1;
                    InvRestackingLinesTemp_LTT.Init();
                    InvRestackingLinesTemp_LTT."From Location" := InvRestackingLines_LT."From Location";
                    InvRestackingLinesTemp_LTT."To Location" := InvRestackingLines_LT."To Location";
                    InvRestackingLinesTemp_LTT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 1;
                    InvRestackingLinesTemp_LTT.Insert();
                end;

                QtyInRestacking_G := QtyInRestacking_G + InvRestackingLines_LT.Quantity;
            until InvRestackingLines_LT.Next() = 0;
        end;
    end;

    local procedure DrillDownLines()
    var
        InventoryRestackingLines_LT: Record "Inventory Restacking Lines";
    begin
        InventoryRestackingLines_LT.Reset();
        InventoryRestackingLines_LT.SetRange("User ID", UserId());
        Page.Run(0, InventoryRestackingLines_LT);
    end;
}

