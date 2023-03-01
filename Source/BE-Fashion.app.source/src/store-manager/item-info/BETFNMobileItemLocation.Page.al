/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232698 "BET FN Mobile Item Location"
{
    PageType = List;
    UsageCategory = None;
    SourceTable = "Warehouse Employee";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    Caption = 'Locations';


    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the code of the location in which the employee works.';
                }
                field("Default"; Rec.Default)
                {
                    ApplicationArea = All;
                    Caption = 'Default';
                    ToolTip = 'Specifies that the location code that is defined as the default location for this employee''s activities.';
                }

            }
        }
    }
}