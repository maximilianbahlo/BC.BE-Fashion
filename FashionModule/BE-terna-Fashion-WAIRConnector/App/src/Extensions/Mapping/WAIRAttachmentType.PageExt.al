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
                ObsoleteState = Pending;
                ObsoleteReason = '#51287 Pending removal - Dependency changed (will be removed soon)';
                ObsoleteTag = '29.1';
                Visible = false;
            }
        }
    }
}