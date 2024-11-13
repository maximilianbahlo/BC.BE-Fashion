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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Ranking; Rec.Ranking)
                {
                    ToolTip = 'Specifies the Ranking.';

                    trigger OnValidate()
                    begin
                        RankingOnAfterValidate();
                    end;
                }
                field("Share %"; Rec."Share %")
                {
                    ToolTip = 'Specifies the Share %.';
                    DecimalPlaces = 3 : 3;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field(Category; Rec.Category)
                {
                    ToolTip = 'Specifies the Category.';
                }
                field("Direct Shipment"; Rec."Direct Shipment")
                {
                    ToolTip = 'Specifies if Direct Shipment is used.';
                }
                field("Last Document No."; Rec."Last Document No.")
                {
                    ToolTip = 'Specifies the Last Document No.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
                field("Location Active"; Rec."Location Active")
                {
                    ToolTip = 'Specifies if the location is active.';
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            group("&Sequence")
            {
                Caption = 'Sequence';
                action("Set Sequence in Order to &Ranking")
                {
                    Caption = 'Set Sequence in Order to Ranking';
                    ToolTip = 'Set Sequence in Order to Ranking';
                    Image = Setup;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        SetSequenceQst: Label 'Set Sequence in Order to Ranking?';
                    begin
                        if not ConfirmManagement.GetResponse(SetSequenceQst, false) then
                            exit;
                        RankingLine_GT.Reset();
                        RankingLine_GT.SetRange(RankingLine_GT.Code, Rec.Code);
                        if RankingLine_GT.Find('-') then
                            repeat
                                RankingLine_GT.Sequence := RankingLine_GT.Ranking;
                                RankingLine_GT.Modify();
                            until RankingLine_GT.Next() = 0;
                        CurrPage.Update(false);
                    end;
                }
                separator(Action1117300003)
                {
                }
                action("Set Sequence in Order to &Standard")
                {
                    Caption = 'Set Sequence in Order to Standard';
                    ToolTip = 'Set Sequence in Order to Standard';
                    Image = Restore;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        ResetSequenceQst: Label 'Reset Sequence on default?';
                    begin
                        if not ConfirmManagement.GetResponse(ResetSequenceQst, false) then
                            exit;
                        RankingLine_GT.Reset();
                        RankingLine_GT.SetRange(RankingLine_GT.Code, Rec.Code);
                        if RankingLine_GT.Find('-') then
                            repeat
                                Location_GT.Get(RankingLine_GT."Location Code");
                                RankingLine_GT.Sequence := Location_GT."BET FN Sequence";
                                RankingLine_GT.Modify();
                            until RankingLine_GT.Next() = 0;
                        CurrPage.Update(false);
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

