/// <summary>
/// [fn-reports]
/// Modules: 
/// </summary>
report 5407806 "BET FN Item Description PDM"
{
    // beterna KWE 25.04.19 - Code-Isolierung: Dateizugriff und .NET entfernt

    ApplicationArea = All;
    UsageCategory = Lists;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/ItemDescriptionPDM.rdlc';

    Caption = 'Item Description PDM';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "Vendor Item No.", "BET FN Season";
            column(No_Item; Item."No.")
            {
            }
            column(Description_Item; Item.Description)
            {
            }
            column(Picture_Item; Item.Picture)
            {
            }
            column(VendorNo_Item; Item."Vendor No.")
            {
            }
            column(VendorName_Item; Item."BET FN Vendor Name")
            {
            }
            column(VendorItemNo_Item; Item."Vendor Item No.")
            {
            }
            column(ItemCategoryCode_Item; Item."Item Category Code")
            {
            }
            column(ItemCategoryDescription_Item; Item."BET FN Item Category Desc")
            {
            }
            column(MainMaterial_Item; Item."BET FN Main Material")
            {
            }
            column(MaterialDescription_G; MaterialDescription_G)
            {
            }
            column(Season_Item; Item."BET FN Season")
            {
            }
            column(ShowItemPage_G; ShowItemPage_G)
            {
            }
            column(TempItemPicture_GTT; TempTempBlob_GTT.Blob)
            {
            }
            dataitem("Washing Labels assigned"; "BET FN Washing Labels Assigned")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING(Sequence);
                dataitem("Washing Labels"; "BET FN Washing Labels")
                {
                    DataItemLink = Code = FIELD("Washing Label Code");
                    DataItemTableView = SORTING(Code);
                    column(Code_WashingLabels; "Washing Labels".Code)
                    {
                    }
                    column(Sequence_WashingLabels; "Washing Labels".Sequence)
                    {
                    }
                    column(Picture_WashingLabels; "Washing Labels".Picture)
                    {
                    }
                    column(Description_WashingLabels; "Washing Labels".Description)
                    {
                    }
                    column(ColNo_WashingLabels; ColNo_G)
                    {
                    }
                    column(RowNo_WashingLabels; RowNo_G)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        "Washing Labels".CalcFields(Picture);
                        if "Washing Labels".Picture.HasValue() then begin
                            ColNo_G += 1;
                            if ColNo_G / 7 = 1 then begin
                                ColNo_G := 1;
                                RowNo_G += 1;
                            end;
                        end;
                    end;

                    trigger OnPostDataItem()
                    begin
                        ColNo_G := 0;
                        RowNo_G := 1;
                    end;
                }

                trigger OnPreDataItem()
                begin
                    ColNo_G := 0;
                    RowNo_G := 1;
                end;
            }
            dataitem(ItemPictureLoop; "Integer")
            {
                column(Number_ItemPictureLoop; Number)
                {
                }
                column(Blob_TempItemPicture_GTT_ItemPictureLoop; TempTempBlob_GTT.Blob)
                {
                }
                column(ColNo_ItemPictureLoop; ColNo_G)
                {
                }
                column(RowNo_ItemPictureLoop; RowNo_G)
                {
                }
                column(ColourCode_ItemPictureLoop; ColourCode_G)
                {
                }
                column(ColourDesc_ItemPictureLoop; ColourDesc_G)
                {
                }

                trigger OnAfterGetRecord()
                var
                    ColoursAssigned_LT: Record "BET FN Colours Assigned";
                begin
                    if ItemPictureLoop.Number = 1 then
                        TempTempBlob_GTT.FindSet()
                    else
                        TempTempBlob_GTT.Next();

                    TempTempBlob_GTT.CalcFields(Blob);
                    if TempTempBlob_GTT.Blob.HasValue() then begin
                        ColNo_G += 1;
                        if ColourCodeArray_G[Number] <> '' then begin
                            ColoursAssigned_LT.Get(Item."No.", ColourCodeArray_G[Number]);
                            ColourCode_G := ColoursAssigned_LT."Colour Code";
                            ColourDesc_G := ColoursAssigned_LT."Colour Description";
                        end else begin
                            ColourCode_G := '';
                            ColourDesc_G := '';
                        end;
                        //Zeilenumbruch nach 4 Bildern
                        if ColNo_G / 5 = 1 then begin
                            ColNo_G := 1;
                            RowNo_G += 1;
                        end;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    ItemPictureLoop.Reset();
                    ItemPictureLoop.SetRange(Number, 1, TempTempBlob_GTT.Count());
                end;
            }
            dataitem("Colours Assigned"; "BET FN Colours Assigned")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Item No.", "Colour Code");
                column(ColourCode_ColoursAssigned; "Colours Assigned"."Colour Code")
                {
                }
                column(ColourDescription_ColoursAssigned; "Colours Assigned"."Colour Description")
                {
                }
            }
            dataitem("Size Runs Assigned"; "BET FN Size Runs Assigned")
            {
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Item No.", "Size Run");
                column(SizeRun_SizeRunsAssigned; "Size Runs Assigned"."Size Run")
                {
                }
                column(Description_SizeRunsAssigned; "Size Runs Assigned".Description)
                {
                }
                column(SizeRunGroup_SizeRunsAssigned; "Size Runs Assigned"."Size Run Group")
                {
                }
                column(SizeRunGroupSequence_SizeRunsAssigned; "Size Runs Assigned"."Size Run Group Sequence")
                {
                }
            }
            dataitem("Comment Line"; "Comment Line")
            {
                DataItemTableView = SORTING("Table Name", "No.", "Line No.");
                column(Date_CommentLine; "Comment Line".Date)
                {
                }
                column(Code_CommentLine; "Comment Line".Code)
                {
                }
                column(Comment_CommentLine; "Comment Line".Comment)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                ShowItemPage_G := true;
                ShowLabelPage_G := false;
                ShowMeasurementsPage_G := false;
                ShowNOSPacksPage_G := false;
                ShowFashionPacksPage_G := false;
                ShowCommentsPage_G := false;

                GetMaterialDescription("BET FN Main Material");
                GetItemPicture("No.");
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        ItemNo_CaptionLbl = 'Item No.';
        Manufacturer_CaptionLbl = 'Manufacturer';
        SampleDescription_CaptionLbl = 'Sample Description';
        ItemCategory_CaptionLbl = 'Item Category';
        Unit_CaptionLbl = 'Unit';
        SampleSize_CaptionLbl = 'Sample Size';
        Material_CaptionLbl = 'Material';
        Supplier_CaptionLbl = 'Supplier';
        ForLabel_CaptionLbl = 'for Label';
        CareLabel_CaptionLbl = 'Care Label';
        Colour_CaptionLbl = 'Colour';
        Measurements_CaptionLbl = 'Measurements';
        Size_CaptionLbl = 'Size';
        Weight_CaptionLbl = 'Weight';
        ColourDescription_CaptionLbl = 'Colour Description';
        PantoneNo_CaptionLbl = 'Pantone No.';
        Comment_CaptionLbl = 'Comment';
    }

    var
        TempTempBlob_GTT: Record TempBlob temporary;
        MaterialDescription_G: Text;
        ShowItemPage_G: Boolean;
        ShowLabelPage_G: Boolean;
        ShowMeasurementsPage_G: Boolean;
        ShowNOSPacksPage_G: Boolean;
        ShowFashionPacksPage_G: Boolean;
        ShowCommentsPage_G: Boolean;
        ColNo_G: Integer;
        RowNo_G: Integer;
        ColourCodeArray_G: array[30] of Text;
        ColourCode_G: Code[35];
        ColourDesc_G: Text;

    local procedure GetMaterialDescription(MaterialCode_P: Code[10])
    var
        Material_LT: Record "BET FN Material";
        MaterialDescription_LT: Record "BET FN Material Description";
    begin
        MaterialDescription_G := '';

        if not Material_LT.Get(MaterialCode_P) then
            exit;

        if Material_LT.Code <> '' then begin
            MaterialDescription_LT.Reset();
            MaterialDescription_LT.SetRange(Type, MaterialDescription_LT.Type::Material);
            MaterialDescription_LT.SetRange("Source Code", Material_LT.Code);
            if MaterialDescription_LT.FindSet() then
                repeat
                    if MaterialDescription_G = '' then
                        MaterialDescription_G := MaterialDescription_LT.Text
                    else
                        MaterialDescription_G := StrSubstNo('%1, %2', MaterialDescription_G, MaterialDescription_LT.Text);
                until MaterialDescription_LT.Next() = 0;
        end;
    end;

    local procedure GetItemPicture(ItemNo_P: Code[20])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FashionDocument_LT: Record "BET FN Fashion Document";
        FashionDocumentSourceTables_LT: Record "BET FN Fashion Doc Src Tabs";
        PictureCounter_L: Integer;
        PictureAvailable_L: Boolean;
    begin
        PictureCounter_L := 0;
        Clear(TempTempBlob_GTT);
        Clear(ColourCodeArray_G);
        if FashionDocumentSourceTables_LT.Get(Database::"BET FN Colours Assigned") then begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", ItemNo_P);
            if ColoursAssigned_LT.FindSet() then
                repeat
                    FashionDocument_LT.Reset();
                    FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                    FashionDocument_LT.SetRange("Source Table", Database::"BET FN Colours Assigned");
                    FashionDocument_LT.SetRange("Source Field 1", ItemNo_P);
                    FashionDocument_LT.SetRange("Source Field 2", ColoursAssigned_LT."Colour Code");
                    //FashionDocument_LT.SetRange("Default Picture",true);
                    if FashionDocument_LT.FindSet() then
                        repeat
                            GetPicture(FashionDocument_LT);
                            PictureAvailable_L := true;
                            PictureCounter_L += 1;
                            ColourCodeArray_G[PictureCounter_L] := ColoursAssigned_LT."Colour Code";
                        until FashionDocument_LT.Next() = 0;
                until ColoursAssigned_LT.Next() = 0;
        end else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", ItemNo_P);
            if ColoursAssigned_LT.FindSet() then
                repeat
                    FashionDocument_LT.Reset();
                    FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
                    FashionDocument_LT.SetRange("Source Table", Database::Item);
                    FashionDocument_LT.SetRange("Source Field 1", ItemNo_P);
                    FashionDocument_LT.SetRange("Source Field 2", ColoursAssigned_LT."Colour Code");
                    //FashionDocument_LT.SetRange("Default Picture",true);
                    FashionDocument_LT.SetRange("Show in Colours Assigned", true);
                    if FashionDocument_LT.FindSet() then
                        repeat
                            GetPicture(FashionDocument_LT);
                            PictureAvailable_L := true;
                            PictureCounter_L += 1;
                            ColourCodeArray_G[PictureCounter_L] := ColoursAssigned_LT."Colour Code";
                        until FashionDocument_LT.Next() = 0
                    else begin
                        FashionDocument_LT.SetRange("Source Field 2");
                        FashionDocument_LT.SetRange("Show in Colours Assigned");
                        FashionDocument_LT.SetRange("Default Picture", true);
                        if FashionDocument_LT.FindFirst() then begin
                            GetPicture(FashionDocument_LT);
                            PictureAvailable_L := true;
                            PictureCounter_L += 1;
                            ColourCodeArray_G[PictureCounter_L] := ColoursAssigned_LT."Colour Code";
                        end;
                    end;
                until ColoursAssigned_LT.Next() = 0;
        end;

        //Artikelbild holne wenn kein Artikelbild je Farbe vorhanden ist
        if not PictureAvailable_L then begin
            FashionDocument_LT.Reset();
            FashionDocument_LT.SetCurrentKey("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            FashionDocument_LT.SetRange("Source Table", Database::Item);
            FashionDocument_LT.SetRange("Source Field 1", ItemNo_P);
            FashionDocument_LT.SetRange("Default Picture", true);
            if FashionDocument_LT.FindFirst() then begin
                GetPicture(FashionDocument_LT);
                PictureAvailable_L := true;
                //PictureCounter_L += 1;
                //ColourCodeArray_G[PictureCounter_L] := ColoursAssigned_LT."Colour Code";
            end else begin
                FashionDocument_LT.SetRange("Default Picture");
                if FashionDocument_LT.FindFirst() then begin
                    GetPicture(FashionDocument_LT);
                    PictureAvailable_L := true;
                    //PictureCounter_L += 1;
                    //ColourCodeArray_G[PictureCounter_L] := ColoursAssigned_LT."Colour Code";
                end;
            end;
        end;
    end;

    local procedure GetPicture(FashionDocument_PT: Record "BET FN Fashion Document")
    var
        NextEntryNo_L: Integer;
    begin
        // TempTempBlob_GTT.Reset();
        // if TempTempBlob_GTT.FindLast() then
        //     NextEntryNo_L := TempTempBlob_GTT."Primary Key"
        // else
        //     NextEntryNo_L := 0;

        // if FashionDocument_PT."Storage Type" = FashionDocument_PT."Storage Type"::Embedded then begin
        //     FashionDocument_PT.CalcFields(Attachment);
        //     if not FashionDocument_PT.Attachment.HasValue() then
        //         exit;

        //     TempTempBlob_GTT.Init();
        //     TempTempBlob_GTT."Primary Key" := NextEntryNo_L + 1;
        //     TempTempBlob_GTT.Blob := FashionDocument_PT.Attachment;
        //     TempTempBlob_GTT.Insert();
        // end;
        // #todo
    end;
}

