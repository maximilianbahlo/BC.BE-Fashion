/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407688 "MDE Picture Preview"
{
    Caption = 'MDE Picture Preview';
    Editable = false;
    PageType = Card;
    SourceTable = Item;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            // usercontrol(Xpansion; "Beterna.NavAddins.Xpansion")
            // {

            //     trigger ControlAddInReady()
            //     begin
            //         InitXpansionMDE();
            //     end;

            //     trigger XpansionControlEvent(nodeID: Text; eventName: Text; value: Text)
            //     begin
            //         //bei Page öffnen wird auch das Event verwendet, und bei Init muss nix ausgeführt werden
            //         if eventName = 'init' then
            //             exit;

            //         HandleXpansionMDE(nodeID, eventName, value);
            //     end;

            //     trigger CloseRequested()
            //     begin
            //     end;
            // }
        }
    }

    actions
    {
    }

    var
        NextPictureLbl: Label 'Next Picture';
        PictureNoCountLbl: Label 'Image %1 of %2';
        FashionDocument_GT: Record "Fashion Document";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox,TextEditor,NumPad,Image,Video,ExpressionCalculator;
        NodeID_G: Option ItemPictureID,NextButtonID,LabelID;
        ShowMorePictures_G: Boolean;
        ActualPicture_G: Integer;
        PictureCount_G: Integer;

    local procedure InitXpansionMDE()
    var
        Text001_L: Label 'https://www.schulbilder.org/malvorlage-schuh-dm27155.jpg';
        Base64Img_L: BigText;
        Buffer_L: Text;
        Lenght_L: Integer;
        Width_L: Integer;
        Height_L: Integer;
    begin
        // if SetFashionDocFromMDEEntry(Rec, FashionDocument_GT) then begin
        //     GetImage(Base64Img_L, Width_L, Height_L);
        //     Lenght_L := Base64Img_L.Length;
        //     if Lenght_L <> 0 then begin
        //         if ShowMorePictures_G then
        //             CurrPage.Xpansion.AddElement(
        //                   Format(XpansionElements_G::PushButton),
        //                   Format(NodeID_G::NextButtonID),
        //                   '', // Parent
        //                   'value:' + NextPictureLbl + '');
        //         CurrPage.Xpansion.AddElement(
        //           Format(XpansionElements_G::Image),
        //           Format(NodeID_G::ItemPictureID),
        //           '', // Parent
        //           'url:' + Format(Base64Img_L) + ',width:100%,height:auto,caption:' + StrSubstNo(PictureNoCountLbl, ActualPicture_G, PictureCount_G));
        //     end;
        // end;
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    begin
        case NodeID_P of
            Format(NodeID_G::NextButtonID):
                NodeID_G := NodeID_G::NextButtonID;
            else
                exit;
        end;

        case NodeID_G of
            NodeID_G::NextButtonID:
                NextPicture(FashionDocument_GT);
        end;
    end;

    local procedure GetImage(var Base64Img_P: BigText; var Width_P: Integer; var Height_P: Integer): Boolean
    var
        MDEGeneralMgt_LC: Codeunit "MDE General Mgt.";
    begin
        // #todo muss für AL überarbeitet werden
        // MDEGeneralMgt_LC.ConvertFashionDocImageToBase64BigText(FashionDocument_GT, Base64Img_P, Width_P, Height_P);
        exit(Base64Img_P.Length <> 0);
    end;

    local procedure SetFashionDocFromMDEEntry(var Item_PTT: Record Item temporary; var FashionDocument_PT: Record "Fashion Document"): Boolean
    var
        TenantMedia_LT: Record "Tenant Media";
        TenantMediaSet_LT: Record "Tenant Media Set";
        DotNetFunctions_LC: Codeunit "DotNet Exception Handler";
        FileManagement_LC: Codeunit "File Management";
        FullPictureFileName_L: Text;
        OutStream_L: OutStream;
        PK_L: array[4] of Text;
        EntryNo_L: Integer;
        FashionDocument_LT: Record "Fashion Document";
        I_L: Integer;
        Text001_L: Label 'No Item Picture for %1 %2 exists.';
    begin
        FashionDocument_PT.Reset();
        FashionDocument_PT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4", "Default Picture");
        FashionDocument_PT.SetRange("Source Table", DATABASE::Item);
        FashionDocument_PT.Ascending(false);
        FashionDocument_PT.SetRange("Source Field 1", Item_PTT."No.");
        PictureCount_G := FashionDocument_PT.Count;
        ShowMorePictures_G := PictureCount_G > 1;
        if not FashionDocument_PT.FindSet then
            Message(Text001_L, 'EAN', Item_PTT."No.")
        else
            exit(true);
    end;

    local procedure NextPicture(var FashionDocument_PT: Record "Fashion Document")
    var
        Base64Img_L: BigText;
        Buffer_L: Text;
        Lenght_L: Integer;
        Width_L: Integer;
        Height_L: Integer;
    begin
        if FashionDocument_PT.Next = 0 then begin
            SetFashionDocFromMDEEntry(Rec, FashionDocument_PT);
        end;

        GetImage(Base64Img_L, Width_L, Height_L);
        Lenght_L := Base64Img_L.Length;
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

