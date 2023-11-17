/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079446 "BET FN EDI Season Conversion"
{
    ApplicationArea = All;
    Caption = 'EDI Season Conversion';
    PageType = List;
    SourceTable = "BET FN EDI Season Conversion";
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
                field("Vendor Season"; Rec."Vendor Season")
                {
                    ToolTip = 'Specifies the Vendor Season.';
                }
                field("Season (internal)"; Rec."Season (internal)")
                {
                    ToolTip = 'Specifies the Season (internal).';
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