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
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Productive Path"; Rec."Productive Path")
                {
                    ToolTip = 'Specifies the Productive Path.';
                }
                field("Test Path"; Rec."Test Path")
                {
                    ToolTip = 'Specifies the Test Path.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
            }
        }
    }

    actions
    {
    }
}

