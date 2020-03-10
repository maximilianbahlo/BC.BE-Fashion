page 5232576 "Model Picture"
{
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV DAN 08.11.16 Vereinheitlichung Funktionen für NAV 2017
    // beterna FD 21.06.17  - ShowCaption von PreviewPicture auf No gestellt

    Caption = 'Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = Card;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            field(Picture; "Preview Picture")
            {
                ShowCaption = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        RecRef_LTR: RecordRef;
    begin
        Clear(TempBlob_GTT);
        RecRef_LTR.GetTable(Rec);
        FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GTT, RecRef_LTR);
        "Preview Picture" := TempBlob_GTT.Blob;
    end;

    var
        TempBlob_GTT: Record TempBlob temporary;

    [Scope('OnPrem')]
    procedure SetItemFilter(ItemNo_P: Code[20])
    begin
        SetRange("No.", ItemNo_P);
        CurrPage.Update(false);
    end;
}

