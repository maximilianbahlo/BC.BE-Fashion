/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079251 "Pstd. Phys. Invt. Ord List Ext" extends "Posted Phys. Invt. Order List"
{
    actions
    {
        modify("Phys. Inventory Order Diff.")
        {
            Visible = false;
            Enabled = false;
        }
        addafter("Phys. Inventory Order Diff.")
        {
            action("Phys. Inventory Order Diff. FN")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Phys. Inventory Order Diff.';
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
        PstdPhysInvtOrderHdrFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
    end;
}
