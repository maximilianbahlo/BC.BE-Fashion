page 5407527 "Related Items FactBox"
{
    // BEDAV USC 23.07.14
    // beterna KWE 22.07.2019 - OpenItemCard() Aufruf angepasst

    Caption = 'Related Items';
    PageType = ListPart;
    SourceTable = "Related Items Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control5079210)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("No. of Orders (FF)"; "No. of Orders")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Visible = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Visible = false;
                }
                field(Brand; Brand)
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Item Category Description"; "Item Category Description")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                    Visible = false;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(OpenItemCard)
            {
                Caption = 'Card';
                Image = Card;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    ItemFunctions_LC: Codeunit "Item Functions";
                begin
                    if Item_LT.Get("Item No.") then
                        // beterna KWE 22.07.2019 - Aufruf angepasst
                        ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
                end;
            }
        }
    }

    [Scope('OnPrem')]
    procedure DeleteTempTable()
    begin
        Reset();
        DeleteAll();
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure CallTempTableCreation(var SearchTable_PT: Record "Customer Search")
    var
        SearchMgt_LC: Codeunit "Search Mgt.";
    begin
        SearchMgt_LC.GetCustItems(SearchTable_PT, Rec);
        CurrPage.Update(false);
    end;
}

