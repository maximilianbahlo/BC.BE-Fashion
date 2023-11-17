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

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Item Description");
                    end;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Item Description");
                    end;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Colour Description");
                    end;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field(KeepInStockQtyExisting; Rec."Keep in Stock Qty. existing")
                {
                    ToolTip = 'Specifies the Keep in Stock Qty. existing.';
                }
                field(KeepInStockQty; Rec."Keep in Stock Qty.")
                {
                    ToolTip = 'Specifies the Keep in Stock Qty..';
                }
            }
        }
    }
}

