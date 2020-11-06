/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407733 "Posted Phys. Invt. Order Ext" extends "Posted Phys. Invt. Order"
{
    actions
    {
        modify("Posted Phys. Invt. Order Diff.")
        {
            Visible = false;
            Enabled = false;
        }
        addafter("Posted Phys. Invt. Order Diff.")
        {
            action("Physical Inventory Recording FN")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Posted Phys. Invt. Order Diff.';
                    Image = "Report";
                    Promoted = false;
                    ToolTip = 'View or print the list of differences after counting.';
                    
                    trigger OnAction()
                    var
                        DocumentPrint_LC: Codeunit "Document-Print";
                    begin
                        DocumentPrint_LC.PrintPostedInvtOrder(Rec,true);
                    end;
                }
        }
    }
    
    trigger OnOpenPage()
    var
        PstdPhysInvtOrderHdrFunc_LC: Codeunit "Pstd.Phys.Invt.Order.Hdr. Func";
    begin
        // beterna CLI 31.07.19...
        PstdPhysInvtOrderHdrFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 31.07.19
    end;
}
