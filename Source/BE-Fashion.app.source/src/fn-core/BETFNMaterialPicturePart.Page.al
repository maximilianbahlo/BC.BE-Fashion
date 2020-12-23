/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079232 "BET FN Material Picture Part"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV USC 14.09.16 Vereinheitlichung und Anpassung Bildanzeige an NAV 2017

    Caption = 'Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Material";

    layout
    {
        area(content)
        {
            field(Picture; TempTenantMedia_GTT.Content)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Picture.';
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
        OutStream_L: OutStream;
        InStream_L: InStream;
    begin
        // BEDAV USC 14.09.16..
        if not UserHideAttachment_G then begin
            Clear(TempBlob_GC);
            TempTenantMedia_GTT.Reset();
            TempTenantMedia_GTT.DeleteAll();

            RecRef_LTR.GetTable(Rec);
            // UserHideAttachment_G := FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR)
            if FashionDocumentMgt_LC.GetPictureForRecord(TempBlob_GC, RecRef_LTR) then begin
                TempBlob_GC.CreateInStream(InStream_L);
                TempTenantMedia_GTT.Content.CreateOutStream(OutStream_L);
                CopyStream(OutStream_L, InStream_L);
                UserHideAttachment_G := true;
            end;
        end;
        // ..BEDAV USC 14.09.16
    end;

    trigger OnOpenPage()
    var
        UserSetup_LT: Record "User Setup";
    begin
        // BEDAV USC 14.09.16..
        if UserSetup_LT.Get(UserId()) and UserSetup_LT."BET FN Hide Fashion Documents" then
            UserHideAttachment_G := true;
        // BEDAV USC 14.09.16
    end;

    var
        TempTenantMedia_GTT: Record "Tenant Media" temporary;
        TempBlob_GC: Codeunit "Temp Blob";
        UserHideAttachment_G: Boolean;
}

