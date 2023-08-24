/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138638 "BET FN Planning Setup"
{
    ApplicationArea = All;
    Caption = 'Planning Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Planning Setup";
    UsageCategory = Administration;
    DataCaptionExpression = '';

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Series.';
                    TableRelation = "No. Series";
                }
                field("No. of Records for Warning"; Rec."No. of Records for Warning")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Records for Warning.';
                }
                field("Assume Reference Values"; Rec."Assume Reference Values")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assume Reference Values.';
                    Visible = false;

                    ObsoleteState = Pending;
                    ObsoleteTag = '22.3';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
                }
                field("Default Layout Template"; Rec."Default Layout Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Layout Template.';
                }
                field("Auto Filter On Level Changing"; Rec."Auto Filter On Level Changing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Auto Filter On Level Changing.';
                }
                field("Default Calculation Type"; Rec."Default Calculation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Calculation Type.';
                    Visible = false;

                    ObsoleteState = Pending;
                    ObsoleteTag = '22.3';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
                }
                field("Show Fixed Column"; Rec."Show Fixed Column")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show Fixed Column.';
                }
                field("Calculation RIT"; Rec."Calculation RIT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation RIT.';
                    Visible = false;

                    ObsoleteState = Pending;
                    ObsoleteTag = '22.3';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
                }
                field("No Future Seasons"; Rec."No Future Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Future Seasons.';
                    Visible = false;

                    ObsoleteState = Pending;
                    ObsoleteTag = '22.3';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
                }
                field("Dateformula Outst. Orders"; Rec."Dateformula Outst. Orders")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dateformula Outst. Orders.';
                }
                field("Show Line Information"; Rec."Show Line Information")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show Line Information.';
                }
            }
            group(Export)
            {
                Caption = 'Export';
                field("Check For Unsaved Lines"; Rec."Check For Unsaved Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Check for unsaved lines at document release';
                }
                field("Export Table No."; Rec."Export Table No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Table No.';
                }
                field("Date Field in Export Table"; Rec."Date Field in Export Table")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Field in Export Table.';
                }
                field("PK Field in Export Table"; Rec."PK Field in Export Table")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the PK Field in Export Table.';
                }
                field("Doc. No. Field in Export Table"; Rec."Doc. No. Field in Export Table")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Doc. No. Field in Export Table.';
                }
                field("Export Season"; Rec."Export Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Season.';
                }
                field("Season Field in Export Table"; Rec."Season Field in Export Table")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Field in Export Table.';
                }
            }
            group("Dimension Assignments")
            {
                Caption = 'Dimension Assignments';
                field("Dimension Assignment 1"; Rec."Dimension Assignment 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Assignment 1.';
                }
                field("Dimension Assignment 2"; Rec."Dimension Assignment 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Assignment 2.';
                }
                field("Dimension Assignment 3"; Rec."Dimension Assignment 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Assignment 3.';
                }
                field("Dimension Assignment 4"; Rec."Dimension Assignment 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Assignment 4.';
                }
            }
            group("OTB Levels:")
            {
                Caption = 'OTB Levels';
                field("OTB Level 1"; Rec."OTB Level 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OTB Level 1.';
                }
                field("OTB Level 2"; Rec."OTB Level 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OTB Level 2.';
                }
                field("OTB Level 3"; Rec."OTB Level 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OTB Level 3.';
                }
                field("OTB Level 4"; Rec."OTB Level 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OTB Level 4.';
                }
            }
            group(Update)
            {
                Caption = 'Update';
                Visible = false;
                field("Next Update Fash. Stat. Entr."; Rec."Next Update Fash. Stat. Entr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Next Update Fash. Stat. Entr.';
                    Caption = 'Statistic Entry';
                    Visible = false;

                    ObsoleteState = Pending;
                    ObsoleteTag = '22.3';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(UpdateStatistic)
            {
                ApplicationArea = All;
                Caption = 'Update Statistic Table';
                Tooltip = 'Update Statistic Table';
                Image = CalculateLines;

                trigger OnAction()
                var
                    BETFNPlanningCreateStat: Codeunit "BET FN Planning Create Stat.";
                begin
                    BETFNPlanningCreateStat.CreateStatistics(true);
                end;
            }
            action(InitPlanningSetup)
            {
                ApplicationArea = All;
                Caption = 'Init Planning Setup';
                Tooltip = 'Init Planning Setup';
                Image = Setup;

                trigger OnAction()
                var
                    BETFNInitPlanningSetup: Codeunit "BET FN Init Planning Setup";
                begin
                    BETFNInitPlanningSetup.Run();
                end;
            }
        }
    }
}