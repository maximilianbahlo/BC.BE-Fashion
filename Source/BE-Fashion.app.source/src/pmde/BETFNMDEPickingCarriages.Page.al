/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407719 "BET FN MDE Picking Carriages"
{
    Caption = 'Pickung Carriages';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Picking Carriage Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Tooltip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    Tooltip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    Tooltip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    Tooltip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Tooltip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                }
                field("User-ID Picking"; Rec."User-ID Picking")
                {
                    Tooltip = 'Specifies the value of the User-ID Picking field.';
                    ApplicationArea = All;
                }
                field("No. Of Container"; Rec."No. Of Container")
                {
                    Tooltip = 'Specifies the value of the No. Of Container field.';
                    ApplicationArea = All;
                }
                field("No. Of Container in Used"; Rec."No. Of Container in Used")
                {
                    Tooltip = 'Specifies the value of the No. Of Container in Used field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
                {
                    Tooltip = 'Specifies the value of the Warehouse Activity Header Type field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
                {
                    Tooltip = 'Specifies the value of the Warehouse Activity Header No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Picks)
            {
                ApplicationArea = Warehouse;
                Caption = 'Picks';
                Image = PickLines;
                RunObject = Page "Warehouse Activity List";
                RunPageLink = "BET FN Picking Carriage No" = field("No.");
                ToolTip = 'View the related picks.';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Picks_Promoted; Picks)
                {
                }
            }
        }
    }
}

