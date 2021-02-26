/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5407527 "BET FN Related Items FactBox"
{
    // BEDAV USC 23.07.14
    // beterna KWE 22.07.2019 - OpenItemCard() Aufruf angepasst

    Caption = 'Related Items';
    PageType = ListPart;
    SourceTable = "BET FN Related Items Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control5079210)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("No. of Orders (FF)"; Rec."No. of Orders")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Orders.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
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
                ApplicationArea = All;
                Caption = 'Card';
                Tooltip = 'Card';
                Image = Card;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    ItemFunctions_LC: Codeunit "BET FN Item Functions";
                begin
                    if Item_LT.Get(Rec."Item No.") then
                        // beterna KWE 22.07.2019 - Aufruf angepasst
                        ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
                end;
            }
        }
    }

    [Scope('OnPrem')]
    procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure CallTempTableCreation(var SearchTable_PT: Record "BET FN Customer Search")
    var
        BETFNCustomerSearchMgt: Codeunit "BET FN Customer Search Mgt.";
    begin
        BETFNCustomerSearchMgt.GetCustItems(SearchTable_PT, Rec);
        CurrPage.Update(false);
    end;
}

