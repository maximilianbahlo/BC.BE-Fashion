/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407577 "BET FN WS Properties Assgnt"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Properties Assignments';
    DataCaptionFields = "Source Type Description", "Source Code 1";
    PageType = List;
    SourceTable = "BET FN WS Properties Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Destination Type Description"; "Destination Type Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Type Description.';
                    Editable = false;
                }
                field("Destination Code 1"; "Destination Code 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Code 1.';
                }
                field("Destination Code 2"; "Destination Code 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Code 2.';
                }
                field("Destination Code 3"; "Destination Code 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Destination Code 3.';
                }
            }
        }
    }

    actions
    {
    }
}

