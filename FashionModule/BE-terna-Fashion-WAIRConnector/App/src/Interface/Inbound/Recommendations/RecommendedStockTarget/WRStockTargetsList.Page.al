namespace BeTerna.Fashion.WAIRConnector;

page 5241086 "WR Stock Targets List"
{
    Caption = 'WR Stock Targets List';
    PageType = List;
    Editable = false;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "WR Stock Target Header";
    CardPageId = "WR Stock Target";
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
                field("Forecast Date"; Rec."Forecast Date")
                {

                }
                field("Has Error"; Rec."Has Error")
                {

                }
                field("Error Text"; Rec."Error Text")
                {

                }
                field("Status"; Rec."Status")
                {

                }
            }
        }
    }
}