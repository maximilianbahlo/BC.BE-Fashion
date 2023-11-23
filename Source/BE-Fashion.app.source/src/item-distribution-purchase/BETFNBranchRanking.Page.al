/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079277 "BET FN Branch Ranking"
{
    ApplicationArea = All;
    Caption = 'Branch Ranking';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Branch Ranking";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field("No. of Branches"; Rec."No. of Branches")
                {
                    ToolTip = 'Specifies the number of Branches.';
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
            group("&Branch Ranking")
            {
                Caption = 'Branch Ranking';
                action(Shares)
                {
                    Caption = 'Shares';
                    ToolTip = 'Shares';
                    Image = View;
                    RunObject = page "BET FN Branch Ranking Lines";
                    RunPageLink = Code = field(Code);
                    RunPageView = sorting(Code, "Location Code");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action(Initialize)
                {
                    Caption = 'Initialize';
                    ToolTip = 'Initialize';
                    Image = Start;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        InitRankingForPurchaserQst: Label 'Initialize ranking %1 for purchaser %2 now?', Comment = '%1 %2';
                    begin
                        Rec.TestField("Purchaser Code");
                        Clear(Counter_G);
                        if not ConfirmManagement.GetResponse(StrSubstNo(InitRankingForPurchaserQst, Rec.Code, Rec."Purchaser Code"), false) then
                            exit;

                        BranchRankLines_GT.SetRange(BranchRankLines_GT.Code, Rec.Code);
                        BranchRankLines_GT.DeleteAll();
                        Location_GT.Reset();
                        Location_GT.SetCurrentKey("BET FN Ranking", "BET FN Sequence");
                        Location_GT.SetRange("Use As In-Transit", false);
                        Location_GT.Ascending(false);
                        Location_GT.SetFilter("BET FN Ranking", '<>%1', 0);
                        if Location_GT.Find('-') then
                            repeat
                                Counter_G += 1;
                                BranchRankLines_GT.Init();
                                BranchRankLines_GT.Code := Rec.Code;
                                BranchRankLines_GT."Location Code" := Location_GT.Code;
                                BranchRankLines_GT.Validate(Ranking, Location_GT."BET FN Ranking");
                                BranchRankLines_GT."Creation Date" := WorkDate();
                                BranchRankLines_GT."Direct Shipment" := Location_GT."BET FN Direct Shipment";
                                BranchRankLines_GT.Sequence := Counter_G;
                                BranchRankLines_GT.Insert();
                            until Location_GT.Next() = 0;
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Initialize_Promoted; Initialize)
                {
                }
                actionref(Shares_Promoted; Shares)
                {
                }
            }
        }
    }

    var
        BranchRankLines_GT: Record "BET FN Branch Ranking Lines";
        Location_GT: Record Location;
        Counter_G: Integer;
}

