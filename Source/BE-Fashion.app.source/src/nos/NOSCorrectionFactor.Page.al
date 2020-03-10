page 5079225 "NOS Correction Factor"
{
    // Fashion NOS

    Caption = 'NOS Correction Factor';
    PageType = List;
    SourceTable = "NOS Correction Factor";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Correction Factor"; "Correction Factor")
                {
                }
                field("Division Description"; "Division Description")
                {
                }
                field("Main Waregroup Decription"; "Main Waregroup Decription")
                {
                }
                field("Item Category Description"; "Item Category Description")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
            }
        }
        area(factboxes)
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

