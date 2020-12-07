/// <summary>
/// [import-export-interface]
/// Modules: 
/// </summary>
page 5407539 "BET FN Import Export Paths"
{
    // # 1077

    ApplicationArea = All;
    Caption = 'Import/Export Paths';
    PageType = List;
    SourceTable = "BET FN Import Export Path";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Productive Path"; "Productive Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Productive Path.';
                }
                field("Test Path"; "Test Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Test Path.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
            }
        }
    }

    actions
    {
    }
}

