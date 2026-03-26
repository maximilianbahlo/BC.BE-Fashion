namespace BeTerna.PDM.ProcessChain.Setup;
page 5407820 "Process Chain Setup"
{
    ApplicationArea = All;
    Caption = 'Process Chain Setup';
    PageType = Card;
    SourceTable = "Process Chain Setup";
    UsageCategory = Administration;
    Extensible = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Process Chain Document Nos"; Rec."Process Chain Document Nos")
                {
                }
                field("Show PO Proc. Chain on Item"; Rec."Show PO Proc. Chain on Item")
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;

}
