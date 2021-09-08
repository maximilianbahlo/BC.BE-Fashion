/// <summary>
/// This part defines a drag and drop area for importing fashion documents.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079270 "BET FN FNDoc DragDrop Area"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'File Upload';

    layout
    {
        area(Content)
        {
            usercontrol(BETADDDragDrop; "BET ADD Drag Drop")
            {
                ApplicationArea = All;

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

    local procedure GetAttachmentType()
    var
        myInt: Integer;
    begin

    end;
}