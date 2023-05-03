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
                Caption = 'Group';
                field("Request ID"; Rec."Request ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Request ID field.';
                    Caption = 'Request ID';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.';
                    Caption = 'Start Date';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.';
                    Caption = 'End Date';
                }
                field("Show Errors Only"; Rec."Show Errors Only")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Show Errors Only field.';
                    Caption = 'Show Errors Only';
                }
                field("Item Filter"; Rec."Item Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Filter field.';
                    Caption = 'Item Filter';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Filter field.';
                    Caption = 'Location Filter';
                }
                field("Brand Filter"; Rec."Brand Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Brand Filter field.';
                    Caption = 'Brand Filter';
                }
                field("Season Filter"; Rec."Season Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Season Filter field.';
                    Caption = 'Season Filter';
                }
                field("Item Category Filter"; Rec."Item Category Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Category Filter field.';
                    Caption = 'Item Category Filter';
                }
                field("Main Waregroup Filter"; Rec."Main Waregroup Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Main Waregroup Filter field.';
                    Caption = 'Main Waregroup Filter';
                }
                field("Division Filter"; Rec."Division Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Division Filter field.';
                    Caption = 'Division Filter';
                }
            }
        }
    }
}