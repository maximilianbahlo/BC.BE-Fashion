page 5594087 "BET FN Comp.Prov.ItemSel. Card"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Component Providing Item Selection';
    PageType = CardPart;
    SourceTable = "BET FN Comp. Prov. Item Sel.";
    SourceTableTemporary = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    DataCaptionExpression = '';
    Extensible = true;
    Permissions =
        tabledata Item = r,
        tabledata "Item Variant" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                group(OldItem)
                {
                    Caption = 'Old Item';
                    Visible = ReplaceItem;

                    field("Old Item No."; Rec."Old Item No.")
                    {
                        Visible = ReplaceItem;
                        Editable = false;
                    }
                    field("Old Variant Code"; Rec."Old Variant Code")
                    {
                        Visible = ReplaceItem;
                        Editable = false;
                    }
                    field("Old Colour Code"; Rec."Old Colour Code")
                    {
                        Visible = ReplaceItem;
                        Editable = false;
                    }
                    field("Old Quantity"; Rec."Old Quantity")
                    {
                        Visible = ReplaceItem;
                        Editable = false;
                        DecimalPlaces = 0 : 2;
                    }
                }
                group(NewItem)
                {
                    Caption = 'New Item';

                    field("New Item No."; Rec."New Item No.")
                    {
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            OldItem, NewItem : Record Item;
                        begin
                            NewItem.Reset();
                            NewItem.FilterGroup(2);
                            NewItem.SetRange("BET FN Ingredient", true);
                            NewItem.FilterGroup(0);

                            if ReplaceItem then
                                if OldItem.Get(Rec."Old Item No.") then begin
                                    NewItem.FilterGroup(2);
                                    NewItem.SetFilter("No.", '<>%1', OldItem."No.");
                                    NewItem.FilterGroup(0);
                                end;

                            OnBeforeLookupNewItem(OldItem, NewItem, ReplaceItem);

                            if Page.RunModal(0, NewItem) = Action::LookupOK then
                                Rec.Validate("New Item No.", NewItem."No.");
                        end;
                    }
                    field("New Variant Code"; Rec."New Variant Code")
                    {
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemVariant: Record "Item Variant";
                        begin
                            ItemVariant.Reset();
                            ItemVariant.SetRange("Item No.", Rec."New Item No.");
                            if ReplaceItem then
                                ItemVariant.SetRange("BET FN Colour", Rec."Old Colour Code");
                            if Page.RunModal(0, ItemVariant) = Action::LookupOK then begin
                                Rec."New Variant Code" := ItemVariant.Code;
                                Rec."New Colour Code" := ItemVariant."BET FN Colour";
                            end;
                        end;

                        trigger OnValidate()
                        var
                            ItemVariant: Record "Item Variant";
                        begin
                            if ItemVariant.Get(Rec."New Item No.", Rec."New Variant Code") then
                                Rec."New Colour Code" := ItemVariant."BET FN Colour"
                            else
                                Rec."New Colour Code" := '';
                        end;
                    }
                    field("New Colour Code"; Rec."New Colour Code")
                    {
                        Editable = false;
                    }
                    field("New Quantity"; Rec."New Quantity")
                    {
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
            }
        }
    }


    var
        ReplaceItem: Boolean;

    internal procedure SetReplaceItem(ReplaceItem_P: Boolean)
    begin
        ReplaceItem := ReplaceItem_P;
    end;

    internal procedure SetSingleRecord(var TempBETFNCompProvItemSel: Record "BET FN Comp. Prov. Item Sel." temporary)
    begin
        Rec.Copy(TempBETFNCompProvItemSel, true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeLookupNewItem(OldItem: Record Item; var NewItem: Record Item; ReplaceItem: Boolean)
    begin
    end;

    trigger OnOpenPage()
    var
        AddItemLbl: Label 'Add Item';
        ReplaceItemLbl: Label 'Replace Item';
    begin
        if ReplaceItem then
            CurrPage.Caption := ReplaceItemLbl
        else
            CurrPage.Caption := AddItemLbl;
    end;
}

