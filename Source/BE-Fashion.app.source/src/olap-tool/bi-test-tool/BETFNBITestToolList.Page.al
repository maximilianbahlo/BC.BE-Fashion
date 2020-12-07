/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407663 "BET FN BI Test Tool List"
{

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'BI Test Tool List';
    CardPageID = "BET FN BI Test Tool";
    PageType = List;
    SourceTable = "BET FN BI Test Tool Parameter";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Request ID"; "Request ID")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                }
                field("Show Errors Only"; "Show Errors Only")
                {
                    ApplicationArea = All;
                }
                field("Item Filter"; "Item Filter")
                {
                    ApplicationArea = All;
                }
                field("Location Filter"; "Location Filter")
                {
                    ApplicationArea = All;
                }
                field("Brand Filter"; "Brand Filter")
                {
                    ApplicationArea = All;
                }
                field("Season Filter"; "Season Filter")
                {
                    ApplicationArea = All;
                }
                field("Item Category Filter"; "Item Category Filter")
                {
                    ApplicationArea = All;
                }
                field("Main Waregroup Filter"; "Main Waregroup Filter")
                {
                    ApplicationArea = All;
                }
                field("Division Filter"; "Division Filter")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

