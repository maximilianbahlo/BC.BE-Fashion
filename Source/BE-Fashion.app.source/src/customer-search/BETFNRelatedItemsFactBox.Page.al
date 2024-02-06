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
    ApplicationArea = All;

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
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("No. of Orders (FF)"; Rec."No. of Orders")
                {
                    ToolTip = 'Specifies the number of Orders.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the Brand.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ToolTip = 'Specifies the Item Category Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenItemCard)
            {
                Caption = 'Card';
                ToolTip = 'Card';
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

    procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    procedure CallTempTableCreation(var SearchTable_PT: Record "BET FN Customer Search")
    var
        BETFNCustomerSearchMgt: Codeunit "BET FN Customer Search Mgt.";
    begin
        BETFNCustomerSearchMgt.GetCustItems(SearchTable_PT, Rec);
        CurrPage.Update(false);
    end;
}

