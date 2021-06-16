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
    begin
        InitXpansionMDE();
    end;

    local procedure ValidatePicture()
    begin

    end;

    local procedure InitXpansionMDE()
    var
        Base64Img_L: BigText;
        Buffer_L: Text;
        Lenght_L: Integer;
        Width_L: Integer;
        Height_L: Integer;
    begin
        if SetFashionDocFromMDEEntry(Rec, FashionDocument_GT) then begin
            GetImage(Base64Img_L, Width_L, Height_L);
            Lenght_L := Base64Img_L.Length();
            if Lenght_L <> 0 then begin
                if ShowMorePictures_G then begin
                    CurrPage.BETADDButton.Create();
                    CurrPage.BETADDButton.Text(NextPictureLbl);
                    // Format(NodeID_G::NextButtonID)
                end;

                CurrPage.BETADDPicture.Create();
                // Format(NodeID_G::ItemPictureID),'url:' + Format(Base64Img_L) + ',width:100%,height:auto,caption:' + StrSubstNo(PictureNoCountLbl, ActualPicture_G, PictureCount_G));
            end;
        end;
    end;

    local procedure GetImage(var Base64Img_P: BigText; var Width_P: Integer; var Height_P: Integer): Boolean
    var
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
    begin
        // #todo muss für AL überarbeitet werden
        // MDEGeneralMgt_LC.ConvertFashionDocImageToBase64BigText(FashionDocument_GT, Base64Img_P, Width_P, Height_P);
        exit(Base64Img_P.Length <> 0);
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
        Base64Img_L: BigText;
        Buffer_L: Text;
        Lenght_L: Integer;
        Width_L: Integer;
        Height_L: Integer;
    begin
        if FashionDocument_PT.Next() = 0 then
            SetFashionDocFromMDEEntry(Rec, FashionDocument_PT);

        GetImage(Base64Img_L, Width_L, Height_L);
        Lenght_L := Base64Img_L.Length();
        if Lenght_L <> 0 then begin
            ActualPicture_G += 1;
            if ActualPicture_G > PictureCount_G then
                ActualPicture_G := 1;
            // CurrPage.Xpansion.UpdateElement(
            //   Format(NodeID_G::ItemPictureID),
            //   'init',
            //   'url:' + Format(Base64Img_L) + ',width:100%,height:auto,caption:' + StrSubstNo(PictureNoCountLbl, ActualPicture_G, PictureCount_G));
        end;
    end;


    procedure SetItem(var Item_PTT: Record Item temporary)
    begin
        Rec := Item_PTT;
    end;
}

