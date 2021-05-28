#if ONPREM
/// <summary>
/// [e-mail]
/// Modules: 
/// </summary>
page 5232565 "BET FN Report PDF Path Stgs"
{
    ApplicationArea = All;
    Caption = 'Report PDF Path Storages';
    PageType = List;
    SourceTable = "BET FN Report PDF Path Storage";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Report ID"; Rec."Report ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report ID.';
                }
                field("Report Name"; Rec."Report Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report Name.';
                }
                field("Storage Mask"; Rec."Storage Mask")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Storage Mask.';
                }
                field("Filename Mask"; Rec."Filename Mask")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filename Mask.';
                }
            }
        }
    }

    actions
    {
    }
}
#endif