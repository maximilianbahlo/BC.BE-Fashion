/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079232 "BET FN Material Picture Part"
{

    Caption = 'Picture';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Material";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Tenant Media" = rd,
                      tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {

#pragma warning disable AW0009
            field(Picture; TempTenantMedia.Content)
#pragma warning restore AW0009
            {
                ToolTip = 'Specifies the Picture.';
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    var
        FashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecRefR: RecordRef;
        InStream: InStream;
        OutStream: OutStream;
    begin
        if not UserHideAttachment then begin
            Clear(TempBlob);
            TempTenantMedia.Reset();
            TempTenantMedia.DeleteAll();

            RecRefR.GetTable(Rec);
            if FashionDocumentMgt.GetPictureForRecord(TempBlob, RecRefR) then begin
                TempBlob.CreateInStream(InStream);
                TempTenantMedia.Content.CreateOutStream(OutStream);
                CopyStream(OutStream, InStream);
            end;
        end;
    end;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(UserId()) and UserSetup."BET FN Hide Fashion Documents" then
            UserHideAttachment := true;
    end;

    var
        TempTenantMedia: Record "Tenant Media" temporary;
        TempBlob: Codeunit "Temp Blob";
        UserHideAttachment: Boolean;
}

