page 5407663 "BI Test Tool List"
{
    Caption = 'BI Test Tool List';
    CardPageID = "BI Test Tool";
    PageType = List;
    SourceTable = "BI Test Tool Parameter";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Request ID"; "Request ID")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Show Errors Only"; "Show Errors Only")
                {
                }
                field("Item Filter"; "Item Filter")
                {
                }
                field("Location Filter"; "Location Filter")
                {
                }
                field("Brand Filter"; "Brand Filter")
                {
                }
                field("Season Filter"; "Season Filter")
                {
                }
                field("Item Category Filter"; "Item Category Filter")
                {
                }
                field("Main Waregroup Filter"; "Main Waregroup Filter")
                {
                }
                field("Division Filter"; "Division Filter")
                {
                }
            }
        }
    }

    actions
    {
    }
}

