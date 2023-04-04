page 5407570 "BET FN Mobile Assigned Colours"
{
    // version FN10.00,BE-Store,Demo

    Caption = 'Assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control5079214)
            {
                field(ItemNo; Rec."Item No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                }
                field(ColourCode; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the value of the Colour Code field.';
                    ApplicationArea = All;
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the value of the Colour Description field.';
                    ApplicationArea = All;
                }
                field(StatisticColourCode; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the value of the Statistic Colour Code field.';
                    ApplicationArea = All;
                }
                // #TODO beterna CLI 21.10.21 fehlende Felder auskommentiert...
                // field(Inventory; Inventory)
                // {
                // }
                // field(ItemBaseUnitOfMeasure; "Item Base Unit of Measure")
                // {
                // }
                // field(UnitPrice; "Unit Price")
                // {
                // }
                // ... beterna CLI 21.10.21
                field(PictureMedia; Rec."Picture (Media)")
                {
                    ToolTip = 'Specifies the value of the Picture (Media) field.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ShowInventoryLoc)
            {
                Caption = 'Inventory Store';
                Image = ItemAvailability;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Scope = Repeater;
                ToolTip = 'Executes the ShowInventoryLoc action.';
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
                Scope = Repeater;
                ToolTip = 'Executes the ShowInventoryAll action.';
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
                Scope = Repeater;
                ToolTip = 'Executes the ShowItemInformation action.';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    OpenMatrix(BETFNMobileStoremanagerMgt.GetStore(true), true, true, true);
                end;
            }
        }
    }

    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";

    local procedure OpenMatrix(LocationFilter_P: Code[250]; ShowInventory_P: Boolean; ShowSales_P: Boolean; ShowPurchOrder_P: Boolean)
    var
        Item: Record Item;
    begin
        Item.Get(Rec."Item No.");
        Item.SetFilter("BET FN Colour Filter", Rec."Colour Code");
        if LocationFilter_P <> '' then
            Item.SetFilter("Location Filter", LocationFilter_P);

        BETFNMobileStoremanagerMgt.OpenItemInfoMatrix(Item, ShowInventory_P, ShowSales_P, ShowPurchOrder_P);
    end;
}

