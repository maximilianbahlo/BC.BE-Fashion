page 5079232 "Material Picture Part"
{
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV USC 14.09.16 Vereinheitlichung und Anpassung Bildanzeige an NAV 2017

    Caption = 'Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = Material;

    layout
    {
        area(content)
        {
            field(Picture; TempBlob_GTT.Blob)
            {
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
        // BEDAV USC 14.09.16..
        if not UserHideAttachment_G then begin
            Clear(TempBlob_GTT);
            RecRef_LTR.GetTable(Rec);
            UserHideAttachment_G := FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GTT, RecRef_LTR)
        end;
        // ..BEDAV USC 14.09.16
    end;

    trigger OnOpenPage()
    var
        UserSetup_LT: Record "User Setup";
    begin
        // BEDAV USC 14.09.16..
        if UserSetup_LT.Get(UserId()) and UserSetup_LT."Hide Fashion Documents" then
            UserHideAttachment_G := true;
        // BEDAV USC 14.09.16
    end;

    var
        TempBlob_GTT: Record TempBlob temporary;
        UserHideAttachment_G: Boolean;
}

