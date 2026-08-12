/// <summary>
/// [import-export-interface]
/// Modules: 
/// </summary>
page 5407539 "BET FN Import Export Paths"
{
    AccessByPermission = tabledata "BET FN Import Export Path" = R;
    ApplicationArea = All;
    Caption = 'Import/Export Paths';
    PageType = List;
    SourceTable = "BET FN Import Export Path";
    UsageCategory = Lists;
    Extensible = true;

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
                field("Productive Path"; Rec."Productive Path")
                {
                }
                field("Test Path"; Rec."Test Path")
                {
                }
                field("File Name"; Rec."File Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

