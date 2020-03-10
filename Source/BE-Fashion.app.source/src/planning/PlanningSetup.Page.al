page 5138638 "Planning Setup"
{
    Caption = 'Planning Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Planning Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No. Series"; "No. Series")
                {
                    TableRelation = "No. Series";
                }
                field("No. of Records for Warning"; "No. of Records for Warning")
                {
                }
                field("Assume Reference Values"; "Assume Reference Values")
                {
                }
                field("Default Layout Template"; "Default Layout Template")
                {
                }
                field("Auto Filter On Level Changing"; "Auto Filter On Level Changing")
                {
                }
                field("Default Calculation Type"; "Default Calculation Type")
                {
                }
                field("Show Fixed Column"; "Show Fixed Column")
                {
                }
                field("Calculation RIT"; "Calculation RIT")
                {
                }
                field("No Future Seasons"; "No Future Seasons")
                {
                }
                field("Dateformula Outst. Orders"; "Dateformula Outst. Orders")
                {
                }
                field("Show Line Information"; "Show Line Information")
                {
                }
            }
            group(Export)
            {
                Caption = 'Export';
                field("Export Table No."; "Export Table No.")
                {
                }
                field("Date Field in Export Table"; "Date Field in Export Table")
                {
                }
                field("PK Field in Export Table"; "PK Field in Export Table")
                {
                }
                field("Doc. No. Field in Export Table"; "Doc. No. Field in Export Table")
                {
                }
                field("Export Season"; "Export Season")
                {
                }
                field("Season Field in Export Table"; "Season Field in Export Table")
                {
                }
                group("OTB Levels:")
                {
                    Caption = 'OTB Levels:';
                    field("OTB Level 1"; "OTB Level 1")
                    {
                    }
                    field("OTB Level 2"; "OTB Level 2")
                    {
                    }
                    field("OTB Level 3"; "OTB Level 3")
                    {
                    }
                    field("OTB Level 4"; "OTB Level 4")
                    {
                    }
                }
            }
            group(Update)
            {
                Caption = 'Update';
                field("Next Update Fash. Stat. Entr."; "Next Update Fash. Stat. Entr.")
                {
                    Caption = 'Statistic Entry';
                }
            }
        }
    }

    actions
    {
    }
}

