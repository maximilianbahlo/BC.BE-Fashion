/// <summary>
/// [brand]
/// Modules: 
/// </summary>
page 5232614 "BET FN Brand Picture Part"
{
    // beterna USC 05.07.17 Control Picture: ShowCation = No (#948)

    Caption = 'Brand Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Brand";

    layout
    {
        area(content)
        {
            field(Picture2; Rec.Picture2)
            {
                ApplicationArea = All;
                ShowCaption = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Upload Picture")
            {
                ApplicationArea = All;
                Caption = 'Upload Picture';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload a picture.';

                trigger OnAction()
                var
                    BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                begin
                    BETFNTenantMediaMgt.UploadBrandPicture(Rec);
                    CurrPage.Update();
                end;
            }
            action("Download Picture")
            {
                ApplicationArea = All;
                Caption = 'Download Picture';
                Image = ExportAttachment;
                ToolTip = 'Download Picture';
                trigger OnAction()
                var
                    BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
                begin
                    BETFNTenantMediaMgt.DownloadBrandPictures(Rec);
                end;
            }
        }
    }


}

