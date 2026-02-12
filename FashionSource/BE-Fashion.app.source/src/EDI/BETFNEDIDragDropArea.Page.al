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
    Extensible = true;
    Permissions = tabledata "BET FN EDI File Browser" = r;

    layout
    {
        area(Content)
        {
            usercontrol(BETADDDragDrop; "BET ADD Drag Drop")
            {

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
        BETFNEDIFileBrowserMgt: Codeunit "BET FN EDI File Browser Mgt";
    begin
        TempBETFNEDIFileBrowser2.Reset();
        BETFNEDIFileBrowserMgt.UpdateFileBrowser(TempBETFNEDIFileBrowser2);
        CurrPage.Update(false);
    end;

    var
        TempBETFNEDIFileBrowser2: Record "BET FN EDI File Browser" temporary;
        BETFNDragDropManagement: Codeunit "BET FN DragDrop Management";
}