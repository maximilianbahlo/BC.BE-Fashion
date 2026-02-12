/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5232644 "BET FN Replenishment Statistic"
{
    // Fashion NOS

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Replenishment Statistic';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Replenishment Header";
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Quantity to replace"; QtyToReplace_G)
                {
                    ToolTip = 'Specifies the Quantity to replenish.';
                    BlankZero = true;
                    Caption = 'Quantity to replenish';
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity not to replace"; QtyNotToReplace_G)
                {
                    ToolTip = 'Specifies the Quantity not to replenish.';
                    BlankZero = true;
                    Caption = 'Quantity not possible to replenish';
                    DecimalPlaces = 0 : 2;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        ReplacementMgt_LC: Codeunit "BET FN Replenishment Mgt";
    begin
        ReplacementMgt_LC.CalcReplenishmentStatistic(Rec, QtyToReplace_G, QtyNotToReplace_G);
    end;

    var
        QtyNotToReplace_G: Decimal;
        QtyToReplace_G: Decimal;
}

