/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232544 "BET FN Colour Entry Buffer"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV THK 15.12.15 - Farbauswahl aus Farbtabelle
    //                    - div. Pageeigenschaften geändert
    // BEDAV THK 30.12.15 - "Vendor Colour Code" und "Vendor Colour Description" hinzugefügt + Sichtbarkeit
    // BEDAV CLI 09.03.16 - Anpassungen zugeordnete Farben
    // beterna DAN 20.11.17 - Überarbeitet für Kreditorfarben
    // beterna MTH 15.02.17 Filter auf Kreditor bei Kreditorfarben

    Caption = 'Colour Entry Buffer';
    DeleteAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Colour Entry Buffer";
    SourceTableTemporary = true;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';

                    trigger OnAssistEdit()
                    var
                        Colour_LT: Record "BET FN Colour";
                        ColoursAssigned_LT: Record "BET FN Colours Assigned";
                        FashionSetup_LT: Record "BET FN Fashion Setup";
                        VendorColour_LT: Record "BET FN Vendor Colour";
                        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                        Item_LT: Record Item;
                        Vendor_LT: Record Vendor;
                        PictureMgt_LC: Codeunit "BET FN Picture Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        Rec."Item No." := ItemNo_G;
                        Item_LT.Get(Rec."Item No.");
                        FashionSetup_LT.Get();

                        if Vendor_LT.Get(Item_LT."Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" and FashionSetup_LT."Use Vendor Colour as Internal" then begin
                            //beterna MTH 15.02.17...
                            VendorColour_LT.Reset();
                            VendorColour_LT.SetRange("Vendor No.", Vendor_LT."No.");
                            //...beterna MTH 15.02.17
                            if Page.RunModal(0, VendorColour_LT) = Action::LookupOK then
                                Rec.Validate("Colour Code", VendorColour_LT."Vendor Colour Code")
                            else
                                exit;
                        end else
                            if Page.RunModal(Page::"BET FN Colours", Colour_LT) = Action::LookupOK then begin
                                Rec.Validate("Colour Code", Colour_LT.Code);
                                RecRef_LTR.GetTable(Rec);
                                PictureMgt_LC.GetColourPicture(RecRef_LTR);
                                RecRef_LTR.SetTable(Rec);
                            end else
                                exit;

                        //BEDAV CLI 09.03.16 ...
                        if not ColoursAssigned_LT.Get(Rec."Item No.", Rec."Colour Code") then begin
                            ColoursAssigned_LT.Init();
                            ColoursAssigned_LT."Item No." := Rec."Item No.";
                            ColoursAssigned_LT."Colour Code" := Rec."Colour Code";
                            ColoursAssigned_LT."Colour Description" := Rec."Colour Description";
                            ColoursAssigned_LT."Statistic Colour Code" := Rec."Statistic Colour Code";
                            ColoursAssigned_LT.Picture := Rec.Picture;
                            ColoursAssigned_LT."RGB Value (Red)" := Rec."RGB Value (Red)";
                            ColoursAssigned_LT."RGB Value (Green)" := Rec."RGB Value (Green)";
                            ColoursAssigned_LT."RGB Value (Blue)" := Rec."RGB Value (Blue)";
                            ColoursAssigned_LT."RGB Value" := Rec."RGB Value";
                            ColoursAssigned_LT."Item Description" := Rec."Item Description";
                            ColoursAssigned_LT.Insert();
                        end;
                        //... BEDAV CLI 09.03.16

                        if Vendor_LT."BET FN Use Vendor Colours" then
                            if not VendorColoursAssigned_LT.Get(Rec."Item No.", Rec."Colour Code", Item_LT."Vendor No.", Rec."Vendor Colour Code") then begin
                                VendorColoursAssigned_LT.Init();
                                VendorColoursAssigned_LT."Item No." := Rec."Item No.";
                                VendorColoursAssigned_LT."Colour Code" := Rec."Colour Code";
                                VendorColoursAssigned_LT."Vendor No." := Item_LT."Vendor No.";
                                VendorColoursAssigned_LT."Vendor Colour Code" := Rec."Vendor Colour Code";
                                VendorColoursAssigned_LT."Vendor Colour Description" := Rec."Vendor Colour Description";
                                VendorColoursAssigned_LT."Colour Description" := Rec."Colour Description";
                                VendorColoursAssigned_LT."Statistic Colour Code" := Rec."Statistic Colour Code";
                                VendorColoursAssigned_LT.Insert();
                            end;
                    end;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Picture; Rec.Picture)
                {
                    ToolTip = 'Specifies the Picture.';
                    Editable = false;
                    Enabled = false;
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Vendor Colour Code"; Rec."Vendor Colour Code")
                {
                    ToolTip = 'Specifies the Vendor Colour Code.';
                    Editable = false;
                    Visible = VendorColourVisible_G;
                }
                field("Vendor Colour Description"; Rec."Vendor Colour Description")
                {
                    ToolTip = 'Specifies the Vendor Colour Description.';
                    Editable = false;
                    Visible = VendorColourVisible_G;
                }
            }
        }
    }

    actions
    {
    }

    var
        PurchaseLine_GT: Record "Purchase Line";
        VendorColourVisible_G: Boolean;
        ItemNo_G: Code[20];

    trigger OnAfterGetRecord()
    var
        PictureMgt_LC: Codeunit "BET FN Picture Mgt";
        RecRef_LRR: RecordRef;
    begin
        RecRef_LRR.GetTable(Rec);
        PictureMgt_LC.GetColourPicture(RecRef_LRR);
        RecRef_LRR.SetTable(Rec);
        SetVisibility(Rec); // BEDAV THK 30.12.15
    end;

    /// <summary>
    /// SetColours.
    /// </summary>
    /// <param name="ColourEntryBuffer_PT">VAR Record "BET FN Colour Entry Buffer".</param>
    procedure SetColours(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    begin
        Rec.Reset();
        Rec.DeleteAll();

        ColourEntryBuffer_PT.Reset();
        if ColourEntryBuffer_PT.Find('-') then
            repeat
                Rec.Init();
                Rec.TransferFields(ColourEntryBuffer_PT);
                Rec.Insert();
            until ColourEntryBuffer_PT.Next() = 0;

        CurrPage.Update(false);
    end;

    /// <summary>
    /// GetColours.
    /// </summary>
    /// <param name="ColourEntryBuffer_PT">VAR Record "BET FN Colour Entry Buffer".</param>
    procedure GetColours(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    begin
        ColourEntryBuffer_PT.Reset();
        ColourEntryBuffer_PT.DeleteAll();

        Rec.Reset();
        if Rec.Find('-') then
            repeat
                ColourEntryBuffer_PT.Init();
                ColourEntryBuffer_PT.TransferFields(Rec);
                ColourEntryBuffer_PT.Insert();
            until Rec.Next() = 0;
    end;

    /// <summary>
    /// SetItem.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    procedure SetItem(ItemNo_P: Code[20])
    begin
        ItemNo_G := ItemNo_P;
    end;

    /// <summary>
    /// SetOrderNo.
    /// </summary>
    /// <param name="OrderNo_P">Code[20].</param>
    [Obsolete('#33100 Pending removal - procedure will be removed in future', '24.4')]
    procedure SetOrderNo(OrderNo_P: Code[20])
    begin
        //OrderNo_G := OrderNo_P;
    end;

    local procedure SetVisibility(ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    var
        Vendor_LT: Record Vendor;
    begin
        // BEDAV THK 30.12.15
        if Vendor_LT.Get(ColourEntryBuffer_PT."Vendor No.") then
            VendorColourVisible_G := Vendor_LT."BET FN Use Vendor Colours";
    end;

    /// <summary>
    /// SetPurchline.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure SetPurchline(PurchaseLine_PT: Record "Purchase Line")
    begin
        PurchaseLine_GT := PurchaseLine_PT;
    end;
}

