/// <summary>
/// ListPart for BET FN Item Search
/// </summary>
page 5581095 "BET FN Item Search ListPart"
{
    ApplicationArea = All;
    Caption = 'Items';
    PageType = ListPart;
    SourceTable = "BET FN Item Search";
    SourceTableTemporary = true;
    Extensible = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    LinksAllowed = false;
    Permissions = tabledata "BET FN Item Search" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079223)
            {
                Editable = false;
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                }
                field("No. 2"; Rec."No. 2")
                {
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field(Brand; Rec.Brand)
                {
                    Visible = false;
                }
                field("Division Code"; Rec."Division Code")
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup Code"; Rec."Main Waregroup Code")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisible;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
            }
        }
    }
    var

        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;

    local procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    procedure SetTempSearchTable(var SearchTable_PT: Record "BET FN Item Search")
    begin
        DeleteTempTable();
        if SearchTable_PT.FindSet() then
            repeat
                Rec.Init();
                Rec := SearchTable_PT;
                Rec.Insert();
            until SearchTable_PT.Next() = 0;
        CurrPage.Update(false);
    end;

    procedure SetFieldVisibility(DivVisible: Boolean; MWGVisible: Boolean; ICCodeVisible: Boolean)

    begin
        DivisionVisible := DivVisible;
        MainWaregroupVisible := MWGVisible;
        ItemCategoryCodeVisible := ICCodeVisible;
    end;

    procedure GetSelected(): Record "BET FN Item Search"
    begin
        exit(Rec);
    end;

    procedure GetSelectedRecords(var TempSelRec: Record "BET FN Item Search" temporary): Boolean
    begin
        TempSelRec.Copy(Rec, true);
        CurrPage.SetSelectionFilter(TempSelRec);
        exit(not TempSelRec.IsEmpty());
    end;
}
