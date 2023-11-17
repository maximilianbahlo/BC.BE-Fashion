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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field(Picture2; Rec.Picture2)
            {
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
                Caption = 'Upload Picture';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Upload a picture.';

                trigger OnAction()
                var
                    BETFNBrandManagement: Codeunit "BET FN Brand Management";
                begin
                    BETFNBrandManagement.UploadBrandPicture(Rec);
                    CurrPage.Update();
                end;
            }
            action("Download Picture")
            {
                Caption = 'Download Picture';
                Image = ExportAttachment;
                ToolTip = 'Download Picture';
                trigger OnAction()
                var
                    BETFNBrandManagement: Codeunit "BET FN Brand Management";
                begin
                    BETFNBrandManagement.DownloadBrandPictures(Rec);
                end;
            }
        }
    }


}

