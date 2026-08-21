/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079445 "BET FN EDI Colour Conversion"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'EDI Colour Conversion';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Colour Conversion";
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
                    Editable = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Vendor Colour"; Rec."Vendor Colour")
                {
                    Editable = false;
                }
                field("Vendor Colour Text"; Rec."Vendor Colour Text")
                {
                    Editable = false;
                }
                field("Colour (internal)"; Rec."Colour (internal)")
                {
                }
                field("Colour Text (internal)"; Rec."Colour Text (internal)")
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