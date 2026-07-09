namespace BeTerna.Fashion.WAIRConnector;

page 5241095 "Fashion-WAIR Activities"
{
    Caption = 'Fashion-WAIR Activities';
    PageType = CardPart;
    ApplicationArea = All;
    Extensible = true;
    UsageCategory = None;
    SourceTable = "Fashion-WAIR Cue";
    Permissions = tabledata "Fashion-WAIR Cue" = i;

    layout
    {
        area(Content)
        {
            cuegroup(StockTargets)
            {
                Caption = 'Stock Targets';

                field("Stock Target Open"; Rec."Stock Target Open")
                {
                }
                field("Stock Target Failures"; Rec."Stock Target Failures")
                {
                    StyleExpr = StockTargetsStyleExpr;
                }
            }
            cuegroup(Transfers)
            {
                Caption = 'Transfers';

                field("Transfer Open"; Rec."Transfer Open")
                {
                }
                field("Transfer Failures"; Rec."Transfer Failures")
                {
                    StyleExpr = TransfersStyleExpr;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {

        }
    }

    var
        TransfersStyleExpr: Text;
        StockTargetsStyleExpr: Text;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert(false);
        end;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        Clear(TransfersStyleExpr);
        Clear(StockTargetsStyleExpr);

        if Rec."Stock Target Failures" > 0 then
            StockTargetsStyleExpr := Format(PageStyle::Unfavorable);

        if Rec."Transfer Failures" > 0 then
            TransfersStyleExpr := Format(PageStyle::Unfavorable);
    end;
}