/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407735 "BET FN Pstd Phys Invt Rec Ext" extends "Posted Phys. Invt. Recording"
{
    actions
    {
        modify("Posted Phys. Invt. Recording")
        {
            Visible = false;
            Enabled = false;
        }
        addafter("Posted Phys. Invt. Recording")
        {
            action("BET FN Posted Physical Inventory Recording Fashion")
            {
                ApplicationArea = Warehouse;
                Caption = 'Posted Phys. Invt. Recording';
                Image = "Report";
                Promoted = false;
                ToolTip = 'Print Posted Phys. Invt. Recording.';

                trigger OnAction()
                var
                    DocumentPrint_LC: Codeunit "Document-Print";
                begin
                    DocumentPrint_LC.PrintPostedInvtRecording(Rec, true);
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        PstdPhysInvtRecHdrFc_LC: Codeunit "BET FN PstdPhysInvtRecHdr Func";
    begin
        // beterna CLI 31.07.19...
        PstdPhysInvtRecHdrFc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ..beterna CLI 31.07.19
    end;
}
