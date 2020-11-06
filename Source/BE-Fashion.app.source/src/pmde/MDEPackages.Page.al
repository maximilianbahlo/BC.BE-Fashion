/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407702 "MDE Packages"
{
    Caption = 'MDE Packages';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Package Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Package Number.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity in Package.';
                }
                field("Picking Container Picture"; "Picking Container Picture")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Picture for the Container.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Package Details")
            {
                ApplicationArea = All;
                Caption = 'Package Details';
                Tooltip = 'Package Details';
                Gesture = LeftSwipe;
                Image = DateRange;
                Promoted = true;
                Scope = Repeater;

                trigger OnAction()
                var
                    MDEPickWhseMgt_LC: Codeunit "MDE Pick Whse. Mgt.";
                begin
                    MDEPickWhseMgt_LC.ShowPackageDetails("No.");
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcFields("Picking Container Picture");
    end;
}

