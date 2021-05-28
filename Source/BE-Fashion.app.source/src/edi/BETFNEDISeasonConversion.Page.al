#if ONPREM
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
                field("Vendor Season"; Rec."Vendor Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Season.';
                }
                field("Season (internal)"; Rec."Season (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season (internal).';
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