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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; Rec."Vendor No. internal")
                {
                    ToolTip = 'Specifies the internal Vendor No.';
                    Editable = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Vendor Colour"; Rec."Vendor Colour")
                {
                    ToolTip = 'Specifies the Vendor Colour.';
                    Editable = false;
                }
                field("Vendor Colour Text"; Rec."Vendor Colour Text")
                {
                    ToolTip = 'Specifies the Vendor Colour Text.';
                    Editable = false;
                }
                field("Colour (internal)"; Rec."Colour (internal)")
                {
                    ToolTip = 'Specifies the Colour (internal).';
                }
                field("Colour Text (internal)"; Rec."Colour Text (internal)")
                {
                    ToolTip = 'Specifies the Colour Text (internal).';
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