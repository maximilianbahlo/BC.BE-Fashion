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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; Rec."Vendor No. internal")
                {
                    ToolTip = 'Specifies the internal Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Vendor Size Run"; Rec."Vendor Size Run")
                {
                    ToolTip = 'Specifies the Vendor Size Run.';
                }
                field("Vendor Size"; Rec."Vendor Size")
                {
                    ToolTip = 'Specifies the Vendor Size.';
                }
                field("Size Run (internal)"; Rec."Size Run (internal)")
                {
                    ToolTip = 'Specifies the Size Run (internal).';
                }
                field("Size (internal)"; Rec."Size (internal)")
                {
                    ToolTip = 'Specifies the Size (internal).';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}