page 5232583 "Item Picture Part"
{
    // BEDAV USC 25.01.2013 Item Picture Card und Model Picture Part zusammengeführt
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV DAN 08.11.16 Bildanzeige vereinheitlicht, Verwendung neues Feld "Preview Picture"
    // beterna FD 21.06.17  - ShowCaption von "Preview Picture" auf No gesetzt
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung

    Caption = 'Item Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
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
        area(processing)
        {
            action(Prev)
            {
                Caption = 'Last';
                Enabled = ScrollingEnabled_G;
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    // beterna DAN 27.07.17 erstellt
                    GetNextPicture(true);
                end;
            }
            action(Next)
            {
                Caption = 'Next';
                Enabled = ScrollingEnabled_G;
                Image = NextRecord;

                trigger OnAction()
                begin
                    // beterna DAN 27.07.17 erstellt
                    GetNextPicture(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        RecRef_LTR: RecordRef;
    begin
        //BEDAV DAN 08.11.16..
        if not UserHideAttachment_G then begin
            // beterna DAN 27.07.17..
            //Rücksetzen der EntryNo_G, wenn neuer Datensatz (z.B. bei Artikelliste)
            if CurrItem_G <> "No." then begin
                EntryNo_G := 0;
                CurrItem_G := "No.";
            end;
            //EntryNo_G wird beim Blättern gesetzt, in dem Fall darf nicht das Standardbild neu geholt werden
            if EntryNo_G = 0 then begin
                // ..beterna DAN 27.07.17
                Clear(TempBlob_GTT);
                RecRef_LTR.GetTable(Rec);
                FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GTT, RecRef_LTR);
                "Preview Picture" := TempBlob_GTT.Blob;
                // beterna DAN 27.07.17..
                ScrollingEnabled_G := FashionDocumentMgt_LC.GetNoOfScrollDocuments(RecRef_LTR) > 1;
            end;
            // ..beterna DAN 27.07.17
        end;
        //..BEDAV DAN 08.11.16
    end;

    trigger OnOpenPage()
    var
        UserSetup_LT: Record "User Setup";
    begin
        if UserSetup_LT.Get(UserId()) and UserSetup_LT."Hide Fashion Documents" then
            UserHideAttachment_G := true;
    end;

    var
        TempBlob_GTT: Record TempBlob temporary;
        UserHideAttachment_G: Boolean;
        ScrollingEnabled_G: Boolean;
        EntryNo_G: Integer;
        CurrItem_G: Code[20];

    [Scope('OnPrem')]
    procedure SetItemFilter(ItemNo_P: Code[20])
    begin
        SetRange("No.", ItemNo_P);
        CurrPage.Update(false);
    end;

    local procedure GetNextPicture(PrevPicture_P: Boolean)
    var
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        RecRef_LTR: RecordRef;
    begin
        // beterna DAN 27.07.17 Funktion holt das vorherige oder nächste Bild für den Artikel
        Clear(TempBlob_GTT);
        RecRef_LTR.GetTable(Rec);
        FashionDocumentMgt_LC.GetNextPicture(TempBlob_GTT, RecRef_LTR, EntryNo_G, PrevPicture_P);
        "Preview Picture" := TempBlob_GTT.Blob;
        CurrPage.Update();
    end;
}

