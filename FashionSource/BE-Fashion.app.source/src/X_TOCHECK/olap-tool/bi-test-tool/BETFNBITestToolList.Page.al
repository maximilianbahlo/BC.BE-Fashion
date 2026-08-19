/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407663 "BET FN BI Test Tool List"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'BI Test Tool List';
    CardPageId = "BET FN BI Test Tool";
    PageType = List;
    SourceTable = "BET FN BI Test Tool Parameter";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Caption = 'Group';
                field("Request ID"; Rec."Request ID")
                {
                    Caption = 'Request ID';
                }
                field("Start Date"; Rec."Start Date")
                {
                    Caption = 'Start Date';
                }
                field("End Date"; Rec."End Date")
                {
                    Caption = 'End Date';
                }
                field("Show Errors Only"; Rec."Show Errors Only")
                {
                    Caption = 'Show Errors Only';
                }
                field("Item Filter"; Rec."Item Filter")
                {
                    Caption = 'Item Filter';
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    Caption = 'Location Filter';
                }
                field("Brand Filter"; Rec."Brand Filter")
                {
                    Caption = 'Brand Filter';
                }
                field("Season Filter"; Rec."Season Filter")
                {
                    Caption = 'Season Filter';
                }
                field("Item Category Filter"; Rec."Item Category Filter")
                {
                    Caption = 'Item Category Filter';
                }
                field("Main Waregroup Filter"; Rec."Main Waregroup Filter")
                {
                    Caption = 'Main Waregroup Filter';
                }
                field("Division Filter"; Rec."Division Filter")
                {
                    Caption = 'Division Filter';
                }
            }
        }
    }
}