/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5232644 "BET FN Replenishment Statistic"
{
    // Fashion NOS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Replenishment Statistic';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Replenishment Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Quantity to replace"; QtyToReplace_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to replace.';
                    BlankZero = true;
                    Caption = 'Quantity to replace';
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity not to replace"; QtyNotToReplace_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity not to replace.';
                    BlankZero = true;
                    Caption = 'Quantity not possible to replace';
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
        QtyToReplace_G: Decimal;
        QtyNotToReplace_G: Decimal;
}

