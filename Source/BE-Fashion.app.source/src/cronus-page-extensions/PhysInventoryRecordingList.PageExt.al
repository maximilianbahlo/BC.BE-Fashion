pageextension 5407724 "Phys. Inventory Rec. List Ext" extends "Phys. Inventory Recording List"
{
    layout
    {
        addafter("Person Recorded")
        {
            field("Inventory Zone"; "Inventory Zone")
            {
            }
            field("MDE Recording Completed"; "MDE Recording Completed")
            {
            }
            field("User Recorded"; "User Recorded")
            {
            }
            field("Total Qty. MDE"; "Total Qty. MDE")
            {
            }
            field(IsCancelRecording; IsCancelRecording)
            {
            }
            field("Cancelled by Recording No."; "Cancelled by Recording No.")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        PhysInvtRecordHeaderFunc_LC: Codeunit "Phys. Invt. Record Header Func";
    begin
        // beterna CLI 01.08.19...
        PhysInvtRecordHeaderFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 01.08.19
    end;
}
