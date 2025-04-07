/// <summary>
/// [restacking]
/// </summary>
page 5594114 "BET FN Restacking Item Colour"
{
    Caption = 'Restacking Item Colour';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN Restacking Item Colour";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Item Description");
                    end;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Item Description");
                    end;
                }
                field(Colour; Rec.Colour)
                {
                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Colour Description");
                    end;
                }
                field(ItemDescription; Rec."Item Description")
                {
                }
                field(ColourDescription; Rec."Colour Description")
                {
                }
                field(Season; Rec.Season)
                {
                }
                field(KeepInStockQtyExisting; Rec."Keep in Stock Qty. existing")
                {
                }
                field(KeepInStockQty; Rec."Keep in Stock Qty.")
                {
                }
            }
        }
    }
}

