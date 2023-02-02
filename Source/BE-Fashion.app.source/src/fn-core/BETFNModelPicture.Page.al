/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232576 "BET FN Model Picture"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV DAN 08.11.16 Vereinheitlichung Funktionen für NAV 2017
    // beterna FD 21.06.17  - ShowCaption von PreviewPicture auf No gestellt

    Caption = 'Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = Card;
    SourceTable = Item;
    UsageCategory = None;
    ObsoleteState = Pending;
    ObsoleteReason = '#15365 Pending removal - page will be removed in future.';
    ObsoleteTag = '21.1';

    layout
    {
        area(content)
        {
            field(Picture; Rec."BET FN Preview Picture")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Picture.';
                ShowCaption = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LTR: RecordRef;
        InStream_L: InStream;
        OutStream_L: OutStream;
    begin
        Clear(TempBlob_GC);
        RecRef_LTR.GetTable(Rec);
        FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR);
        Rec."BET FN Preview Picture".CreateOutStream(OutStream_L);
        TempBlob_GC.CreateInStream(InStream_L);
        CopyStream(OutStream_L, InStream_L);
    end;

    var
        TempBlob_GC: Codeunit "Temp Blob";

    procedure SetItemFilter(ItemNo_P: Code[20])
    begin
        Rec.SetRange("No.", ItemNo_P);
        CurrPage.Update(false);
    end;
}

