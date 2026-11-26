namespace BeTerna.Fashion.WAIRConnector;

pageextension 5241082 "WAIR Attachment Type" extends "BET FN Attachment Type"
{
    layout
    {
        addafter(Description)
        {
            field("WAIR Attachment Type"; Rec."WAIR Attachment Type")
            {
                ApplicationArea = All;
            }
        }
    }
}