/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407733 "BET FN Pstd Phys Invt Ord Ext" extends "Posted Phys. Invt. Order"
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
            action("BET FN Physical Inventory Recording Fashion")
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
                    DocumentPrint_LC.PrintPostedInvtOrder(Rec, true);
                end;
            }
        }
        addafter(Statistics)
        {
            action("BET FN CalcInventoryDeviances")
            {
                ApplicationArea = All;
                Caption = 'Calculate Inventory Deviances';
                ToolTip = 'Calculate Inventory Deviances';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                var
                    PhysInvtOrderHdr_LT: Record "Phys. Invt. Order Header";
                    TempPhysInventoryDeviances_LP: Page "BET FN Physical Inventory Devs";
                begin
                    Clear(TempPhysInventoryDeviances_LP);
                    TempPhysInventoryDeviances_LP.SetSourceTypeAndDocFast(PhysInvtOrderHdr_LT, Rec, 2);
                    TempPhysInventoryDeviances_LP.Run();
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        PstdPhysInvtOrderHdrFunc_LC: Codeunit "BET FN PstdPhysInvtOrdHdr Func";
    begin
        // beterna CLI 31.07.19...
        PstdPhysInvtOrderHdrFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 31.07.19
    end;
}
