/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407696 "BET FN Picking Carriages"
{
    Caption = 'Pickung Carriages';
    CardPageId = "BET FN Picking Carriage";
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Picking Carriage Header";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies then Document No for this Document.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the description for this Document.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status of this Document. The Status is changing by the process.';
                }
                field(Type; Rec.Type)
                {
                     ToolTip = 'Specifies the Typ of Picking Carriage.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the picking carriage belongs to the location.';
                }
                field("User-ID Picking"; Rec."User-ID Picking")
                {
                    ToolTip = 'Specifies the User, who create this document.';
                }
                field("No. Of Container"; Rec."No. Of Container")
                {
                    ToolTip = 'Specifies the no. of Container to a picking carriage.';
                }
                field("No. Of Container in Used"; Rec."No. Of Container in Used")
                {
                    Editable = false;
                    ToolTip = 'Specifies the no. of Container to a picking carriage which are in use.';
                }
                field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
                {
                    Editable = false;
                    ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
                }
                field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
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

