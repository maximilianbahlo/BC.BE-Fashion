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
                }
                field("No Future Seasons"; Rec."No Future Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Future Seasons.';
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
                group("OTB Levels:")
                {
                    Caption = 'OTB Levels:';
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
            }
            group(Update)
            {
                Caption = 'Update';
                field("Next Update Fash. Stat. Entr."; Rec."Next Update Fash. Stat. Entr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Next Update Fash. Stat. Entr.';
                    Caption = 'Statistic Entry';
                }
            }
        }
    }

    actions
    {
    }
}

