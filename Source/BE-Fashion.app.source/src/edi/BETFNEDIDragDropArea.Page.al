#if ONPREM
/// <summary>
/// [edi]
/// Defines a drag and drop area for importing EDI files.
/// </summary>
page 5079471 "BET FN EDI DragDrop Area"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "BET FN EDI File Browser";
    Caption = 'Local file import';
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            usercontrol(DragDrop; "BET FN Drag Drop")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    CurrPage.DragDrop.Create();
                end;

                trigger OnInitializeTransfer(FileName: Text)
                begin
                    BETFNEDIDragDropManagement.InitializeTransfer(FileName);
                    CurrPage.DragDrop.Transfer(FileName);
                end;

                trigger OnTransfer(Data: Text)
                begin
                    BETFNEDIDragDropManagement.Transfer(Data);
                    CurrPage.DragDrop.Transfer(BETFNEDIDragDropManagement.GetCurrentFileName());
                end;

                trigger OnFinalizeTransfer()
                begin
                    BETFNEDIDragDropManagement.FinalizeTransfer();
                    UpdateEDIFileBrowser();
                end;
            }
        }
    }

    actions
    {
    }

    procedure SetRecord(var TempBETFNEDIFileBrowser: Record "BET FN EDI File Browser" temporary)
    begin
        TempBETFNEDIFileBrowser2.Copy(TempBETFNEDIFileBrowser, true);
    end;

    local procedure UpdateEDIFileBrowser()
    var
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
    begin
        TempBETFNEDIFileBrowser2.Reset();
        BETFNEDIMgt.UpdateFileBrowser(TempBETFNEDIFileBrowser2);
        CurrPage.Update(false);
    end;

    var
        BETFNEDIDragDropManagement: Codeunit "BET FN EDI DragDrop Management";
        TempBETFNEDIFileBrowser2: Record "BET FN EDI File Browser" temporary;
}
#endif