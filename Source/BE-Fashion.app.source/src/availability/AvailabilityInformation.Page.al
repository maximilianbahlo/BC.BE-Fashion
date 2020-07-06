page 5079314 "Availability Information"
{
    // BEDAV   CLI 31.03.16 Breite für das Feld "Text" geändert (55 -> 25)
    // beterna DAN 11.05.17 #811 Umstellung auf echte temporäre Page + Optimierung
    // beterna THK 07.07.17 - #869: kein SaveRecord bei Update
    // beterna ROP 11.06.18 - #1141: Anp. CreateAvailabilityInfo, UpdateSizeCaptions
    // beterna CLI 17.10.2018 - #1222: Variablennamen und Verwendung geändert:
    //                             - "Total QuantityVisible" -> TotalQuantityVisible_G

    AutoSplitKey = true;
    Caption = 'By Calendar Week';
    DataCaptionExpression = GetDataCaptionExpr();
    Editable = false;
    PageType = ListPart;
    SourceTable = "Availability Matrix Line";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                FreezeColumn = Text;
                ShowCaption = false;
                field(Date; Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Editable = false;
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Editable = false;
                    Visible = false;
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                    Editable = false;
                    Visible = false;
                }
                field(CW; CWText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CW.';
                    Caption = 'Week';
                }
                field(Text; Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    Editable = false;
                    Width = 25;
                }
                field("Field 1"; "Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Width = 5;
                }
                field("Field 2"; "Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Visible = FieldVisible2_G;
                    Width = 5;
                }
                field("Field 3"; "Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Visible = FieldVisible3_G;
                    Width = 5;
                }
                field("Field 4"; "Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Visible = FieldVisible4_G;
                    Width = 5;
                }
                field("Field 5"; "Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Visible = FieldVisible5_G;
                    Width = 5;
                }
                field("Field 6"; "Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Visible = FieldVisible6_G;
                    Width = 5;
                }
                field("Field 7"; "Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Visible = FieldVisible7_G;
                    Width = 5;
                }
                field("Field 8"; "Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Visible = FieldVisible8_G;
                    Width = 5;
                }
                field("Field 9"; "Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Visible = FieldVisible9_G;
                    Width = 5;
                }
                field("Field 10"; "Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Visible = FieldVisible10_G;
                    Width = 5;
                }
                field("Field 11"; "Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Visible = FieldVisible11_G;
                    Width = 5;
                }
                field("Field 12"; "Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Visible = FieldVisible12_G;
                    Width = 5;
                }
                field("Field 13"; "Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Visible = FieldVisible13_G;
                    Width = 5;
                }
                field("Field 14"; "Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Visible = FieldVisible14_G;
                    Width = 5;
                }
                field("Field 15"; "Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Visible = FieldVisible15_G;
                    Width = 5;
                }
                field("Field 16"; "Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Visible = FieldVisible16_G;
                    Width = 5;
                }
                field("Field 17"; "Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Visible = FieldVisible17_G;
                    Width = 5;
                }
                field("Field 18"; "Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Visible = FieldVisible18_G;
                    Width = 5;
                }
                field("Field 19"; "Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Visible = FieldVisible19_G;
                    Width = 5;
                }
                field("Field 20"; "Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Visible = FieldVisible20_G;
                    Width = 5;
                }
                field("Field 21"; "Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Visible = FieldVisible21_G;
                    Width = 5;
                }
                field("Field 22"; "Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Visible = FieldVisible22_G;
                    Width = 5;
                }
                field("Field 23"; "Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Visible = FieldVisible23_G;
                    Width = 5;
                }
                field("Field 24"; "Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Visible = FieldVisible24_G;
                    Width = 5;
                }
                field("Field 25"; "Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Visible = FieldVisible25_G;
                    Width = 5;
                }
                field("Field 26"; "Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Visible = FieldVisible26_G;
                    Width = 5;
                }
                field("Field 27"; "Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Visible = FieldVisible27_G;
                    Width = 5;
                }
                field("Field 28"; "Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Visible = FieldVisible28_G;
                    Width = 5;
                }
                field("Field 29"; "Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Visible = FieldVisible29_G;
                    Width = 5;
                }
                field("Field 30"; "Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Visible = FieldVisible30_G;
                    Width = 5;
                }
                field("Field 31"; "Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = GetCaptionClassValue(31);
                    Visible = FieldVisible31_G;
                    Width = 5;
                }
                field("Field 32"; "Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = GetCaptionClassValue(32);
                    Visible = FieldVisible32_G;
                    Width = 5;
                }
                field("Field 33"; "Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = GetCaptionClassValue(33);
                    Visible = FieldVisible33_G;
                    Width = 5;
                }
                field("Field 34"; "Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = GetCaptionClassValue(34);
                    Visible = FieldVisible34_G;
                    Width = 5;
                }
                field("Field 35"; "Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = GetCaptionClassValue(35);
                    Visible = FieldVisible35_G;
                    Width = 5;
                }
                field("Field 36"; "Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = GetCaptionClassValue(36);
                    Visible = FieldVisible36_G;
                    Width = 5;
                }
                field("Field 37"; "Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = GetCaptionClassValue(37);
                    Visible = FieldVisible37_G;
                    Width = 5;
                }
                field("Field 38"; "Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = GetCaptionClassValue(38);
                    Visible = FieldVisible38_G;
                    Width = 5;
                }
                field("Field 39"; "Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = GetCaptionClassValue(39);
                    Visible = FieldVisible39_G;
                    Width = 5;
                }
                field("Field 40"; "Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = GetCaptionClassValue(40);
                    Visible = FieldVisible40_G;
                    Width = 5;
                }
                field("Total Quantity"; "Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    Visible = TotalQuantityVisible_G;
                    Width = 10;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        AvailMatrixLineShowTemp_GTT.Reset();
        AvailMatrixLineShowTemp_GTT.SetRange("Line Type", AvailabilityMatrixLineTemp_GTT."Line Type"::Size);
        if AvailMatrixLineShowTemp_GTT.FindFirst() then
            UpdateSizeCaptions(SizeCaptions_G, AvailMatrixLineShowTemp_GTT);
    end;

    trigger OnAfterGetRecord()
    begin
        SetCWText();
        Field1_OnFormat(Format("Field 1"));
        Field2_OnFormat(Format("Field 2"));
        Field3_OnFormat(Format("Field 3"));
        Field4_OnFormat(Format("Field 4"));
        Field5_OnFormat(Format("Field 5"));
        Field6_OnFormat(Format("Field 6"));
        Field7_OnFormat(Format("Field 7"));
        Field8_OnFormat(Format("Field 8"));
        Field9_OnFormat(Format("Field 9"));
        Field10_OnFormat(Format("Field 10"));
        Field11_OnFormat(Format("Field 11"));
        Field12_OnFormat(Format("Field 12"));
        Field13_OnFormat(Format("Field 13"));
        Field14_OnFormat(Format("Field 14"));
        Field15_OnFormat(Format("Field 15"));
        Field16_OnFormat(Format("Field 16"));
        Field17_OnFormat(Format("Field 17"));
        Field18_OnFormat(Format("Field 18"));
        Field19_OnFormat(Format("Field 19"));
        Field20_OnFormat(Format("Field 20"));

        //FN ROP 12.06.18...
        Field21_OnFormat(Format("Field 21"));
        Field22_OnFormat(Format("Field 22"));
        Field23_OnFormat(Format("Field 23"));
        Field24_OnFormat(Format("Field 24"));
        Field25_OnFormat(Format("Field 25"));
        Field26_OnFormat(Format("Field 26"));
        Field27_OnFormat(Format("Field 27"));
        Field28_OnFormat(Format("Field 28"));
        Field29_OnFormat(Format("Field 29"));
        Field30_OnFormat(Format("Field 30"));
        Field31_OnFormat(Format("Field 31"));
        Field32_OnFormat(Format("Field 32"));
        Field33_OnFormat(Format("Field 33"));
        Field34_OnFormat(Format("Field 34"));
        Field35_OnFormat(Format("Field 35"));
        Field36_OnFormat(Format("Field 36"));
        Field37_OnFormat(Format("Field 37"));
        Field38_OnFormat(Format("Field 38"));
        Field39_OnFormat(Format("Field 39"));
        Field40_OnFormat(Format("Field 40"));
        // ...FN ROP 12.06.18

        TotalQuantityOnFormat(Format("Total Quantity"));
    end;

    trigger OnInit()
    begin
        FieldVisible2_G := true;
        FieldVisible3_G := true;
        FieldVisible4_G := true;
        FieldVisible5_G := true;
        FieldVisible6_G := true;
        FieldVisible7_G := true;
        FieldVisible8_G := true;
        FieldVisible9_G := true;
        FieldVisible10_G := true;
        FieldVisible11_G := true;
        FieldVisible12_G := true;
        FieldVisible13_G := true;
        FieldVisible14_G := true;
        FieldVisible15_G := true;
        FieldVisible16_G := true;
        FieldVisible17_G := true;
        FieldVisible18_G := true;
        FieldVisible19_G := true;
        FieldVisible20_G := true;

        //FN ROP 12.06.18...
        FieldVisible21_G := true;
        FieldVisible22_G := true;
        FieldVisible23_G := true;
        FieldVisible24_G := true;
        FieldVisible25_G := true;
        FieldVisible26_G := true;
        FieldVisible27_G := true;
        FieldVisible28_G := true;
        FieldVisible29_G := true;
        FieldVisible30_G := true;
        FieldVisible31_G := true;
        FieldVisible32_G := true;
        FieldVisible33_G := true;
        FieldVisible34_G := true;
        FieldVisible35_G := true;
        FieldVisible36_G := true;
        FieldVisible37_G := true;
        FieldVisible38_G := true;
        FieldVisible39_G := true;
        FieldVisible40_G := true;
        // ...FN ROP 12.06.18

        TotalQuantityVisible_G := true;
    end;

    trigger OnOpenPage()
    begin
        AvailMatrixLineShowTemp_GTT.Copy(Rec, true);  //beterna DAN 11.05.17
    end;

    var
        AvailMatrixLineShowTemp_GTT: Record "Availability Matrix Line" temporary;
        AvailabilityMatrixLineTemp_GTT: Record "Availability Matrix Line" temporary;
        AvailabilityCalcMgt_GC: Codeunit "Availability Calc. Mgt.";
        CWText_G: Text[30];
        SizeCaptions_G: array[40] of Code[30];
        [InDataSet]
        TotalQuantityVisible_G: Boolean;
        FieldVisible2_G: Boolean;
        FieldVisible3_G: Boolean;
        FieldVisible4_G: Boolean;
        FieldVisible5_G: Boolean;
        FieldVisible6_G: Boolean;
        FieldVisible7_G: Boolean;
        FieldVisible8_G: Boolean;
        FieldVisible9_G: Boolean;
        FieldVisible10_G: Boolean;
        FieldVisible11_G: Boolean;
        FieldVisible12_G: Boolean;
        FieldVisible13_G: Boolean;
        FieldVisible14_G: Boolean;
        FieldVisible15_G: Boolean;
        FieldVisible16_G: Boolean;
        FieldVisible17_G: Boolean;
        FieldVisible18_G: Boolean;
        FieldVisible19_G: Boolean;
        FieldVisible20_G: Boolean;
        FieldVisible21_G: Boolean;
        FieldVisible22_G: Boolean;
        FieldVisible23_G: Boolean;
        FieldVisible24_G: Boolean;
        FieldVisible25_G: Boolean;
        FieldVisible26_G: Boolean;
        FieldVisible27_G: Boolean;
        FieldVisible28_G: Boolean;
        FieldVisible29_G: Boolean;
        FieldVisible30_G: Boolean;
        FieldVisible31_G: Boolean;
        FieldVisible32_G: Boolean;
        FieldVisible33_G: Boolean;
        FieldVisible34_G: Boolean;
        FieldVisible35_G: Boolean;
        FieldVisible36_G: Boolean;
        FieldVisible37_G: Boolean;
        FieldVisible38_G: Boolean;
        FieldVisible39_G: Boolean;
        FieldVisible40_G: Boolean;

    [Scope('OnPrem')]
    procedure CreateAvailabilityInfo(SalesLine_PT: Record "Sales Line"; var AvailabilityMatrixLine_PT: Record "Availability Matrix Line"; SizeCode_P: Code[10]; CalledFromExtern_P: Boolean; IsEditable_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
        AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
        RecRefShow_LTR: RecordRef;
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        SizeIndex_L: Integer;
        DecimalBuffer_L: Decimal;
        DecimalBufferShow_L: Decimal;
    begin
        AvailabilityMatrixLineTemp_GTT.Reset();
        AvailabilityMatrixLineTemp_GTT.DeleteAll();

        AvailabilityCalcMgt_LC.InitCalculation(SalesLine_PT, AvailabilityMatrixLineTemp_GTT, IsEditable_P, SizeCode_P);

        if CalledFromExtern_P or (SizeCode_P = '') then begin
            AvailabilityMatrixLine_PT.Reset();
            AvailabilityMatrixLine_PT.DeleteAll();

            AvailabilityMatrixLineTemp_GTT.Reset();
            if AvailabilityMatrixLineTemp_GTT.Find('-') then
                repeat
                    AvailabilityMatrixLine_PT.Init();
                    AvailabilityMatrixLine_PT.TransferFields(AvailabilityMatrixLineTemp_GTT);
                    AvailabilityMatrixLine_PT.Insert();
                until AvailabilityMatrixLineTemp_GTT.Next() = 0;

        end else begin
            AvailabilityMatrixLine_PT.Reset();
            AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Size);
            if AvailabilityMatrixLine_PT.Find('-') then begin
                RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);
                //FN ROP 11.06.18...
                for Index_L := AvailabilityMatrixLine_PT.FieldNo("Field 1") to AvailabilityMatrixLine_PT.FieldNo("Field 40") do begin
                    //statt:FOR Index_L := AvailabilityMatrixLine_PT.FIELDNO("Field 1") TO AvailabilityMatrixLine_PT.FIELDNO("Field 20") DO BEGIN
                    // ...FN ROP 11.06.18
                    FieldRef_LFR := RecRef_LTR.Field(Index_L);
                    if Format(FieldRef_LFR.Value()) = SizeCode_P then begin
                        SizeIndex_L := Index_L;
                        //FN ROP 12.06.18...
                        Index_L := AvailabilityMatrixLine_PT.FieldNo("Field 40");
                        //statt:Index_L := AvailabilityMatrixLine_PT.FIELDNO("Field 20");
                        // ...FN ROP 12.06.18
                    end;
                end;

                AvailabilityMatrixLine_PT.Reset();
                AvailabilityMatrixLine_PT.Find('-');
                repeat
                    RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);
                    FieldRef_LFR := RecRef_LTR.Field(SizeIndex_L);

                    AvailabilityMatrixLineTemp_GTT.Reset();
                    AvailabilityMatrixLineTemp_GTT.SetRange("Source Type", AvailabilityMatrixLineTemp_GTT."Source Type"::"Sales Order");
                    AvailabilityMatrixLineTemp_GTT.SetRange("Source Document Type", AvailabilityMatrixLine_PT."Source Document Type");
                    AvailabilityMatrixLineTemp_GTT.SetRange("Source Document No.", AvailabilityMatrixLine_PT."Source Document No.");
                    AvailabilityMatrixLineTemp_GTT.SetRange("Item No.", AvailabilityMatrixLine_PT."Item No.");
                    AvailabilityMatrixLineTemp_GTT.SetRange(Colour, AvailabilityMatrixLine_PT.Colour);
                    AvailabilityMatrixLineTemp_GTT.SetRange("Size Run", AvailabilityMatrixLine_PT."Size Run");
                    AvailabilityMatrixLineTemp_GTT.SetRange("Line Type", AvailabilityMatrixLineTemp_GTT."Line Type"::Available);
                    AvailabilityMatrixLineTemp_GTT.SetRange("Start Date", AvailabilityMatrixLine_PT."Start Date");
                    if AvailabilityMatrixLineTemp_GTT.FindFirst() then begin
                        FieldRef_LFR.Value(AvailabilityMatrixLineTemp_GTT."Field 1");
                        RecRef_LTR.Modify();
                    end else
                        if AvailabilityMatrixLine_PT."Line Type" = AvailabilityMatrixLine_PT."Line Type"::Available then begin
                            FieldRef_LFR.Value('');
                            RecRef_LTR.Modify();
                        end;
                until AvailabilityMatrixLine_PT.Next() = 0;

                AvailabilityMatrixLineTemp_GTT.Reset();
                AvailabilityMatrixLineTemp_GTT.SetRange("Line Type", AvailabilityMatrixLineTemp_GTT."Line Type"::Available);
                if AvailabilityMatrixLineTemp_GTT.Find('-') then
                    repeat
                        AvailabilityMatrixLine_PT.Reset();
                        AvailabilityMatrixLine_PT.SetRange("Source Type", AvailabilityMatrixLine_PT."Source Type"::"Sales Order");
                        AvailabilityMatrixLine_PT.SetRange("Source Document Type", AvailabilityMatrixLineTemp_GTT."Source Document Type");
                        AvailabilityMatrixLine_PT.SetRange("Source Document No.", AvailabilityMatrixLineTemp_GTT."Source Document No.");
                        AvailabilityMatrixLine_PT.SetRange("Item No.", AvailabilityMatrixLineTemp_GTT."Item No.");
                        AvailabilityMatrixLine_PT.SetRange(Colour, AvailabilityMatrixLineTemp_GTT.Colour);
                        AvailabilityMatrixLine_PT.SetRange("Size Run", AvailabilityMatrixLineTemp_GTT."Size Run");
                        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLineTemp_GTT."Line Type");
                        AvailabilityMatrixLine_PT.SetRange("Start Date", AvailabilityMatrixLineTemp_GTT."Start Date");
                        if not AvailabilityMatrixLine_PT.FindFirst() then begin
                            AvailabilityMatrixLine_PT.Init();
                            AvailabilityMatrixLine_PT.TransferFields(AvailabilityMatrixLineTemp_GTT);
                            while not AvailabilityMatrixLine_PT.Insert() do
                                AvailabilityMatrixLine_PT."Line No." := AvailabilityMatrixLine_PT."Line No." - 1;

                            RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);
                            FieldRef_LFR := RecRef_LTR.Field(SizeIndex_L);
                            FieldRef_LFR.Value(AvailabilityMatrixLineTemp_GTT."Field 1");
                            RecRef_LTR.Modify();

                            AvailabilityCalcMgt_LC.ModifyTempRecord(AvailabilityMatrixLine_PT, FieldRef_LFR);

                            AvailabilityMatrixLine_PT."Field 1" := '';
                            AvailabilityMatrixLine_PT.Modify();
                        end;
                    until AvailabilityMatrixLineTemp_GTT.Next() = 0;

                AvailabilityMatrixLineTemp_GTT.Reset();
                AvailabilityMatrixLineTemp_GTT.DeleteAll();

                AvailabilityMatrixLine_PT.Reset();
                AvailabilityMatrixLine_PT.Find('-');
                repeat
                    AvailabilityMatrixLineTemp_GTT.Init();
                    AvailabilityMatrixLineTemp_GTT.TransferFields(AvailabilityMatrixLine_PT);
                    AvailabilityMatrixLineTemp_GTT.Insert();
                until AvailabilityMatrixLine_PT.Next() = 0;
            end;
        end;

        if IsEditable_P then
            CreateAdditionalDateLines(AvailabilityMatrixLineTemp_GTT);

        Reset();
        DeleteAll();

        AvailabilityMatrixLineTemp_GTT.Reset();
        if AvailabilityMatrixLineTemp_GTT.Find('-') then
            repeat
                Init();
                TransferFields(AvailabilityMatrixLineTemp_GTT);
                Insert();
            until AvailabilityMatrixLineTemp_GTT.Next() = 0;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Cumulative Availability" then begin
            Reset();
            SetRange("Line Type", "Line Type"::Available);
            if Find('+') then
                repeat
                    RecRefShow_LTR.GetTable(Rec);

                    AvailabilityMatrixLineTemp_GTT.Reset();
                    AvailabilityMatrixLineTemp_GTT.SetRange("Line Type", AvailabilityMatrixLineTemp_GTT."Line Type"::Available);
                    AvailabilityMatrixLineTemp_GTT.SetFilter(Date, '<%1', Date);
                    if AvailabilityMatrixLineTemp_GTT.Find('-') then
                        repeat
                            RecRef_LTR.GetTable(AvailabilityMatrixLineTemp_GTT);

                            //FN ROP 11.06.18...
                            for Index_L := FieldNo("Field 1") to FieldNo("Field 40")
                            //FOR Index_L := FIELDNO("Field 1") TO FIELDNO("Field 20")
                            // ...FN ROP 11.06.18
                            do begin
                                if not Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then
                                    DecimalBuffer_L := 0;
                                if not Evaluate(DecimalBufferShow_L, Format(RecRefShow_LTR.Field(Index_L))) then
                                    DecimalBufferShow_L := 0;

                                if DecimalBuffer_L + DecimalBufferShow_L <> 0 then begin
                                    FieldRef_LFR := RecRefShow_LTR.Field(Index_L);
                                    FieldRef_LFR.Value(Format(DecimalBuffer_L + DecimalBufferShow_L));
                                end;
                            end;

                            FieldRef_LFR := RecRefShow_LTR.Field(FieldNo("Total Quantity"));
                            if not Evaluate(DecimalBufferShow_L, Format(FieldRef_LFR.Value())) then
                                DecimalBufferShow_L := 0;

                            FieldRef_LFR.Value(DecimalBufferShow_L + AvailabilityMatrixLineTemp_GTT."Total Quantity");
                        until AvailabilityMatrixLineTemp_GTT.Next() = 0;
                        RecRefShow_LTR.Modify();
                until Next(-1) = 0;
        end;

        if not CalledFromExtern_P then begin
            DisplaySizes();
            CurrPage.Update(false);  // beterna THK 07.07.17 FALSE - kein SaveRecord ausführen
        end;
    end;

    [Scope('OnPrem')]
    procedure ClearAvailabilityInfo()
    begin
        AvailabilityMatrixLineTemp_GTT.Reset();
        AvailabilityMatrixLineTemp_GTT.DeleteAll();

        Reset();
        DeleteAll();

        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure UpdateSizeCaptions(var SizeCaptions_P: array[40] of Code[30]; AvailMatrixLine_PT: Record "Availability Matrix Line")
    begin
        Clear(SizeCaptions_P);
        SizeCaptions_P[1] := AvailMatrixLine_PT."Field 1";
        SizeCaptions_P[2] := AvailMatrixLine_PT."Field 2";
        SizeCaptions_P[3] := AvailMatrixLine_PT."Field 3";
        SizeCaptions_P[4] := AvailMatrixLine_PT."Field 4";
        SizeCaptions_P[5] := AvailMatrixLine_PT."Field 5";
        SizeCaptions_P[6] := AvailMatrixLine_PT."Field 6";
        SizeCaptions_P[7] := AvailMatrixLine_PT."Field 7";
        SizeCaptions_P[8] := AvailMatrixLine_PT."Field 8";
        SizeCaptions_P[9] := AvailMatrixLine_PT."Field 9";
        SizeCaptions_P[10] := AvailMatrixLine_PT."Field 10";
        SizeCaptions_P[11] := AvailMatrixLine_PT."Field 11";
        SizeCaptions_P[12] := AvailMatrixLine_PT."Field 12";
        SizeCaptions_P[13] := AvailMatrixLine_PT."Field 13";
        SizeCaptions_P[14] := AvailMatrixLine_PT."Field 14";
        SizeCaptions_P[15] := AvailMatrixLine_PT."Field 15";
        SizeCaptions_P[16] := AvailMatrixLine_PT."Field 16";
        SizeCaptions_P[17] := AvailMatrixLine_PT."Field 17";
        SizeCaptions_P[18] := AvailMatrixLine_PT."Field 18";
        SizeCaptions_P[19] := AvailMatrixLine_PT."Field 19";
        SizeCaptions_P[20] := AvailMatrixLine_PT."Field 20";

        //FN ROP 12.06.18...
        SizeCaptions_P[21] := AvailMatrixLine_PT."Field 21";
        SizeCaptions_P[22] := AvailMatrixLine_PT."Field 22";
        SizeCaptions_P[23] := AvailMatrixLine_PT."Field 23";
        SizeCaptions_P[24] := AvailMatrixLine_PT."Field 24";
        SizeCaptions_P[25] := AvailMatrixLine_PT."Field 25";
        SizeCaptions_P[26] := AvailMatrixLine_PT."Field 26";
        SizeCaptions_P[27] := AvailMatrixLine_PT."Field 27";
        SizeCaptions_P[28] := AvailMatrixLine_PT."Field 28";
        SizeCaptions_P[29] := AvailMatrixLine_PT."Field 29";
        SizeCaptions_P[30] := AvailMatrixLine_PT."Field 30";
        SizeCaptions_P[31] := AvailMatrixLine_PT."Field 31";
        SizeCaptions_P[32] := AvailMatrixLine_PT."Field 32";
        SizeCaptions_P[33] := AvailMatrixLine_PT."Field 33";
        SizeCaptions_P[34] := AvailMatrixLine_PT."Field 34";
        SizeCaptions_P[35] := AvailMatrixLine_PT."Field 35";
        SizeCaptions_P[36] := AvailMatrixLine_PT."Field 36";
        SizeCaptions_P[37] := AvailMatrixLine_PT."Field 37";
        SizeCaptions_P[38] := AvailMatrixLine_PT."Field 38";
        SizeCaptions_P[39] := AvailMatrixLine_PT."Field 39";
        SizeCaptions_P[40] := AvailMatrixLine_PT."Field 40";
        // ...FN ROP 12.06.18
    end;

    [Scope('OnPrem')]
    procedure SetCWText()
    var
        CWTxt: Label 'CW %1', Comment = '%1';
    begin
        if Date = 0D then
            CWText_G := ''
        else
            CWText_G := StrSubstNo(CWTxt, Date2DWY(Date, 2));
    end;

    [Scope('OnPrem')]
    procedure GetGlobalRecords(var AvailabilityMatrixLine_PT: Record "Availability Matrix Line"; var AvailMatrixLineShow_PT: Record "Availability Matrix Line")
    begin
        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.DeleteAll();

        AvailMatrixLineShow_PT.Reset();
        AvailMatrixLineShow_PT.DeleteAll();

        AvailabilityMatrixLineTemp_GTT.Reset();
        if AvailabilityMatrixLineTemp_GTT.Find('-') then
            repeat
                AvailabilityMatrixLine_PT.Init();
                AvailabilityMatrixLine_PT.TransferFields(AvailabilityMatrixLineTemp_GTT);
                AvailabilityMatrixLine_PT.Insert();
            until AvailabilityMatrixLineTemp_GTT.Next() = 0;

        Reset();
        if Find('-') then
            repeat
                AvailMatrixLineShow_PT.Init();
                AvailMatrixLineShow_PT.TransferFields(Rec);
                AvailMatrixLineShow_PT.Insert();
            until Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure DisplaySizes()
    var
        MatrixBufferTemp_LTT: Record "Matrix Buffer" temporary;
        MatrixMgt_LC: Codeunit "Matrix Mgt.";
        IntegerBuffer_L: Integer;
    begin
        AvailabilityMatrixLineTemp_GTT.Reset();
        AvailabilityMatrixLineTemp_GTT.SetRange("Line Type", AvailabilityMatrixLineTemp_GTT."Line Type"::Size);
        if AvailabilityMatrixLineTemp_GTT.Find('-') then
            repeat
                MatrixBufferTemp_LTT.Init();
                MatrixBufferTemp_LTT."Entry No." := AvailabilityMatrixLineTemp_GTT."Line No.";
                MatrixBufferTemp_LTT."Item No." := AvailabilityMatrixLineTemp_GTT."Item No.";
                MatrixBufferTemp_LTT."Size Run" := AvailabilityMatrixLineTemp_GTT."Size Run";
                MatrixBufferTemp_LTT.Insert();
            until AvailabilityMatrixLineTemp_GTT.Next() = 0;
        AvailabilityMatrixLineTemp_GTT.Reset();

        IntegerBuffer_L := MatrixMgt_LC.GetMaxSizeRange(MatrixBufferTemp_LTT);

        // beterna CLI 17.10.2018...
        //"Total QuantityVisible" := IntegerBuffer_L > 1;
        TotalQuantityVisible_G := IntegerBuffer_L > 1;
        // ...beterna CLI 17.10.2018
        FieldVisible2_G := IntegerBuffer_L > 1;
        FieldVisible3_G := IntegerBuffer_L > 2;
        FieldVisible4_G := IntegerBuffer_L > 3;
        FieldVisible5_G := IntegerBuffer_L > 4;
        FieldVisible6_G := IntegerBuffer_L > 5;
        FieldVisible7_G := IntegerBuffer_L > 6;
        FieldVisible8_G := IntegerBuffer_L > 7;
        FieldVisible9_G := IntegerBuffer_L > 8;
        FieldVisible10_G := IntegerBuffer_L > 9;
        FieldVisible11_G := IntegerBuffer_L > 10;
        FieldVisible12_G := IntegerBuffer_L > 11;
        FieldVisible13_G := IntegerBuffer_L > 12;
        FieldVisible14_G := IntegerBuffer_L > 13;
        FieldVisible15_G := IntegerBuffer_L > 14;
        FieldVisible16_G := IntegerBuffer_L > 15;
        FieldVisible17_G := IntegerBuffer_L > 16;
        FieldVisible18_G := IntegerBuffer_L > 17;
        FieldVisible19_G := IntegerBuffer_L > 18;
        FieldVisible20_G := IntegerBuffer_L > 19;

        //FN ROP 12.06.18...
        FieldVisible21_G := IntegerBuffer_L > 20;
        FieldVisible22_G := IntegerBuffer_L > 21;
        FieldVisible23_G := IntegerBuffer_L > 22;
        FieldVisible24_G := IntegerBuffer_L > 23;
        FieldVisible25_G := IntegerBuffer_L > 24;
        FieldVisible26_G := IntegerBuffer_L > 25;
        FieldVisible27_G := IntegerBuffer_L > 26;
        FieldVisible28_G := IntegerBuffer_L > 27;
        FieldVisible29_G := IntegerBuffer_L > 28;
        FieldVisible30_G := IntegerBuffer_L > 29;
        FieldVisible31_G := IntegerBuffer_L > 30;
        FieldVisible32_G := IntegerBuffer_L > 31;
        FieldVisible33_G := IntegerBuffer_L > 32;
        FieldVisible34_G := IntegerBuffer_L > 33;
        FieldVisible35_G := IntegerBuffer_L > 34;
        FieldVisible36_G := IntegerBuffer_L > 35;
        FieldVisible37_G := IntegerBuffer_L > 36;
        FieldVisible38_G := IntegerBuffer_L > 37;
        FieldVisible39_G := IntegerBuffer_L > 38;
        FieldVisible40_G := IntegerBuffer_L > 39;
        // ...FN ROP 12.06.18
    end;

    [Scope('OnPrem')]
    procedure CreateAdditionalDateLines(var AvailMatrixLine_PT: Record "Availability Matrix Line")
    var
        Item_LT: Record Item;
        ColoursAssigned_LT: Record "Colours Assigned";
        AvailMatrixLineTemp_LTT: Record "Availability Matrix Line" temporary;
        ToDate_L: Date;
        MinDate_L: Date;
        NextDate_L: Date;
        NextLineNo_L: Integer;
        MayBeShippedTxt: Label 'May be shipped';
        MaxDate_L: Date;
    begin
        AvailMatrixLine_PT.Reset();
        AvailMatrixLine_PT.SetRange("Line Type", AvailMatrixLine_PT."Line Type"::"To ship");
        if AvailMatrixLine_PT.Find('-') then
            repeat
                AvailMatrixLineTemp_LTT.Init();
                AvailMatrixLineTemp_LTT.TransferFields(AvailMatrixLine_PT);
                AvailMatrixLineTemp_LTT.Insert();
            until AvailMatrixLine_PT.Next() = 0;

        AvailMatrixLineTemp_LTT.Reset();
        if AvailMatrixLineTemp_LTT.Find('-') then begin
            MaxDate_L := CalcDate('<+6M>', AvailMatrixLineTemp_LTT.Date);
            repeat
                NextLineNo_L := AvailMatrixLineTemp_LTT."Line No." + 1000;

                CreateSpacer(AvailMatrixLine_PT, AvailMatrixLineTemp_LTT, NextLineNo_L);

                AvailMatrixLine_PT.Reset();
                AvailMatrixLine_PT.SetRange("Line Type", AvailMatrixLine_PT."Line Type"::Available);
                AvailMatrixLine_PT.SetFilter(Date, '>%1', AvailMatrixLineTemp_LTT.Date);
                if AvailMatrixLine_PT.FindFirst() then
                    ToDate_L := AvailMatrixLine_PT.Date
                else
                    ToDate_L := MaxDate_L;

                MinDate_L := CalcDate('<-CM + 2M>', AvailMatrixLineTemp_LTT.Date);
                if ToDate_L > MinDate_L then begin
                    NextDate_L := CalcDate('<-CM + 1M>', AvailMatrixLineTemp_LTT.Date);
                    repeat
                        AvailMatrixLine_PT.Init();
                        AvailMatrixLine_PT.TransferFields(AvailMatrixLineTemp_LTT);
                        AvailMatrixLine_PT.Date := NextDate_L;
                        AvailMatrixLine_PT."Start Date" := NextDate_L;
                        AvailMatrixLine_PT."End Date" := CalcDate('<CM>', NextDate_L);
                        AvailMatrixLine_PT."Line No." := NextLineNo_L;
                        NextLineNo_L := NextLineNo_L + 1000;
                        AvailMatrixLine_PT."Additional Date Line" := true;
                        AvailMatrixLine_PT.Text := MayBeShippedTxt;
                        AvailMatrixLine_PT.Insert();

                        NextDate_L := CalcDate('<-CM + 1M>', NextDate_L);

                    until NextDate_L >= ToDate_L;
                end;
            until AvailMatrixLineTemp_LTT.Next() = 0;
        end else begin
            AvailMatrixLine_PT.Reset();
            AvailMatrixLine_PT.SetRange("Line Type", AvailMatrixLine_PT."Line Type"::Order);
            AvailMatrixLine_PT.FindFirst();

            AvailMatrixLineTemp_LTT.Init();
            AvailMatrixLineTemp_LTT.TransferFields(AvailMatrixLine_PT);
            AvailMatrixLineTemp_LTT.Insert();

            NextLineNo_L := AvailMatrixLineTemp_LTT."Line No." + 1000;

            ToDate_L := CalcDate('<+6M>', AvailMatrixLineTemp_LTT.Date);

            MinDate_L := CalcDate('<-CM + 2M>', AvailMatrixLineTemp_LTT.Date);
            if ToDate_L > MinDate_L then begin
                NextDate_L := CalcDate('<-CM + 1M>', AvailMatrixLineTemp_LTT.Date);
                repeat
                    AvailMatrixLine_PT.Init();
                    AvailMatrixLine_PT."Source Type" := AvailMatrixLineTemp_LTT."Source Type";
                    AvailMatrixLine_PT."Source Document Type" := AvailMatrixLineTemp_LTT."Source Document Type";
                    AvailMatrixLine_PT."Source Document No." := AvailMatrixLineTemp_LTT."Source Document No.";
                    AvailMatrixLine_PT."Item No." := AvailMatrixLineTemp_LTT."Item No.";
                    AvailMatrixLine_PT."Size Run" := AvailMatrixLineTemp_LTT."Size Run";
                    AvailMatrixLine_PT.Colour := AvailMatrixLineTemp_LTT.Colour;
                    AvailMatrixLine_PT."Line Type" := AvailMatrixLine_PT."Line Type"::"To ship";

                    AvailMatrixLine_PT.Date := NextDate_L;
                    AvailMatrixLine_PT."Start Date" := NextDate_L;
                    AvailMatrixLine_PT."End Date" := CalcDate('<CM>', NextDate_L);
                    AvailMatrixLine_PT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 1000;
                    AvailMatrixLine_PT."Additional Date Line" := true;
                    AvailMatrixLine_PT.Text := MayBeShippedTxt;

                    Item_LT.Get(AvailMatrixLine_PT."Item No.");
                    AvailMatrixLine_PT.Description := Item_LT.Description;

                    ColoursAssigned_LT.Get(AvailMatrixLine_PT."Item No.", AvailMatrixLine_PT.Colour);
                    AvailMatrixLine_PT."Description 2" := ColoursAssigned_LT."Colour Description";
                    AvailMatrixLine_PT.Insert();

                    NextDate_L := CalcDate('<-CM + 1M>', NextDate_L);

                until NextDate_L >= ToDate_L;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateSpacer(var AvailMatrixLineWrite_PT: Record "Availability Matrix Line"; AvailMatrixLine_PT: Record "Availability Matrix Line"; var NextLineNo_P: Integer)
    begin
        AvailMatrixLineWrite_PT.Init();
        AvailMatrixLineWrite_PT."Source Type" := AvailMatrixLine_PT."Source Type";
        AvailMatrixLineWrite_PT."Source Document Type" := AvailMatrixLine_PT."Source Document Type";
        AvailMatrixLineWrite_PT."Source Document No." := AvailMatrixLine_PT."Source Document No.";
        AvailMatrixLineWrite_PT."Item No." := AvailMatrixLine_PT."Item No.";
        AvailMatrixLineWrite_PT."Size Run" := AvailMatrixLine_PT."Size Run";
        AvailMatrixLineWrite_PT.Colour := AvailMatrixLine_PT.Colour;
        AvailMatrixLineWrite_PT."Line Type" := AvailMatrixLineWrite_PT."Line Type"::Spacer;

        AvailMatrixLineWrite_PT."Line No." := NextLineNo_P;
        NextLineNo_P := NextLineNo_P + 1;
        AvailMatrixLineWrite_PT."Additional Date Line" := true;
        AvailMatrixLineWrite_PT.Insert();
    end;

    local procedure Field1_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field2_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field3_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field4_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field5_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field6_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field7_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field8_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field9_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field10_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field11_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field12_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field13_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field14_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field15_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field16_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field17_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field18_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field19_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field20_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field21_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field22_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field23_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field24_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field25_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field26_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field27_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field28_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field29_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field30_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field31_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field32_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field33_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field34_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field35_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field36_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field37_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field38_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field39_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure Field40_OnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure TotalQuantityOnFormat(Text: Text[1024])
    begin
        if "Line Type" = "Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(Text);
    end;

    local procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        // BEDAV USC 08.02.2013
        if SizeCaptions_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(SizeCaptions_G[FieldNo_P]);
    end;

    local procedure GetDataCaptionExpr(): Text
    begin
        exit("Size Run" + ' ' + Colour);
    end;
}

