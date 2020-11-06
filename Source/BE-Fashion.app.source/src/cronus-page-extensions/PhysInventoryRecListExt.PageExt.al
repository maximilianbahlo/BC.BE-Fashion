/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407724 "Phys. Inventory Rec. List Ext" extends "Phys. Inventory Recording List"
{
    layout
    {
        addafter("Person Recorded")
        {
            field("Inventory Zone"; "Inventory Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Inventory Zone.';
            }
            field("MDE Recording Completed"; "MDE Recording Completed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the MDE Recording is completed.';
            }
            field("User Recorded"; "User Recorded")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User.';
            }
            field("Total Qty. MDE"; "Total Qty. MDE")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the total quantity.';
            }
            field(IsCancelRecording; IsCancelRecording)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Recording is used for Canceling.';
            }
            field("Cancelled by Recording No."; "Cancelled by Recording No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Recording No that has cancelled the document.';
            }
        }
    }
    actions
    {
        modify("Physical Inventory Recording")
        {
            Visible = false;
            Enabled = false;
        }
        addafter("Physical Inventory Recording")
        {
            action("Physical Inventory Recording FN")
            {
                ApplicationArea = Warehouse;
                Caption = 'Physical Inventory Recording';
                Image = "Report";
                Promoted = false;
                ToolTip = 'Prepare to count inventory by creating a recording document to capture the quantities.';
                
                trigger OnAction()
                var
                    DocumentPrint_LC: Codeunit "Document-Print";
                begin
                    DocumentPrint_LC.PrintInvtRecording(Rec,true);
                end;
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
