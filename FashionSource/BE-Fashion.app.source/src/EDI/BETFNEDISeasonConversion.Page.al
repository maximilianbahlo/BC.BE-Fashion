/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079446 "BET FN EDI Season Conversion"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'EDI Season Conversion';
    PageType = List;
    SourceTable = "BET FN EDI Season Conversion";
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
                field("Vendor Season"; Rec."Vendor Season")
                {
                }
                field("Season (internal)"; Rec."Season (internal)")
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