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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("No. of Branches"; Rec."No. of Branches")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Branches.';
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
            group("&Branch Ranking")
            {
                Caption = '&Branch Ranking';
                action(Shares)
                {
                    ApplicationArea = All;
                    Caption = 'Shares';
                    Tooltip = 'Shares';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Branch Ranking Lines";
                    RunPageLink = Code = FIELD(Code);
                    RunPageView = SORTING(Code, "Location Code");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action(Initialize)
                {
                    ApplicationArea = All;
                    Caption = 'Initialize';
                    Tooltip = 'Initialize';
                    Image = Start;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        "InitRankingFor PurchaserQst": Label 'Initialize ranking %1 for purchaser %2 now?', Comment = '%1 %2';
                    begin
                        Rec.TestField("Purchaser Code");
                        Clear(Counter_G);
                        if not Confirm("InitRankingFor PurchaserQst", false, Rec.Code, Rec."Purchaser Code") then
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
    }

    var
        BranchRankLines_GT: Record "BET FN Branch Ranking Lines";
        Location_GT: Record Location;
        Counter_G: Integer;
}

