/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407696 "BET FN Picking Carriages"
{
    AccessByPermission = tabledata "BET FN Picking Carriage Header" = R;
    Caption = 'Pickung Carriages';
    CardPageId = "BET FN Picking Carriage";
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Picking Carriage Header";
    UsageCategory = Lists;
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
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("User-ID Picking"; Rec."User-ID Picking")
                {
                }
                field("No. Of Container"; Rec."No. Of Container")
                {
                }
                field("No. Of Container in Used"; Rec."No. Of Container in Used")
                {
                    Editable = false;
                }
                field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
                {
                    Editable = false;
                }
                field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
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

