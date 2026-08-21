/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079444 "BET FN EDI Size Conversion"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'EDI Size Conversion';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Size Conversion";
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
                field("Vendor Size Run"; Rec."Vendor Size Run")
                {
                }
                field("Vendor Size"; Rec."Vendor Size")
                {
                }
                field("Size Run (internal)"; Rec."Size Run (internal)")
                {
                }
                field("Size (internal)"; Rec."Size (internal)")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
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