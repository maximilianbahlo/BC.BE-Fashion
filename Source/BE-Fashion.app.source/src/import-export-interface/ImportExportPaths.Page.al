page 5407539 "Import/Export Paths"
{
    // # 1077

    Caption = 'Import/Export Paths';
    PageType = List;
    SourceTable = "Import/Export Path";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Productive Path"; "Productive Path")
                {
                }
                field("Test Path"; "Test Path")
                {
                }
                field("File Name"; "File Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

