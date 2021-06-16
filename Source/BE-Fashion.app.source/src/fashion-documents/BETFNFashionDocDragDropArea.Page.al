#if ONPREM
/// <summary>
/// [fashion-documents]
/// 
/// Defines a drag and drop area for importing fashion documents.
/// </summary>
page 5079270 "BET FN FNDoc DragDrop Area"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Local file import';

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
                begin
                    BETFNDragDropManagement.FinalizeTransfer(Enum::"BET FN DragDrop Area"::"Fashion Documents", RecRef);
                end;
            }
        }
    }

    actions
    {
    }

    var
        RecRef: RecordRef;
        BETFNDragDropManagement: Codeunit "BET FN DragDrop Management";

    procedure SetRecRef(RecRef2: RecordRef)
    begin
        RecRef := RecRef2;
    end;
}
#endif