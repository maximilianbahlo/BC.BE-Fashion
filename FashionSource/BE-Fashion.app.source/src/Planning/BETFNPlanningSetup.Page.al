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
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No. Series"; Rec."No. Series")
                {
                    TableRelation = "No. Series";
                }
                field("No. of Records for Warning"; Rec."No. of Records for Warning")
                {
                }
                field("Default Layout Template"; Rec."Default Layout Template")
                {
                }
                field("Auto Filter On Level Changing"; Rec."Auto Filter On Level Changing")
                {
                }
                field("Show Fixed Column"; Rec."Show Fixed Column")
                {
                }
                field("Dateformula Outst. Orders"; Rec."Dateformula Outst. Orders")
                {
                }
                field("Show Line Information"; Rec."Show Line Information")
                {
                }
            }
            group(Export)
            {
                Caption = 'Export';
                field("Check For Unsaved Lines"; Rec."Check For Unsaved Lines")
                {
                }
                field("Export Table No."; Rec."Export Table No.")
                {
                }
                field("Date Field in Export Table"; Rec."Date Field in Export Table")
                {
                }
                field("PK Field in Export Table"; Rec."PK Field in Export Table")
                {
                }
                field("Doc. No. Field in Export Table"; Rec."Doc. No. Field in Export Table")
                {
                }
                field("Export Season"; Rec."Export Season")
                {
                }
                field("Season Field in Export Table"; Rec."Season Field in Export Table")
                {
                }
            }
            group("Dimension Assignments")
            {
                Caption = 'Dimension Assignments';
                field("Dimension Assignment 1"; Rec."Dimension Assignment 1")
                {
                }
                field("Dimension Assignment 2"; Rec."Dimension Assignment 2")
                {
                }
                field("Dimension Assignment 3"; Rec."Dimension Assignment 3")
                {
                }
                field("Dimension Assignment 4"; Rec."Dimension Assignment 4")
                {
                }
            }
            group("OTB Levels:")
            {
                Caption = 'OTB Levels';
                field("OTB Level 1"; Rec."OTB Level 1")
                {
                    ToolTip = 'Specifies the OTB Level 1.';
                }
                field("OTB Level 2"; Rec."OTB Level 2")
                {
                    ToolTip = 'Specifies the OTB Level 2.';
                }
                field("OTB Level 3"; Rec."OTB Level 3")
                {
                    ToolTip = 'Specifies the OTB Level 3.';
                }
                field("OTB Level 4"; Rec."OTB Level 4")
                {
                    ToolTip = 'Specifies the OTB Level 4.';
                }
            }
            group("NOS Dispo Planning")
            {
                field("No. Series Dispo NOS"; Rec."No. Series Dispo NOS")
                {
                }
                field("NOS Size Key Nos."; Rec."NOS Size Key Nos.")
                {
                }
                field("NOS Planning Type"; Rec."NOS Planning Type")
                {
                }
                field("NOS Show Item No. 2"; Rec."NOS Show Item No. 2")
                {
                }
                field("NOS Period Type"; Rec."NOS Period Type")
                {
                }
                field("Dispo NOS Default Factor"; Rec."Dispo NOS Default Factor")
                {
                }
                field("Dispo NOS Default Order Type"; Rec."Dispo NOS Default Order Type")
                {
                }
                field("Order Season NOS"; Rec."Order Season NOS")
                {
                }
                field("Dispo NOS Hist. Val. Edit"; Rec."Dispo NOS Hist. Val. Edit")
                {
                }
                field("NOS Hist. Purch. Qty. Basis"; Rec."NOS Hist. Purch. Qty. Basis")
                {
                }
                field("NOS Include Overdue Purch."; Rec."NOS Include Overdue Purch.")
                {
                }
                field("NOS Keep Past Plan Values"; Rec."NOS Keep Past Plan Values")
                {
                }
                field("NOS Default Periods Before"; Rec."NOS Plan Def Periods Before")
                {
                }
                field("NOS Default Periods After"; Rec."NOS Plan Def Periods After")
                {
                }
                field("NOS Calculation Periods"; Rec."NOS Calculation Periods")
                {
                }
                field("NOS Include Current Period"; Rec."NOS Include Current Period")
                {
                }
                field("NOS Count Zero Periods"; Rec."NOS Count Zero Periods")
                {
                }
                field("NOS Previous Year Mode"; Rec."NOS Previous Year Mode")
                {
                }
                field("NOS Include Transfer Demand"; Rec."NOS Include Transfer Demand")
                {
                }
            }
            group(Update)
            {
                Caption = 'Update';
                Visible = false;

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(UpdateStatistic)
            {
                Caption = 'Update Statistic Table';
                ToolTip = 'Update Statistic Table';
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
                Caption = 'Init Planning Setup';
                ToolTip = 'Init Planning Setup';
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

    trigger OnAfterGetRecord()
    begin
        Rec.InitializeNOSCalculationParameters();
    end;
}