namespace BeTerna.Fashion.WAIRConnector;

page 5241100 "WR Repl. Status Updates List"
{
    Caption = 'WAIR Replenishment Status Updates';
    PageType = List;
    Editable = false;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = "WR Repl. Status Update Hdr";
    CardPageId = "WR Repl. Status Update";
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
                field("Activation Status DateTime"; Rec."Activation Status DateTime")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
    }
}