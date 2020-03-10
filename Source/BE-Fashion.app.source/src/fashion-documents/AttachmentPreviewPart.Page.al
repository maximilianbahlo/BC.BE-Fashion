page 5232588 "Attachment Preview Part"
{
    // BEDAV USC 28.01.2013
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV DAN 08.10.16 Anpassung MediaSet und Vereinheitlichung Funktionen, Uppercase in Photo Import
    // beterna DAN 27.07.17 #896 Überarbeitung FN-Dokumentverwaltung
    // beterna DAN 27.09.17 #1011 Anzeige übergebenes Blob (u.a. für Barcode Identnummer)
    // beterna KWE 25.04.19 - Code-Isolierung: SetPreviewFromFile entfernt

    Caption = 'Preview';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "Fashion Document";

    layout
    {
        area(content)
        {
            field(Picture; "Preview Picture")
            {
                ShowCaption = false;
            }
            // does not work in BC15 Webclient
            // field(ImageText_G; ImageText_G)
            // {
            // }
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
                    GetNextImage(true);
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
                    GetNextImage(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetFNDocuments();
    end;

    trigger OnOpenPage()
    var
        UserSetup_LT: Record "User Setup";
    begin
        if (UserSetup_LT.Get(UserId()) and UserSetup_LT."Hide Fashion Documents") or HideAttachment_G then
            UserHideAttachment_G := true;
    end;

    var
        ColoursAssigned_GT: Record "Colours Assigned";
        FashionDocument_GTT: Record "Fashion Document" temporary;
        TempBlob_GTT: Record TempBlob temporary;
        HideAttachment_G: Boolean;
        FromFile_G: Boolean;
        UserHideAttachment_G: Boolean;
        FromExternal_G: Boolean;
        FlowFilterMode_G: Boolean;
        CurrItem_G: Code[20];
        CurrColour_G: Code[10];
        ScrollingEnabled_G: Boolean;
        EntryNo_G: Integer;
        xEntryNo_G: Integer;
        ActualPic_G: Integer;
        PictureCount_G: Integer;
        ImageText_G: Text;
        ColourExists_G: Boolean;

    local procedure GetFNDocuments()
    var
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        RecRef_LTR: RecordRef;
        FilterItem_L: Code[20];
        FilterColour_L: Code[10];
    begin
        if UserHideAttachment_G then
            exit;

        //Externer Aufruf (Blob wird übergeben)
        if FromFile_G or FromExternal_G then begin
            "Preview Picture" := TempBlob_GTT.Blob;
            exit;
        end;

        FlowFilterMode_G := FashionDocumentMgt_LC.IsFlowFilterMode(Rec);
        if FlowFilterMode_G then begin
            //Flowfiltermodus - Suche und zeige bestes Bild für Artikel/Farbe
            FilterGroup(4);
            FilterItem_L := GetFilter("Item Filter");
            FilterColour_L := GetFilter("Colour Filter");
            FilterGroup(0);
            //Nur Suchen, wenn andere Artikelfarbe, Aktualsieren leert u.U. das Blob
            if (FilterItem_L <> CurrItem_G) or (FilterColour_L <> CurrColour_G) or (not "Preview Picture".HasValue()) then
                if (FilterItem_L = CurrItem_G) and (FilterColour_L = CurrColour_G) then
                    //Aktuelles Bild vom blättern verwenden
                    UpdateImagePart()
                else begin
                    //Standardbild holen
                    if FashionDocumentMgt_LC.GetTempScrollDocItemColour(FilterItem_L, FilterColour_L, FashionDocument_GTT) then
                        UpdateImagePart();
                    CurrItem_G := FilterItem_L;
                    CurrColour_G := FilterColour_L;
                end;
        end else 
            if FashionDocumentMgt_LC.IsFromExternalDocuments(Rec) then begin
                SetRecInTempFDoc();
                UpdateImagePart();
            end else begin
                //EntryNo_G zurücksetzen, wenn neuer Datensatz gewählt
                if xEntryNo_G <> "Entry No." then begin
                    EntryNo_G := 0;
                    xEntryNo_G := "Entry No.";
                end;
                //Standardbild nur holen, wenn EntryNo_G = 0, sonst erfolgt die Bildanzeige über das Blättern
                if EntryNo_G = 0 then begin  // beterna DAN 27.07.17
                    RecRef_LTR.GetTable(Rec);
                    FashionDocumentMgt_LC.GetTempScrollDocuments(RecRef_LTR, FashionDocument_GTT);
                    if not FashionDocument_GTT.IsEmpty() then
                        UpdateImagePart();
                end;
            end;
    end;

    local procedure UpdateImagePart()
    begin
        GetFDocInBlob();
        SetGlobalsFromFDoc(FashionDocument_GTT);
    end;

    local procedure GetFDocInBlob()
    var
        FashionDocument_LT: Record "Fashion Document";
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
    begin
        if FashionDocument_LT.Get(FashionDocument_GTT."Entry No.") then begin
            FashionDocumentMgt_LC.GetPictureFromFDocInBlob(FashionDocument_LT, TempBlob_GTT);
            Rec := FashionDocument_LT;
            "Preview Picture" := TempBlob_GTT.Blob;
        end else
            Clear("Preview Picture");
        //SetGlobalsFromFDoc(FashionDocument_LT);
    end;

    local procedure GetNextImage(ShowPrev_P: Boolean)
    begin
        //Blättern zwischen Fashion Dokumenten für denselben Datensatz
        if not ShowPrev_P then begin
            if FashionDocument_GTT.Next() = 0 then
                FashionDocument_GTT.FindFirst();
        end else 
            if FashionDocument_GTT.Next(-1) = 0 then
                FashionDocument_GTT.FindLast();

        GetFDocInBlob();
        EntryNo_G := FashionDocument_GTT."Entry No.";
    end;

    local procedure SetImageText()
    var
        ImageLbl: Label 'Image';
    begin
        ImageText_G := ImageLbl + ' ' + Format(ActualPic_G) + '/' + Format(PictureCount_G);
        if ColourExists_G then
            ImageText_G := ColoursAssigned_GT."Colour Code" + ' ' + ColoursAssigned_GT."Colour Description" + ' - ' + ImageText_G;
    end;

    local procedure SetRecInTempFDoc()
    begin
        FashionDocument_GTT.Reset();
        FashionDocument_GTT.DeleteAll();

        FashionDocument_GTT := Rec;
        FashionDocument_GTT."Output Sequence" := 1;
        FashionDocument_GTT.Insert();
    end;

    [Scope('OnPrem')]
    procedure ShowAttachment(ShowAttachment_P: Boolean)
    begin
        //Externer Aufruf, um die Anzeige zu unterdrücken
        HideAttachment_G := not ShowAttachment_P;
    end;

    [Scope('OnPrem')]
    procedure SetExternalEntryNo(EntryNo_P: Integer)
    var
        FashionDocument_LT: Record "Fashion Document";
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
    begin
        // beterna DAN 27.07.17 Funktion übergibt Lfd. Nummer des Anhangs von außen
        Clear(TempBlob_GTT);
        FromExternal_G := true;
        if FashionDocument_LT.Get(EntryNo_P) then
            FashionDocumentMgt_LC.GetPictureFromFDocInBlob(FashionDocument_LT, TempBlob_GTT);
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure SetPictureFromTempBlob(var TempBlob_PT: Record TempBlob)
    begin
        TempBlob_GTT := TempBlob_PT;
        FromExternal_G := true;
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure SetFlowFilterMode(FlowFilterMode_P: Boolean)
    begin
        // beterna DAN 27.07.17 Funktion setzt den Modus auf die Artikelfarbanzeige mit Übergabe als Flowfilter
        FlowFilterMode_G := FlowFilterMode_P;
        if FlowFilterMode_G then
            CurrPage.Update(false);
    end;

    local procedure GetNextPicture(PrevPicture_P: Boolean)
    var
        FashionDocument_LT: Record "Fashion Document";
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        RecRef_LTR: RecordRef;
    begin
        // beterna DAN 27.07.17 Funktion zum Holen des nächsten oder vorherigen Anhangs
        Clear(TempBlob_GTT);
        RecRef_LTR.GetTable(Rec);
        FashionDocumentMgt_LC.GetNextPicture(TempBlob_GTT, RecRef_LTR, EntryNo_G, PrevPicture_P);
        if FashionDocument_LT.Get(EntryNo_G) then begin
            Rec := FashionDocument_LT;
            SetGlobalsFromFDoc(FashionDocument_LT);
        end;
        "Preview Picture" := TempBlob_GTT.Blob;
    end;

    local procedure SetGlobalsFromFDoc(FashionDocument_PT: Record "Fashion Document")
    begin
        PictureCount_G := FashionDocument_GTT.Count();
        ScrollingEnabled_G := PictureCount_G > 1;

        if FlowFilterMode_G then begin
            ColourExists_G := false;
            Clear(ColoursAssigned_GT);
            with FashionDocument_PT do
                if "Source Table" = Database::"Colours Assigned" then begin
                    if ColoursAssigned_GT.Get("Source Field 1", "Source Field 2") then
                        ColourExists_G := true;
                end else
                    if ("Source Table" = Database::Item) and ("Colour Code" <> '') then
                        if ColoursAssigned_GT.Get("Source Field 1", "Colour Code") then
                            ColourExists_G := true;
        end;
        ActualPic_G := FashionDocument_GTT."Output Sequence";
        SetImageText();
    end;
}

