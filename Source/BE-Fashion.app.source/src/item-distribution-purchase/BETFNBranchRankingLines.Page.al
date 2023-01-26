/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079278 "BET FN Branch Ranking Lines"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Branch Ranking Lines';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Branch Ranking Lines";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Ranking; Rec.Ranking)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking.';

                    trigger OnValidate()
                    begin
                        RankingOnAfterValidate();
                    end;
                }
                field("Share %"; Rec."Share %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Share %.';
                    DecimalPlaces = 3 : 3;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Category.';
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Direct Shipment is used.';
                }
                field("Last Document No."; Rec."Last Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Document No.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field("Location Active"; Rec."Location Active")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the location is active.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Set Sequence in Order to &Ranking';
                    Tooltip = 'Set Sequence in Order to Ranking';
                    Image = Setup;

                    trigger OnAction()
                    var
                        SetSequenceQst: Label 'Set Sequence in Order to Ranking?';
                    begin
                        if not Confirm(SetSequenceQst, false) then
                            exit;
                        RankingLine_GT.Reset();
                        RankingLine_GT.SetRange(RankingLine_GT.Code, Rec.Code);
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
                    ApplicationArea = All;
                    Caption = 'Set Sequence in Order to &Standard';
                    Tooltip = 'Set Sequence in Order to Standard';
                    Image = Restore;

                    trigger OnAction()
                    var
                        ResetSequenceQst: Label 'Reset Sequence on default?';
                    begin
                        if not Confirm(ResetSequenceQst, false) then
                            exit;
                        RankingLine_GT.Reset();
                        RankingLine_GT.SetRange(RankingLine_GT.Code, Rec.Code);
                        if RankingLine_GT.Find('-') then
                            repeat
                                Location_GT.Get(RankingLine_GT."Location Code");
                                RankingLine_GT.Sequence := Location_GT."BET FN Sequence";
                                RankingLine_GT.Modify();
                            until RankingLine_GT.Next() = 0;
                        CurrPage.Update();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Set Sequence in Order to &Ranking_Promoted"; "Set Sequence in Order to &Ranking")
                {
                }
                actionref("Set Sequence in Order to &Standard_Promoted"; "Set Sequence in Order to &Standard")
                {
                }
            }
        }
    }

    var
        RankingLine_GT: Record "BET FN Branch Ranking Lines";
        Location_GT: Record Location;

    local procedure RankingOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

