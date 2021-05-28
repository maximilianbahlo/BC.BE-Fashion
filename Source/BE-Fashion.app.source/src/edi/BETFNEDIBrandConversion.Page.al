#if ONPREM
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
                field("Vendor Brand"; Rec."Vendor Brand")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Brand.';
                }
                field("Brand (internal)"; Rec."Brand (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand (internal).';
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