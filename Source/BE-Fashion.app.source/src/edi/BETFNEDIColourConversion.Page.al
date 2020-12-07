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
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; "Vendor No. internal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the internal Vendor No.';
                    Editable = false;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Colour"; "Vendor Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour.';
                    Editable = false;
                }
                field("Vendor Colour Text"; "Vendor Colour Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Colour Text.';
                    Editable = false;
                }
                field("Colour (internal)"; "Colour (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour (internal).';
                }
                field("Colour Text (internal)"; "Colour Text (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Text (internal).';
                }
                field("Creation Date"; "Creation Date")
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

