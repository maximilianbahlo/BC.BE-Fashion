pageextension 5407720 "Physical Inventory Orders Ext" extends "Physical Inventory Orders"
{
    actions
    {
        addfirst(processing)
        {
            action("Phys. Inventory Management")
            {
                Caption = 'Phys. Inventory Management';
                Image = DataEntry;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Phys. Inventory Management";
            }
        }
    }

    trigger OnOpenPage()
    var
        PhysInvtOrderHeaderFunc_LC: Codeunit "Phys. Invt. Order Header Func.";
    begin
        // beterna CLI 01.08.19...
        PhysInvtOrderHeaderFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 01.08.19
    end;
}
