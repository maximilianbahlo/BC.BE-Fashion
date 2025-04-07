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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                }
                field("User-ID Picking"; Rec."User-ID Picking")
                {
                    ToolTip = 'Specifies the value of the User-ID Picking field.';
                    ApplicationArea = All;
                }
                field("No. Of Container"; Rec."No. Of Container")
                {
                    ToolTip = 'Specifies the value of the No. Of Container field.';
                    ApplicationArea = All;
                }
                field("No. Of Container in Used"; Rec."No. Of Container in Used")
                {
                    ToolTip = 'Specifies the value of the No. Of Container in Used field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
                {
                    ToolTip = 'Specifies the value of the Warehouse Activity Header Type field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
                {
                    ToolTip = 'Specifies the value of the Warehouse Activity Header No. field.';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            action(Picks)
            {
                ApplicationArea = Warehouse;
                Caption = 'Picks';
                Image = PickLines;
                RunObject = page "Warehouse Activity List";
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

