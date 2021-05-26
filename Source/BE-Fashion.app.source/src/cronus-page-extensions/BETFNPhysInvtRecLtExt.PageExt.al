/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407724 "BET FN Phys Invt Rec Lt Ext" extends "Phys. Inventory Recording List"
{
    layout
    {
        addafter("Person Recorded")
        {
            field("BET FN Inventory Zone"; Rec."BET FN Inventory Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Inventory Zone.';
            }
            field("BET FN MDE Recording Completed"; Rec."BET FN MDE Recording Completed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the MDE Recording is completed.';
            }
            field("BET FN User Recorded"; Rec."BET FN User Recorded")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User.';
            }
            field("BET FN Total Quantity MDE"; Rec."BET FN Total Quantity MDE")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the total quantity.';
            }
            field("BET FN Is Cancel Recording"; Rec."BET FN Is Cancel Recording")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Recording is used for Canceling.';
            }
            field("BET FN Canceled By Rcdg No"; Rec."BET FN Canceled By Rcdg No")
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
            action("BET FN Physical Inventory Recording Fashion")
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
                    DocumentPrint_LC.PrintInvtRecording(Rec, true);
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        PhysInvtRecordHeaderFunc_LC: Codeunit "BET FN Phys Invt Rec Hdr Func";
    begin
        // beterna CLI 01.08.19...
        PhysInvtRecordHeaderFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 01.08.19
    end;
}
