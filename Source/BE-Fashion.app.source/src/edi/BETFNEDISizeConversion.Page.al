#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079444 "BET FN EDI Size Conversion"
{
    ApplicationArea = All;
    Caption = 'EDI Size Conversion';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Size Conversion";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; Rec."Vendor No. internal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the internal Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Size Run"; Rec."Vendor Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Size Run.';
                }
                field("Vendor Size"; Rec."Vendor Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Size.';
                }
                field("Size Run (internal)"; Rec."Size Run (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run (internal).';
                }
                field("Size (internal)"; Rec."Size (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size (internal).';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}
#endif