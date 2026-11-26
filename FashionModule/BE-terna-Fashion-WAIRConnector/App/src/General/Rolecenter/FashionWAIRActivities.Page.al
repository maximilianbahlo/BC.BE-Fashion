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
            cuegroup(ReplStatusUpdates)
            {
                Caption = 'Repl. Status Updates';

                field("Repl. Status Updates Open"; Rec."Repl. Status Updates Open")
                {
                }
                field("Repl. Status Update Failures"; Rec."Repl. Status Update Failures")
                {
                    StyleExpr = ReplStatusUpdatesStyleExpr;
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
        ReplStatusUpdatesStyleExpr: Text;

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
        Clear(ReplStatusUpdatesStyleExpr);

        if Rec."Stock Target Failures" > 0 then
            StockTargetsStyleExpr := Format(PageStyle::Unfavorable);

        if Rec."Transfer Failures" > 0 then
            TransfersStyleExpr := Format(PageStyle::Unfavorable);

        if Rec."Repl. Status Update Failures" > 0 then
            ReplStatusUpdatesStyleExpr := Format(PageStyle::Unfavorable);
    end;
}