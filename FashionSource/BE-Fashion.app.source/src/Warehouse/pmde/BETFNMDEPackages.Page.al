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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the Package Number.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity in Package.';
                }
#pragma warning disable AW0009
                field("Picking Container Picture"; Rec."Picking Container Picture")
                {
#pragma warning restore AW0009
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Package Details")
            {
                Caption = 'Package Details';
                ToolTip = 'Package Details';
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

