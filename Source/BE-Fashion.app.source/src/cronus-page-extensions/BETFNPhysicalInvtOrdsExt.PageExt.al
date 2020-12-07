/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407720 "BET FN Physical Invt Ords Ext" extends "Physical Inventory Orders"
{
    actions
    {
        addfirst(processing)
        {
            action("BET FN Physical Inventory Management")
            {
                ApplicationArea = All;
                Caption = 'Phys. Inventory Management';
                Tooltip = 'Phys. Inventory Management';
                Image = DataEntry;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "BET FN Physical Inventory Mgt";
            }
        }
        modify("Phys. Inventory Order Diff.")
        {
            Visible = false;
            Enabled = false;
        }
        modify("Phys. Invt. Order - Test")
        {
            Visible = false;
            Enabled = false;
        }
        addafter("Phys. Inventory Order Diff.")
        {
            action("BET FN Physical Inventory Order Difference Fashion")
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
                    DocumentPrint_LC.PrintInvtOrder(Rec, true);
                end;
            }
            action("BET FN Physical Inventory Order Test Fashion")
            {
                ApplicationArea = Warehouse;
                Caption = 'Phys. Invt. Order - Test';
                Image = "Report";
                Promoted = false;
                ToolTip = 'View the result of posting the counted inventory quantities before you actually post.';

                trigger OnAction()
                var
                    DocumentPrint_LC: Codeunit "Document-Print";
                begin
                    DocumentPrint_LC.PrintInvtOrderTest(Rec, true);
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        PhysInvtOrderHeaderFunc_LC: Codeunit "BET FN Phys Invt Ord Hdr Func";
    begin
        // beterna CLI 01.08.19...
        PhysInvtOrderHeaderFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 01.08.19
    end;
}
