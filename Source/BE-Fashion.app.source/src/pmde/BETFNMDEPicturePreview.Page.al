/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407688 "BET FN MDE Picture Preview"
{
    Caption = 'MDE Picture Preview';
    Editable = false;
    PageType = Card;
    SourceTable = Item;
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            usercontrol(BETADDButton; "BET ADD Button")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    InitializeButton();
                end;

                trigger OnValidate()
                begin
                    ValidateButton();
                end;
            }
            usercontrol(BETADDPicture; "BET ADD Picture")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    InitializePicture();
                end;
            }
        }
    }

    actions
    {
    }

    var
        FashionDocument_GT: Record "BET FN Fashion Document";
        NextPictureLbl: Label 'Next Picture';
        PictureNoCountLbl: Label 'Image %1 of %2', Comment = '%1 %2';
        ShowMorePictures_G: Boolean;
        ActualPicture_G: Integer;
        PictureCount_G: Integer;

    local procedure InitializeButton()
    begin

    end;

    local procedure ValidateButton()
    begin
        NextPicture(FashionDocument_GT);
    end;

    local procedure InitializePicture()
    var
        Base64Img_L: Text;
    begin
        if not SetFashionDocFromMDEEntry(Rec, FashionDocument_GT) then
            exit;

        if not GetImage(Base64Img_L) then
            exit;

        CurrPage.BETADDPicture.Caption(StrSubstNo(PictureNoCountLbl, ActualPicture_G, PictureCount_G));
        CurrPage.BETADDPicture.Source(Base64Img_L);
        CurrPage.BETADDPicture.Width('100%');

        if ShowMorePictures_G then begin
            CurrPage.BETADDButton.Text(NextPictureLbl);
        end;
    end;

    local procedure GetImage(var Base64Img_P: Text): Boolean
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
    begin
        FashionDocumentMgt_LC.GetPictureFromFDocInBlob(FashionDocument_GT, TempBlob);
        TempBlob.CreateInStream(InStream);
        Base64Img_P := Base64Convert.ToBase64(InStream);
        exit(Base64Img_P <> '');
    end;

    local procedure SetFashionDocFromMDEEntry(var Item_PTT: Record Item temporary; var FashionDocument_PT: Record "BET FN Fashion Document"): Boolean
    var
        NoItemPictureMsg: Label 'No Item Picture for %1 %2 exists.', Comment = '%1 %2';
    begin
        FashionDocument_PT.Reset();
        FashionDocument_PT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Default Picture");
        FashionDocument_PT.SetRange("Source Table", Database::Item);
        FashionDocument_PT.Ascending(false);
        FashionDocument_PT.SetRange("Source Field 1", Item_PTT."No.");
        PictureCount_G := FashionDocument_PT.Count();
        ShowMorePictures_G := PictureCount_G > 1;

        if not FashionDocument_PT.FindSet() then
            Message(NoItemPictureMsg, 'EAN', Item_PTT."No.")
        else
            exit(true);
    end;

    local procedure NextPicture(var FashionDocument_PT: Record "BET FN Fashion Document")
    var
        Base64Img_L: Text;
    begin
        if FashionDocument_PT.Next() = 0 then
            SetFashionDocFromMDEEntry(Rec, FashionDocument_PT);

        if GetImage(Base64Img_L) then begin
            ActualPicture_G += 1;
            if ActualPicture_G > PictureCount_G then
                ActualPicture_G := 1;

            CurrPage.BETADDPicture.Source(Base64Img_L);
            CurrPage.BETADDPicture.Caption(StrSubstNo(PictureNoCountLbl, ActualPicture_G, PictureCount_G));
        end;
    end;

    procedure SetItem(var Item_PTT: Record Item temporary)
    begin
        Rec := Item_PTT;
    end;
}

