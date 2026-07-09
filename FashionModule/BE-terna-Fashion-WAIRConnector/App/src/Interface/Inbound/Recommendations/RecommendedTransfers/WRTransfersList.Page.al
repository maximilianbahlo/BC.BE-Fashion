namespace BeTerna.Fashion.WAIRConnector;

page 5241089 "WR Transfers List"
{
    Caption = 'WR Transfers List';
    PageType = List;
    UsageCategory = Lists;
    Editable = false;
    ApplicationArea = All;
    SourceTable = "WR Transfer Header";
    CardPageId = "WR Transfer";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Status"; Rec."Status")
                {
                }
            }
        }
    }
}