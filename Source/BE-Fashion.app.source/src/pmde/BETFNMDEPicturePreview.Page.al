/// <summary>
/// 
/// Modules: [pmde]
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
        Base64Img: Text;
    begin
        if not SetFashionDocFromMDEEntry(Rec, FashionDocument_GT) then
            exit;

        if not GetImage(Base64Img) then
            exit;

        CurrPage.BETADDPicture.Caption(StrSubstNo(PictureNoCountLbl, ActualPicture_G, PictureCount_G));
        CurrPage.BETADDPicture.Source(Base64Img);
        CurrPage.BETADDPicture.Width('100%');

        if ShowMorePictures_G then begin
            CurrPage.BETADDButton.Text(NextPictureLbl);
        end;
    end;

    local procedure GetImage(var Base64Img: Text): Boolean
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
    begin
        BETFNFashionDocumentMgt.GetPictureFromFDocInBlob(FashionDocument_GT, TempBlob);
        TempBlob.CreateInStream(InStream);
        Base64Img := Base64Convert.ToBase64(InStream);
        exit(Base64Img <> '');
    end;

    local procedure SetFashionDocFromMDEEntry(var TempItem: Record Item temporary; var BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean
    var
        NoItemPictureMsg: Label 'No Item Picture for %1 %2 exists.', Comment = '%1 %2';
    begin
        BETFNFashionDocument.Reset();
        BETFNFashionDocument.SetCurrentKey("Source Table", "Source SystemId", "Default Picture");
        BETFNFashionDocument.SetRange("Source Table", Database::Item);
        BETFNFashionDocument.Ascending(false);
        BETFNFashionDocument.SetRange("Source SystemId", TempItem.SystemId);
        PictureCount_G := BETFNFashionDocument.Count();
        ShowMorePictures_G := PictureCount_G > 1;

        if not BETFNFashionDocument.FindSet() then
            Message(NoItemPictureMsg, 'EAN', TempItem."No.")
        else
            exit(true);
    end;

    local procedure NextPicture(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        Base64Img: Text;
    begin
        if BETFNFashionDocument.Next() = 0 then
            SetFashionDocFromMDEEntry(Rec, BETFNFashionDocument);

        if GetImage(Base64Img) then begin
            ActualPicture_G += 1;
            if ActualPicture_G > PictureCount_G then
                ActualPicture_G := 1;

            CurrPage.BETADDPicture.Source(Base64Img);
            CurrPage.BETADDPicture.Caption(StrSubstNo(PictureNoCountLbl, ActualPicture_G, PictureCount_G));
        end;
    end;

    procedure SetItem(var TempItem: Record Item temporary)
    begin
        Rec := TempItem;
    end;
}

