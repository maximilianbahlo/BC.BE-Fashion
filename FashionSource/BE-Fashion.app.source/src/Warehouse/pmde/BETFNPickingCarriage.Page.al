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
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("User-ID Picking"; Rec."User-ID Picking")
                {
                    ApplicationArea = All;
                }
                field("No. Of Container"; Rec."No. Of Container")
                {
                    ApplicationArea = All;
                }
                field("No. Of Container in Used"; Rec."No. Of Container in Used")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
                {
                    ApplicationArea = All;
                    Editable = false;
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

