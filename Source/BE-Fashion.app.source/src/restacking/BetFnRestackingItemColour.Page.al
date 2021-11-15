/// <summary>
/// [restacking]
/// </summary>
page 5594114 "BET FN Restacking Item Colour"
{
    Caption = 'Restacking Item Colour';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN Restacking Item Colour";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Item Description");
                    end;
                }
                field(ItemNo2; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Item No. 2.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Item Description");
                    end;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour Code.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Colour Description");
                    end;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    ApplicationArea = All;
                }
                field(ColourDescription; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    ApplicationArea = All;
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                    ApplicationArea = All;
                }
                field(KeepInStockQtyExisting; Rec."Keep in Stock Qty. existing")
                {
                    ToolTip = 'Specifies the Keep in Stock Qty. existing.';
                    ApplicationArea = All;
                }
                field(KeepInStockQty; Rec."Keep in Stock Qty.")
                {
                    ToolTip = 'Specifies the Keep in Stock Qty..';
                    ApplicationArea = All;
                }
            }
        }
    }
}

