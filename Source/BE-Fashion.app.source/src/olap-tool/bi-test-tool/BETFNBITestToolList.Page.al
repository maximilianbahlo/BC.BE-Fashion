#if ONPREM
/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407663 "BET FN BI Test Tool List"
{

    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Request ID"; Rec."Request ID")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field("Show Errors Only"; Rec."Show Errors Only")
                {
                    ApplicationArea = All;
                }
                field("Item Filter"; Rec."Item Filter")
                {
                    ApplicationArea = All;
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ApplicationArea = All;
                }
                field("Brand Filter"; Rec."Brand Filter")
                {
                    ApplicationArea = All;
                }
                field("Season Filter"; Rec."Season Filter")
                {
                    ApplicationArea = All;
                }
                field("Item Category Filter"; Rec."Item Category Filter")
                {
                    ApplicationArea = All;
                }
                field("Main Waregroup Filter"; Rec."Main Waregroup Filter")
                {
                    ApplicationArea = All;
                }
                field("Division Filter"; Rec."Division Filter")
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
#endif
