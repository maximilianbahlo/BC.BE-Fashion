/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138680 "BET FN Colour Position Matrix"
{
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell
    // BEDAV FD 17.03.16 Actions überarbeitet
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert:
    //                             - "ColourEditable" -> ColourEditable_G
    //                             - "Line TypeEditable" -> LineTypeEditable_G
    //                             - "TextEditable" -> TextEditable_G
    //                             - "1.Editable" .. "10.Editable" -> Editable1_G .. Editable10_G
    //                             - "1.Emphasize" .. "10.Emphasize" -> Emphasize1_G .. Emphasize10_G

    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Colour Position Matrix';
    PageType = List;
    SourceTable = "BET FN Colour Position Matrix";
    SourceTableView = where("Line Type" = filter(<> Code & <> Position));

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = ColourEditable_G;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the Line Type.';
                    Editable = false;
                    Visible = false;
                }
                field(Text; Rec.Text)
                {
                    ToolTip = 'Specifies the Text.';
                    Editable = TextEditable_G;
                }
                field("No. of Textlines"; Rec."No. of Textlines")
                {
                    ToolTip = 'Specifies the number of Textlines.';
                }
                field("1."; Rec."1.")
                {
                    ToolTip = 'Specifies the 1.';
                    Editable = Editable1_G;
                    Style = Strong;
                    StyleExpr = Emphasize1_G;
                    CaptionClass = ColourPosDescArray[1];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("1."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("1."), false);
                    end;
                }
                field("2."; Rec."2.")
                {
                    ToolTip = 'Specifies the 2.';
                    Editable = Editable2_G;
                    Style = Strong;
                    StyleExpr = Emphasize2_G;
                    CaptionClass = ColourPosDescArray[2];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("2."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("2."), false);
                    end;
                }
                field("3."; Rec."3.")
                {
                    ToolTip = 'Specifies the 3.';
                    Editable = Editable3_G;
                    Style = Strong;
                    StyleExpr = Emphasize3_G;
                    CaptionClass = ColourPosDescArray[3];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("3."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("3."), false);
                    end;
                }
                field("4."; Rec."4.")
                {
                    ToolTip = 'Specifies the 4.';
                    Editable = Editable4_G;
                    Style = Strong;
                    StyleExpr = Emphasize4_G;
                    CaptionClass = ColourPosDescArray[4];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("4."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("4."), false);
                    end;
                }
                field("5."; Rec."5.")
                {
                    ToolTip = 'Specifies the 5.';
                    Editable = Editable5_G;
                    Style = Strong;
                    StyleExpr = Emphasize5_G;
                    CaptionClass = ColourPosDescArray[5];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("5."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("5."), false);
                    end;
                }
                field("6."; Rec."6.")
                {
                    ToolTip = 'Specifies the 6.';
                    Editable = Editable6_G;
                    Style = Strong;
                    StyleExpr = Emphasize6_G;
                    CaptionClass = ColourPosDescArray[6];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("6."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("6."), false);
                    end;
                }
                field("7."; Rec."7.")
                {
                    ToolTip = 'Specifies the 7.';
                    Editable = Editable7_G;
                    Style = Strong;
                    StyleExpr = Emphasize7_G;
                    CaptionClass = ColourPosDescArray[7];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("7."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("7."), false);
                    end;
                }
                field("8."; Rec."8.")
                {
                    ToolTip = 'Specifies the 8.';
                    Editable = Editable8_G;
                    Style = Strong;
                    StyleExpr = Emphasize8_G;
                    CaptionClass = ColourPosDescArray[8];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("8."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("8."), false);
                    end;
                }
                field("9."; Rec."9.")
                {
                    ToolTip = 'Specifies the 9.';
                    Editable = Editable9_G;
                    Style = Strong;
                    StyleExpr = Emphasize9_G;
                    CaptionClass = ColourPosDescArray[9];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("9."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("9."), false);
                    end;
                }
                field("10."; Rec."10.")
                {
                    ToolTip = 'Specifies the 10.';
                    Editable = Editable10_G;
                    Style = Strong;
                    StyleExpr = Emphasize10_G;
                    CaptionClass = ColourPosDescArray[10];

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FarbpositionLookup(Rec, Rec.FieldNo("10."), true);
                    end;

                    trigger OnValidate()
                    begin
                        // if IsServiceTier then
                        FarbpositionLookup(Rec, Rec.FieldNo("10."), false);
                    end;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Line")
            {
                Caption = 'Line';
                action("&Description")
                {
                    Caption = 'Description';
                    ToolTip = 'Description';
                    Image = Text;
                    RunObject = page "BET FN Colour Position Mtx Txt";
                    RunPageLink = "Item No." = field("Item No."),
                                  Colour = field(Colour),
                                  "Colour Postion Matrix Line No." = field("Line No.");
                    RunPageView = sorting("Item No.", Colour, "Colour Postion Matrix Line No.", "Line No.");
                    ShortcutKey = 'Ctrl+B';
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("&Initialize")
                {
                    Caption = 'Initialize';
                    ToolTip = 'Initialize';
                    Image = NewSparkle;
                    ShortcutKey = 'Ctrl+F11';

                    trigger OnAction()
                    begin
                        Rec.CreateColourMatrix(CopyStr(Rec."Item No.", 1, 10));
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("&Initialize_Promoted"; "&Initialize")
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Description_Promoted"; "&Description")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // if IsServiceTier then
        SetFieldProperties();
        GetColourPositionDescription();
    end;

    trigger OnInit()
    begin
        Editable10_G := true;
        Editable9_G := true;
        Editable8_G := true;
        Editable7_G := true;
        Editable6_G := true;
        Editable5_G := true;
        Editable4_G := true;
        Editable3_G := true;
        Editable2_G := true;
        Editable1_G := true;
        TextEditable_G := true;
        ColourEditable_G := true;
    end;

    var
        ColourEditable_G: Boolean;
        Editable1_G: Boolean;
        Editable2_G: Boolean;
        Editable3_G: Boolean;
        Editable4_G: Boolean;
        Editable5_G: Boolean;
        Editable6_G: Boolean;
        Editable7_G: Boolean;
        Editable8_G: Boolean;
        Editable9_G: Boolean;
        Editable10_G: Boolean;
        Emphasize1_G: Boolean;
        Emphasize2_G: Boolean;
        Emphasize3_G: Boolean;
        Emphasize4_G: Boolean;
        Emphasize5_G: Boolean;
        Emphasize6_G: Boolean;
        Emphasize7_G: Boolean;
        Emphasize8_G: Boolean;
        Emphasize9_G: Boolean;
        Emphasize10_G: Boolean;
        TextEditable_G: Boolean;
        ColourPosDescArray: array[10] of Text[25];

    /// <summary>
    /// GetMaterial.
    /// </summary>
    /// <param name="PosCode_P">Code[10].</param>
    /// <param name="OldColour_P">Text[35].</param>
    /// <returns>Return variable ColourText_L of type Text[30].</returns>
    procedure GetMaterial(PosCode_P: Code[10]; OldColour_P: Text[35]) ColourText_L: Text[30]
    var
        ColourPos_LT: Record "BET FN Colour Position";
        MatSeasCol_LT: Record "BET FN Material Season Colours";
        FashItem_LT: Record Item;
        MatCode_L: Code[10];
        SeasCode_L: Code[10];
        IsHandled: Boolean;
    begin
        // BEDAV USC 04.11.15 OldColour_P Code10=>Code35
        if FashItem_LT.Get(Rec."Item No.") then
            SeasCode_L := FashItem_LT."BET FN Season";
        MatCode_L := '';
        ColourText_L := '';
        OnBeforeGetColourPosition(Rec, MatCode_L, ColourText_L, PosCode_P, SeasCode_L, IsHandled);
        if not IsHandled then
            if ColourPos_LT.Get(Rec."Item No.", PosCode_P) then begin
                ColourPos_LT.CalcFields(Material);
                if ColourPos_LT.Material <> '' then
                    MatCode_L := ColourPos_LT.Material;
                if (MatCode_L <> '') and (SeasCode_L <> '') then begin
                    MatSeasCol_LT.SetRange("Material Code", MatCode_L);
                    MatSeasCol_LT.SetRange(Season, SeasCode_L);
                    if Page.RunModal(0, MatSeasCol_LT) = Action::LookupOK then
                        ColourText_L := MatSeasCol_LT."Colour Description";
                end;
            end;
        if ColourText_L = '' then
            ColourText_L := CopyStr(OldColour_P, 1, MaxStrLen(ColourText_L));
    end;

    /// <summary>
    /// FarbpositionLookup.
    /// </summary>
    /// <param name="SourcRec_PT">Record "BET FN Colour Position Matrix".</param>
    /// <param name="FeldNr">Integer.</param>
    /// <param name="LP_Lookup">Boolean.</param>
    procedure FarbpositionLookup(SourcRec_PT: Record "BET FN Colour Position Matrix"; FeldNr: Integer; LP_Lookup: Boolean)
    var
        ColourPos_LT: Record "BET FN Colour Position";
        ColPosMxCodeLine_LT: Record "BET FN Colour Position Matrix";
        ColPosMxPosLine_LT: Record "BET FN Colour Position Matrix";
        ColPosMxCodeLineRecRef: RecordRef;
        ColPosMxPosLineRecRef: RecordRef;
        SourcRecRef: RecordRef;
        ColPosMxCodeLineFieldRef: FieldRef;
        ColPosMxPosLineFieldRef: FieldRef;
        SourcFieldRef: FieldRef;
        Code_L: Text[35];
        ColourText_L: Text[50];
    begin
        if LP_Lookup then
            case SourcRec_PT."Line Type" of
                SourcRec_PT."Line Type"::Colour:
                    begin
                        ColPosMxCodeLine_LT.SetRange("Item No.", SourcRec_PT."Item No.");
                        ColPosMxCodeLine_LT.SetRange(Colour, '');
                        ColPosMxCodeLine_LT.SetRange("Line Type", ColPosMxCodeLine_LT."Line Type"::Code);
                        ColPosMxCodeLine_LT.SetFilter("Line No.", '<%1', SourcRec_PT."Line No.");
                        if ColPosMxCodeLine_LT.FindLast() then begin
                            ColPosMxCodeLineRecRef.GetTable(ColPosMxCodeLine_LT);
                            ColPosMxCodeLineFieldRef := ColPosMxCodeLineRecRef.Field(FeldNr);
                            Code_L := ColPosMxCodeLineFieldRef.Value();
                            SourcRecRef.GetTable(SourcRec_PT);
                            SourcFieldRef := SourcRecRef.Field(FeldNr);
                            ColourText_L := SourcFieldRef.Value();
                            SourcFieldRef.Value := GetMaterial(CopyStr(Code_L, 1, 10), CopyStr(ColourText_L, 1, 35));
                            SourcRecRef.Modify();
                            CurrPage.Update();
                        end;
                    end;
                SourcRec_PT."Line Type"::Code:
                    begin
                        ColourPos_LT.Reset();
                        ColourPos_LT.SetRange("Item No.", SourcRec_PT."Item No.");
                        if Page.RunModal(0, ColourPos_LT) = Action::LookupOK then begin
                            SourcRecRef.GetTable(SourcRec_PT);
                            SourcFieldRef := SourcRecRef.Field(FeldNr);
                            SourcFieldRef.Value := ColourPos_LT."Colour Position";
                            SourcRecRef.Modify();
                            ColPosMxPosLine_LT.Reset();
                            ColPosMxPosLine_LT.SetRange("Item No.", SourcRec_PT."Item No.");
                            ColPosMxPosLine_LT.SetRange("Line Type", ColPosMxPosLine_LT."Line Type"::Position);
                            ColPosMxPosLine_LT.SetFilter("Line No.", '>%1', Rec."Line No.");
                            if not ColPosMxPosLine_LT.FindLast() then begin
                                ColPosMxPosLine_LT.Init();
                                ColPosMxPosLine_LT."Item No." := SourcRec_PT."Item No.";
                                ColPosMxPosLine_LT."Line No." := SourcRec_PT."Line No." + 10000;
                                ColPosMxPosLine_LT."Line Type" := ColPosMxPosLine_LT."Line Type"::Position;
                                ColPosMxPosLine_LT.Insert();
                            end;
                            ColPosMxPosLineRecRef.GetTable(ColPosMxPosLine_LT);
                            ColPosMxPosLineFieldRef := ColPosMxPosLineRecRef.Field(FeldNr);
                            ColPosMxPosLineFieldRef.Value := ColourPos_LT.Description;
                            ColPosMxPosLineRecRef.Modify();
                        end;
                    end;
            end;

        CurrPage.Update(true);
    end;

    local procedure SetFieldProperties()
    begin
        // if IsServiceTier then
        if Rec."Line Type" = Rec."Line Type"::Code then begin
            Emphasize1_G := true;
            Emphasize2_G := true;
            Emphasize3_G := true;
            Emphasize4_G := true;
            Emphasize5_G := true;
            Emphasize6_G := true;
            Emphasize7_G := true;
            Emphasize8_G := true;
            Emphasize9_G := true;
            Emphasize10_G := true;
        end else begin
            Emphasize1_G := false;
            Emphasize2_G := false;
            Emphasize3_G := false;
            Emphasize4_G := false;
            Emphasize5_G := false;
            Emphasize6_G := false;
            Emphasize7_G := false;
            Emphasize8_G := false;
            Emphasize9_G := false;
            Emphasize10_G := false;
        end;

        if Rec."Line Type" = Rec."Line Type"::Position then begin
            ColourEditable_G := false;
            TextEditable_G := false;
            Editable1_G := false;
            Editable2_G := false;
            Editable3_G := false;
            Editable4_G := false;
            Editable5_G := false;
            Editable6_G := false;
            Editable7_G := false;
            Editable8_G := false;
            Editable9_G := false;
            Editable10_G := false;
        end else begin
            ColourEditable_G := true;
            TextEditable_G := true;
            Editable1_G := true;
            Editable2_G := true;
            Editable3_G := true;
            Editable4_G := true;
            Editable5_G := true;
            Editable6_G := true;
            Editable7_G := true;
            Editable8_G := true;
            Editable9_G := true;
            Editable10_G := true;
        end;
    end;

    /// <summary>
    /// Copies Colour Position Description to global Array "ColourPosDescArray".
    /// </summary>
    local procedure GetColourPositionDescription()
    var
        BETFNColourPosition: Record "BET FN Colour Position";
        I: Integer;
    begin
        InitColourPosDescArray();
        I := 0;

        BETFNColourPosition.Reset();
        BETFNColourPosition.SetRange("Item No.", Rec."Item No.");
        if BETFNColourPosition.FindSet(false) then
            repeat
                I += 1;
                ColourPosDescArray[I] := BETFNColourPosition.Description;
            until (BETFNColourPosition.Next() = 0) or (I >= 10);
    end;

    /// <summary>
    /// Initializes the global ColourPosDescArray.
    /// </summary>
    local procedure InitColourPosDescArray()
    var
        I: Integer;
    begin
        for I := 1 to 10 do
            ColourPosDescArray[I] := Format(I);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetColourPosition(Rec: Record "BET FN Colour Position Matrix"; var MatCode_L: Code[10]; var ColourText_L: Text[30]; PosCode_P: Code[10]; SeasCode_L: Code[10]; var IsHandled: Boolean)
    begin
    end;
}

