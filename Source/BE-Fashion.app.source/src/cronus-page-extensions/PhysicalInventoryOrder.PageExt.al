pageextension 5407719 "Physical Inventory Order Ext" extends "Physical Inventory Order"
{
    actions
    {
        addafter(CopyDocument)
        {
            action(CalcInventoryDeviances)
            {
                Caption = 'Calculate Inventory Deviances';
                Image = Calculate;

                trigger OnAction()
                var
                    PostPhysInvtOrderHeader_LT: Record "Post. Phys. Invt. Order Header";
                    TempPhysInventoryDeviances_LP: Page "Phys. Inventory Deviances";
                begin
                    Clear(TempPhysInventoryDeviances_LP);
                    TempPhysInventoryDeviances_LP.SetSourceTypeAndDocFast(Rec, PostPhysInvtOrderHeader_LT, 1);
                    TempPhysInventoryDeviances_LP.Run();
                end;
            }
            action("Import Phys. Invt. File")
            {
                Caption = 'Import Phys. Invt. File';
                Image = Import;

                trigger OnAction()
                var
                    PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
                    PhysInventoryMgt_LC: Codeunit "Phys. Inventory Mgt.";
                begin
                    Clear(PhysInventoryMgt_LC);
                    PhysInventoryMgt_LC.StartImportFile(Rec);

                    PhysInvtRecordingHeader_LT.Reset();
                    PhysInvtRecordingHeader_LT.SetRange("Order No.", "No.");
                    if PhysInvtRecordingHeader_LT.FindLast() then
                        Page.Run(Page::"Phys. Inventory Recording", PhysInvtRecordingHeader_LT);
                end;
            }
        }

        addafter(MakeNewRecording)
        {
            action(MakeNewManualRecording)
            {
                ApplicationArea = Warehouse;
                Caption = 'Make New Manual &Recording';
                Ellipsis = true;
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Create a physical inventory recording document for the lines on the order. On the request page that appears, you can select to only create recording lines for items that are not already on other recordings for the order.';

                trigger OnAction()
                var
                    PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
                    PhysInvtOrderHeader_LT: Record "Phys. Invt. Order Header";
                    PhysInventoryMgt_LC: Codeunit "Phys. Inventory Mgt.";
                    RecordingNo_L: Integer;
                begin
                    PhysInvtOrderHeader_LT := Rec;
                    PhysInvtOrderHeader_LT.SetRecFilter();

                    Clear(PhysInventoryMgt_LC);
                    RecordingNo_L := PhysInventoryMgt_LC.CreateManualNewPhysInvRecording(Rec);

                    if RecordingNo_L > 0 then
                        if PhysInvtRecordingHeader_LT.Get(PhysInvtOrderHeader_LT."No.", RecordingNo_L) then begin
                            PhysInvtRecordingHeader_LT.SetRecFilter();
                            Page.Run(Page::"Phys. Inventory Recording", PhysInvtRecordingHeader_LT);
                        end;
                end;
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
