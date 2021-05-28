#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079445 "BET FN EDI Colour Conversion"
{
    ApplicationArea = All;
    Caption = 'EDI Colour Conversion';
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN EDI Colour Conversion";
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
                    Editable = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Colour"; Rec."Vendor Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour.';
                    Editable = false;
                }
                field("Vendor Colour Text"; Rec."Vendor Colour Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Text.';
                    Editable = false;
                }
                field("Colour (internal)"; Rec."Colour (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour (internal).';
                }
                field("Colour Text (internal)"; Rec."Colour Text (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Text (internal).';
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