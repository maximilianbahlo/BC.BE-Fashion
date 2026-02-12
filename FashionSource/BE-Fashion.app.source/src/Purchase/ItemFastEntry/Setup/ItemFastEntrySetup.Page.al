namespace BeTerna.Fashion.Inventory.ItemFastEntry.Setup;

page 5079242 "Item Fast Entry Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Item Fast Entry Setup";
    Caption = 'Item Fast Entry Setup';
    Extensible = true;
    DeleteAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Item Fast Entry Item Type"; Rec."Item Fast Entry Item Type")
                {
                }
                field("Item F. E. GTIN Cr. Type"; Rec."Item F. E. GTIN Cr. Type")
                {
                }
                field("Item F. E. Creation Type"; Rec."Item F. E. Creation Type")
                {
                }
                field("Cr. int. GTINs on colour copy"; Rec."Cr. int. GTINs on colour copy")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Clear(Rec);
            Rec.Insert();
        end;
    end;
}