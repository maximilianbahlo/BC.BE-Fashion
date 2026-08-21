/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079449 "BET FN EDI Brand Conversion"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'EDI Brand Conversion';
    PageType = List;
    SourceTable = "BET FN EDI Brand Conversion";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; Rec."Vendor No. internal")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Vendor Brand"; Rec."Vendor Brand")
                {
                }
                field("Brand (internal)"; Rec."Brand (internal)")
                {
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