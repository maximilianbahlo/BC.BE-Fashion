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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field(Default; Rec.Default)
                {
                    Caption = 'Default';
                }

            }
        }
    }
}