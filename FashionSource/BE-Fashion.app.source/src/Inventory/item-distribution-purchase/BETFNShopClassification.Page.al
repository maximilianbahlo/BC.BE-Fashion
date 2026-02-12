/// <summary>
/// [item-distribution-purchase]
/// Modules: 
/// </summary>
page 5079266 "BET FN Shop Classification"
{
    ApplicationArea = All;
    Caption = 'Shop Classes';
    PageType = List;
    SourceTable = "BET FN Shop Classification";
    UsageCategory = Lists;
    SourceTableView = sorting(Sequence);
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field("Default Turnover Distrib. %"; Rec."Default Turnover Distrib. %")
                {
                    Editable = (not ShareVisible_G);
                    Enabled = (not ShareVisible_G);
                    Visible = (not ShareVisible_G);
                }
                field("Share of Branches %"; Rec."Share of Branches %")
                {
                    Editable = ShareVisible_G;
                    Enabled = ShareVisible_G;
                    Visible = ShareVisible_G;
                }
                field("Share Total %"; Rec."Share Total %")
                {
                    DrillDown = false;
                    Lookup = false;
                    Visible = ShareVisible_G;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();

        ShareVisible_G := FashionSetup_LT."Calculation Type Shop Class" = FashionSetup_LT."Calculation Type Shop Class"::"Share of Branches %";
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        Rec.TestShare();
    end;

    var
        ShareVisible_G: Boolean;
}

