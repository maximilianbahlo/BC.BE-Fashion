/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407697 "BET FN Picking Carriage"
{
    Caption = 'Picking Carriage Card';
    PageType = Document;
    SourceTable = "BET FN Picking Carriage Header";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies then Document No for this Document.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description for this Document.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status of this Document. The Status is changing by the process.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Typ of Picking Carriage.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the picking carriage belongs to the location.';
                }
                field("User-ID Picking"; Rec."User-ID Picking")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the User, who create this document.';
                }
                field("No. Of Container"; Rec."No. Of Container")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of Container to a picking carriage.';
                }
                field("No. Of Container in Used"; Rec."No. Of Container in Used")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the no. of Container to a picking carriage which are in use.';
                }
                field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
                }
                field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
                }
            }
            part(Lines; "BET FN Picking Carriage Sub")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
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

