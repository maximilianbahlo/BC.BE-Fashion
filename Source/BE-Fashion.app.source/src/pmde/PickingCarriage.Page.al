/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407697 "Picking Carriage"
{
    Caption = 'Picking Carriage Card';
    PageType = Document;
    SourceTable = "Picking Carriage Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies then Document No for this Document.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description for this Document.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Status of this Document. The Status is changing by the process.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Typ of Picking Carriage.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the picking carriage belongs to the location.';
                }
                field("User-ID Picking"; "User-ID Picking")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the User, who create this document.';
                }
                field("No. Of Container"; "No. Of Container")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of Container to a picking carriage.';
                }
                field("No. Of Container in Used"; "No. Of Container in Used")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the no. of Container to a picking carriage which are in use.';
                }
                field("Warehouse Activity Header Type"; "Warehouse Activity Header Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
                }
                field("Warehouse Activity Header No."; "Warehouse Activity Header No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
                }
            }
            part(Lines; "Picking Carriage Sub")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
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
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Warehouse Activity List";
                RunPageLink = "Picking Carriage No." = FIELD("No.");
                ToolTip = 'View the related picks.';
            }
        }
    }
}

