/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407702 "BET FN MDE Packages"
{
    Caption = 'MDE Packages';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Package Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Package Number.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity in Package.';
                }
                field("Picking Container Picture"; Rec."Picking Container Picture")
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
                Scope = Repeater;

                trigger OnAction()
                var
                    MDEPickWhseMgt_LC: Codeunit "BET FN MDE Pick Whse Mgt";
                begin
                    MDEPickWhseMgt_LC.ShowPackageDetails(Rec."No.");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("Package Details_Promoted"; "Package Details")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Picking Container Picture");
    end;
}

