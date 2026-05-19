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
    Permissions = tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {
#pragma warning disable AW0009
            field(Picture; TempGlobalMaterial.Picture)
#pragma warning restore AW0009
            {
#pragma warning disable AC0028
                ToolTip = 'Specifies the Picture.';
#pragma warning restore AC0028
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
        if UserHideAttachment then begin
            Clear(TempGlobalMaterial);
            exit;
        end;

        Clear(TempBlob);
        Clear(TempGlobalMaterial);

        RecRefR.GetTable(Rec);
        if FashionDocumentMgt.GetPictureForRecord(TempBlob, RecRefR) then begin
            TempBlob.CreateInStream(InStream);
            TempGlobalMaterial.Picture.CreateOutStream(OutStream);
            CopyStream(OutStream, InStream);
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
        TempGlobalMaterial: Record "BET FN Material" temporary;
        TempBlob: Codeunit "Temp Blob";
        UserHideAttachment: Boolean;
}

