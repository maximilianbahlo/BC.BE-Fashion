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
            usercontrol(BETADDDragDrop; "BET ADD Drag Drop")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    CurrPage.BETADDDragDrop.Create();
                end;

                trigger OnInitializeTransfer(FileName: Text)
                begin
                    BETFNDragDropManagement.InitializeTransfer(FileName);
                    CurrPage.BETADDDragDrop.Transfer(FileName);
                end;

                trigger OnTransfer(Data: Text)
                begin
                    BETFNDragDropManagement.Transfer(Data);
                    CurrPage.BETADDDragDrop.Transfer(BETFNDragDropManagement.GetCurrentFileName());
                end;

                trigger OnFinalizeTransfer()
                var
                    RecRef: RecordRef;
                begin
                    BETFNDragDropManagement.FinalizeTransfer(Enum::"BET FN DragDrop Area"::EDI, RecRef);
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
        BETFNDragDropManagement: Codeunit "BET FN DragDrop Management";
        TempBETFNEDIFileBrowser2: Record "BET FN EDI File Browser" temporary;
}
#endif