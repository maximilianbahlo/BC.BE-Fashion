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
#if ONPREM
            action("Upload Picture")
            {
                ApplicationArea = All;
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
#endif
#if ONPREM
            action("Download Picture")
            {
                ApplicationArea = All;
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
#endif
        }
    }


}

