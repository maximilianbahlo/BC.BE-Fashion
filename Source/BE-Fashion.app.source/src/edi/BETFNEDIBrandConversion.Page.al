/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079449 "BET FN EDI Brand Conversion"
{
    ApplicationArea = All;
    Caption = 'EDI Brand Conversion';
    PageType = List;
    SourceTable = "BET FN EDI Brand Conversion";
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
                field("Vendor Brand"; Rec."Vendor Brand")
                {
                    ToolTip = 'Specifies the Vendor Brand.';
                }
                field("Brand (internal)"; Rec."Brand (internal)")
                {
                    ToolTip = 'Specifies the Brand (internal).';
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