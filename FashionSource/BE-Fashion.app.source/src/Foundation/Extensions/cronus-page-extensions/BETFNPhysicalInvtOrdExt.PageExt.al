/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407719 "BET FN Physical Invt Ord Ext" extends "Physical Inventory Order"
{
    actions
    {
        // replace Post and Print with own action that uses SetSuppressCommit 
        modify("Post and &Print")
        {
            Visible = false;
            Enabled = false;
        }
        modify(CalculateLines)
        {
            Visible = not FnCalcLinesVisible;
        }
        addafter(CalculateLines)
        {
            action(BETFNCalculateLines)
            {
                ApplicationArea = Warehouse;
                Caption = '&Calculate Lines';
                Ellipsis = true;
                Image = CalculateLines;
                ToolTip = 'Add physical inventory lines for items that are currently recorded in inventory (Fashion version with query).';
                Visible = FnCalcLinesVisible;

                trigger OnAction()
                var
                    CalcPhysInvtOrderLines: Report "BET FN CalcPhysInvtOrderLines";
                    IsHandled: Boolean;
                begin
                    IsHandled := false;
                    BETFNOnBeforeCalculateLinesFn(Rec, IsHandled);
                    if IsHandled then
                        exit;

                    CalcPhysInvtOrderLines.SetPhysInvtOrderHeader(Rec);
                    CalcPhysInvtOrderLines.RunModal();
                    Clear(CalcPhysInvtOrderLines);
                end;
            }
        }
        addafter("Post and &Print")
        {
            action("BET FN Post and &Print")
            {
                ApplicationArea = Warehouse;
                Caption = 'Post and Print';
                Ellipsis = true;
                Image = PostPrint;
                ShortcutKey = 'Shift+F9';
                ToolTip = 'Update the involved item ledger entries with the counted inventory and print the Phys. Inventory Order Difference List report, which shows counted quantities compared to expected as negative or positive differences.';

                trigger OnAction()
                begin
                    Codeunit.Run(Codeunit::"BET FN Phys Invt Order-P P", Rec);
                end;
            }
        }
        // replace Post with own action that uses SetSuppressCommit
        modify(Post)
        {
            Visible = false;
            Enabled = false;
        }
        addafter(Post)
        {
            action("BET FN Post")
            {
                ApplicationArea = Warehouse;
                Caption = 'Post';
                Ellipsis = true;
                Image = Post;
                ShortcutKey = 'F9';
                ToolTip = 'Update the involved item ledger entries with the counted inventory quantities.';

                trigger OnAction()
                begin
                    Codeunit.Run(Codeunit::"BET FN Phys Invt Order-P YN", Rec);
                end;
            }
        }

        addafter(CopyDocument)
        {
            action("BET FN CalcInventoryDeviances")
            {
                ApplicationArea = All;
                Caption = 'Calculate Inventory Deviances';
                ToolTip = 'Calculate Inventory Deviances';
                Image = Calculate;

                trigger OnAction()
                var
                    PstdPhysInvtOrderHdr_LT: Record "Pstd. Phys. Invt. Order Hdr";
                    TempPhysInventoryDeviances_LP: Page "BET FN Physical Inventory Devs";
                begin
                    Clear(TempPhysInventoryDeviances_LP);
                    TempPhysInventoryDeviances_LP.SetSourceTypeAndDocFast(Rec, PstdPhysInvtOrderHdr_LT, 1);
                    TempPhysInventoryDeviances_LP.Run();
                end;
            }
            action("BET FN Import Physical Inventory File")
            {
                ApplicationArea = All;
                Caption = 'Import Phys. Invt. File';
                ToolTip = 'Import Phys. Invt. File';
                Image = Import;

                trigger OnAction()
                var
                    PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
                    PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                begin
                    Clear(PhysInventoryMgt_LC);
                    PhysInventoryMgt_LC.StartImportFile(Rec);

                    PhysInvtRecordingHeader_LT.Reset();
                    PhysInvtRecordingHeader_LT.SetRange("Order No.", Rec."No.");
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
                    if PhysInvtRecordingHeader_LT.FindLast() then
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension
                        Page.Run(Page::"Phys. Inventory Recording", PhysInvtRecordingHeader_LT);
                end;
            }
        }

        addafter(MakeNewRecording)
        {
            action("BET FN MakeNewManualRecording")
            {
                ApplicationArea = Warehouse;
                Caption = 'Make New Manual Recording';
                Ellipsis = true;
                Image = NewDocument;
                ToolTip = 'Create a physical inventory recording document for the lines on the order. On the request page that appears, you can select to only create recording lines for items that are not already on other recordings for the order.';

                trigger OnAction()
                var
                    PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
                    PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
                    PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                    RecordingNo_L: Integer;
                begin
                    PhysInvtOrderHeader_LT := Rec;
                    PhysInvtOrderHeader_LT.SetRecFilter();

                    Clear(PhysInventoryMgt_LC);
                    RecordingNo_L := PhysInventoryMgt_LC.CreateManualNewPhysInvRecording(Rec);

                    if RecordingNo_L > 0 then
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
                        if PhysInvtRecordingHeader_LT.Get(PhysInvtOrderHeader_LT."No.", RecordingNo_L) then begin
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension
                            PhysInvtRecordingHeader_LT.SetRecFilter();
                            Page.Run(Page::"Phys. Inventory Recording", PhysInvtRecordingHeader_LT);
                        end;
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Post and &Print_Promoted"; "BET FN Post and &Print")
            {
            }
            actionref("BET FN Post_Promoted"; "BET FN Post")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN MakeNewManualRecording_Promoted"; "BET FN MakeNewManualRecording")
            {
            }
        }
    }

    var
        FnCalcLinesVisible: Boolean;

    trigger OnOpenPage()
    var
        PhysicalInventoryMgt: Codeunit "BET FN Physical Inventory Mgt";
    begin
        FnCalcLinesVisible := PhysicalInventoryMgt.GetFnSetupUsePhysInventoryQuery();
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeCalculateLinesFn(var Rec: Record "Phys. Invt. Order Header"; var IsHandled: Boolean)
    begin
    end;
}
