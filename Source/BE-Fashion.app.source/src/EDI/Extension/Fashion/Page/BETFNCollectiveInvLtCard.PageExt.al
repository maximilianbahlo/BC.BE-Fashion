pageextension 5079214 "BET FN Collective Inv Lt Card" extends "BET FN Collective Inv Lt Crd"
{
    actions
    {
        addafter("Reset Cancellation")
        {
            action("Create OUT INVOIC")
            {
                Caption = 'Create OUT INVOIC';
                ToolTip = 'Create OUT INVOIC';
                Image = CreateDocument;
                ApplicationArea = All;

                trigger OnAction()
                var
                    BETFNININVOICMgt: codeunit "BET FN IN INVOIC Mgt";
                begin
                    BETFNININVOICMgt.CreateEDIINVOIC(Rec, true);
                end;
            }
        }
    }
}
