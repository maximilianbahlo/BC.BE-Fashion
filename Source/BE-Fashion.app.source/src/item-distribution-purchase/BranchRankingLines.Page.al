page 5079278 "Branch Ranking Lines"
{
    Caption = 'Branch Ranking Lines';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "Branch Ranking Lines";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; "Location Code")
                {
                }
                field(Ranking; Ranking)
                {

                    trigger OnValidate()
                    begin
                        RankingOnAfterValidate();
                    end;
                }
                field("Share %"; "Share %")
                {
                    DecimalPlaces = 3 : 3;
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field(Category; Category)
                {
                }
                field("Direct Shipment"; "Direct Shipment")
                {
                }
                field("Last Document No."; "Last Document No.")
                {
                }
                field(Name; Name)
                {
                }
                field(Sequence; Sequence)
                {
                }
                field("Location Active"; "Location Active")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Sequence")
            {
                Caption = '&Sequence';
                action("Set Sequence in Order to &Ranking")
                {
                    Caption = 'Set Sequence in Order to &Ranking';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        SetSequenceQst: Label 'Set Sequence in Order to Ranking?';
                    begin
                        if not Confirm(SetSequenceQst, false) then
                            exit;
                        RankingLine_GT.Reset();
                        RankingLine_GT.SetRange(RankingLine_GT.Code, Code);
                        if RankingLine_GT.Find('-') then
                            repeat
                                RankingLine_GT.Sequence := RankingLine_GT.Ranking;
                                RankingLine_GT.Modify();
                            until RankingLine_GT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
                separator(Action1117300003)
                {
                }
                action("Set Sequence in Order to &Standard")
                {
                    Caption = 'Set Sequence in Order to &Standard';
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ResetSequenceQst: Label 'Reset Sequence on default?';
                    begin
                        if not Confirm(ResetSequenceQst, false) then
                            exit;
                        RankingLine_GT.Reset();
                        RankingLine_GT.SetRange(RankingLine_GT.Code, Code);
                        if RankingLine_GT.Find('-') then
                            repeat
                                Location_GT.Get(RankingLine_GT."Location Code");
                                RankingLine_GT.Sequence := Location_GT.Sequence;
                                RankingLine_GT.Modify();
                            until RankingLine_GT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
            }
        }
    }

    var
        RankingLine_GT: Record "Branch Ranking Lines";
        Location_GT: Record Location;

    local procedure RankingOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

