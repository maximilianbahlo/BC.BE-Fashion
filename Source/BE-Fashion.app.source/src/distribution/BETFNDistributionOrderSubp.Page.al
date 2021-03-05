/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079294 "BET FN Distribution Order Subp"
{
    // BEDAV DAN #790 12.12.2016 Optimierung Modul
    // beterna DAN #909 09.05.17 Editierbarkeit Verteilmenge

    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Distribution Line Sale";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                FreezeColumn = "Size Run";
                ShowCaption = false;
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Editable = false;
                    Visible = false;
                }
                field("Attached to"; Rec."Attached to")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No. where this line is attached to.';
                    Editable = false;
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Order Created"; Rec."Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Created.';
                    Editable = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                    Editable = OrderNoEditable_G;
                }
                field(Lot; Rec.Lot)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot.';
                    Editable = LotEditable_G;
                    Visible = LotVisible_G;
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = LotEditable_G;
                    Visible = LotVisible_G;

                    trigger OnValidate()
                    begin
                        LotQuantityOnAfterValidate();
                    end;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = GetCaptionClassValue(1);
                    Editable = Field1Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field1Visible_G;
                    Width = 8;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = GetCaptionClassValue(2);
                    Editable = Field2Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field2Visible_G;
                    Width = 8;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = GetCaptionClassValue(3);
                    Editable = Field3Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field3Visible_G;
                    Width = 8;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = GetCaptionClassValue(4);
                    Editable = Field4Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field4Visible_G;
                    Width = 8;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = GetCaptionClassValue(5);
                    Editable = Field5Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field5Visible_G;
                    Width = 8;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = GetCaptionClassValue(6);
                    Editable = Field6Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field6Visible_G;
                    Width = 8;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = GetCaptionClassValue(7);
                    Editable = Field7Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field7Visible_G;
                    Width = 8;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = GetCaptionClassValue(8);
                    Editable = Field8Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field8Visible_G;
                    Width = 8;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = GetCaptionClassValue(9);
                    Editable = Field9Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field9Visible_G;
                    Width = 8;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = GetCaptionClassValue(10);
                    Editable = Field10Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field10Visible_G;
                    Width = 8;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = GetCaptionClassValue(11);
                    Editable = Field11Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field11Visible_G;
                    Width = 8;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = GetCaptionClassValue(12);
                    Editable = Field12Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field12Visible_G;
                    Width = 8;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = GetCaptionClassValue(13);
                    Editable = Field13Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field13Visible_G;
                    Width = 8;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = GetCaptionClassValue(14);
                    Editable = Field14Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field14Visible_G;
                    Width = 8;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = GetCaptionClassValue(15);
                    Editable = Field15Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field15Visible_G;
                    Width = 8;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = GetCaptionClassValue(16);
                    Editable = Field16Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field16Visible_G;
                    Width = 8;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = GetCaptionClassValue(17);
                    Editable = Field17Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field17Visible_G;
                    Width = 8;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = GetCaptionClassValue(18);
                    Editable = Field18Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field18Visible_G;
                    Width = 8;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = GetCaptionClassValue(19);
                    Editable = Field19Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field19Visible_G;
                    Width = 8;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = GetCaptionClassValue(20);
                    Editable = Field20Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field20Visible_G;
                    Width = 8;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = GetCaptionClassValue(21);
                    Editable = Field21Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field21Visible_G;
                    Width = 8;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = GetCaptionClassValue(22);
                    Editable = Field22Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field22Visible_G;
                    Width = 8;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = GetCaptionClassValue(23);
                    Editable = Field23Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field23Visible_G;
                    Width = 8;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = GetCaptionClassValue(24);
                    Editable = Field24Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field24Visible_G;
                    Width = 8;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = GetCaptionClassValue(25);
                    Editable = Field25Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field25Visible_G;
                    Width = 8;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = GetCaptionClassValue(26);
                    Editable = Field26Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field26Visible_G;
                    Width = 8;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = GetCaptionClassValue(27);
                    Editable = Field27Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field27Visible_G;
                    Width = 8;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = GetCaptionClassValue(28);
                    Editable = Field28Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field28Visible_G;
                    Width = 8;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = GetCaptionClassValue(29);
                    Editable = Field29Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field29Visible_G;
                    Width = 8;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = GetCaptionClassValue(30);
                    Editable = Field30Editable_G;
                    Style = Strong;
                    StyleExpr = FieldEmphasize_G;
                    Visible = Field30Visible_G;
                    Width = 8;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        // BEDAV DAN #790 ..
        IsQuantityLineType_G := (Rec."Line Type" = Rec."Line Type"::Distribute) or (Rec."Line Type" = Rec."Line Type"::Branch);

        if xAttachedTo_G <> Rec."Attached to" then
            UpdateSizeCaption();
        // ..BEDAV DAN #790
    end;

    trigger OnAfterGetRecord()
    begin
        // BEDAV DAN #790 ..
        Rec.SetCurrentKey("Distribution No.", Rec."Line No.");  //wg. automatischer Spaltensortierung
        if not VisibilityProcessed_G then
            DisplaySizes();
        if xAttachedTo_G = 0 then
            UpdateSizeCaption();

        GetDistributionRecRef();
        SetFieldsEditable();
        FieldEmphasize_G := Rec."Line Type" in [Rec."Line Type"::Inventory, Rec."Line Type"::Rest];
        IsQuantityLineType_G := (Rec."Line Type" = Rec."Line Type"::Distribute) or (Rec."Line Type" = Rec."Line Type"::Branch);
        // ..BEDAV DAN #790
    end;

    trigger OnInit()
    begin
        LotVisible_G := false;
        LotEditable_G := false;
    end;

    var
        DistributionLine_GRR: RecordRef;
        Name_G: array[30] of Text[30];
        xAttachedTo_G: Integer;
        LotEditable_G: Boolean;
        [InDataSet]
        LotVisible_G: Boolean;
        OrderNoEditable_G: Boolean;
        IsQuantityLineType_G: Boolean;
        VisibilityProcessed_G: Boolean;
        [InDataSet]
        FieldEmphasize_G: Boolean;
        [InDataSet]
        Field1Editable_G: Boolean;
        [InDataSet]
        Field2Editable_G: Boolean;
        [InDataSet]
        Field3Editable_G: Boolean;
        [InDataSet]
        Field4Editable_G: Boolean;
        [InDataSet]
        Field5Editable_G: Boolean;
        [InDataSet]
        Field6Editable_G: Boolean;
        [InDataSet]
        Field7Editable_G: Boolean;
        [InDataSet]
        Field8Editable_G: Boolean;
        [InDataSet]
        Field9Editable_G: Boolean;
        [InDataSet]
        Field10Editable_G: Boolean;
        [InDataSet]
        Field11Editable_G: Boolean;
        [InDataSet]
        Field12Editable_G: Boolean;
        [InDataSet]
        Field13Editable_G: Boolean;
        [InDataSet]
        Field14Editable_G: Boolean;
        [InDataSet]
        Field15Editable_G: Boolean;
        [InDataSet]
        Field16Editable_G: Boolean;
        [InDataSet]
        Field17Editable_G: Boolean;
        [InDataSet]
        Field18Editable_G: Boolean;
        [InDataSet]
        Field19Editable_G: Boolean;
        [InDataSet]
        Field20Editable_G: Boolean;
        [InDataSet]
        Field21Editable_G: Boolean;
        [InDataSet]
        Field22Editable_G: Boolean;
        [InDataSet]
        Field23Editable_G: Boolean;
        [InDataSet]
        Field24Editable_G: Boolean;
        [InDataSet]
        Field25Editable_G: Boolean;
        [InDataSet]
        Field26Editable_G: Boolean;
        [InDataSet]
        Field27Editable_G: Boolean;
        [InDataSet]
        Field28Editable_G: Boolean;
        [InDataSet]
        Field29Editable_G: Boolean;
        [InDataSet]
        Field30Editable_G: Boolean;
        Field1Visible_G: Boolean;
        [InDataSet]
        Field2Visible_G: Boolean;
        [InDataSet]
        Field3Visible_G: Boolean;
        [InDataSet]
        Field4Visible_G: Boolean;
        [InDataSet]
        Field5Visible_G: Boolean;
        [InDataSet]
        Field6Visible_G: Boolean;
        [InDataSet]
        Field7Visible_G: Boolean;
        [InDataSet]
        Field8Visible_G: Boolean;
        [InDataSet]
        Field9Visible_G: Boolean;
        [InDataSet]
        Field10Visible_G: Boolean;
        [InDataSet]
        Field11Visible_G: Boolean;
        [InDataSet]
        Field12Visible_G: Boolean;
        [InDataSet]
        Field13Visible_G: Boolean;
        [InDataSet]
        Field14Visible_G: Boolean;
        [InDataSet]
        Field15Visible_G: Boolean;
        [InDataSet]
        Field16Visible_G: Boolean;
        [InDataSet]
        Field17Visible_G: Boolean;
        [InDataSet]
        Field18Visible_G: Boolean;
        [InDataSet]
        Field19Visible_G: Boolean;
        [InDataSet]
        Field20Visible_G: Boolean;
        [InDataSet]
        Field21Visible_G: Boolean;
        [InDataSet]
        Field22Visible_G: Boolean;
        [InDataSet]
        Field23Visible_G: Boolean;
        [InDataSet]
        Field24Visible_G: Boolean;
        [InDataSet]
        Field25Visible_G: Boolean;
        [InDataSet]
        Field26Visible_G: Boolean;
        [InDataSet]
        Field27Visible_G: Boolean;
        [InDataSet]
        Field28Visible_G: Boolean;
        [InDataSet]
        Field29Visible_G: Boolean;
        [InDataSet]
        Field30Visible_G: Boolean;

    [Scope('OnPrem')]
    procedure SetFieldsEditable()
    var
        Editable_L: Boolean;
    begin
        if (Rec."Line Type" in [Rec."Line Type"::Distribute, Rec."Line Type"::Branch, Rec."Line Type"::Hold, Rec."Line Type"::Proposal]) and (not Rec."Order Created") then
            Editable_L := true
        else
            Editable_L := false;

        // BEDAV DAN #790 ..
        Field1Editable_G := CheckFieldEditable(Rec.FieldNo("Field 1")) and Editable_L;
        Field2Editable_G := CheckFieldEditable(Rec.FieldNo("Field 2")) and Editable_L;
        Field3Editable_G := CheckFieldEditable(Rec.FieldNo("Field 3")) and Editable_L;
        Field4Editable_G := CheckFieldEditable(Rec.FieldNo("Field 4")) and Editable_L;
        Field5Editable_G := CheckFieldEditable(Rec.FieldNo("Field 5")) and Editable_L;
        Field6Editable_G := CheckFieldEditable(Rec.FieldNo("Field 6")) and Editable_L;
        Field7Editable_G := CheckFieldEditable(Rec.FieldNo("Field 7")) and Editable_L;
        Field8Editable_G := CheckFieldEditable(Rec.FieldNo("Field 8")) and Editable_L;
        Field9Editable_G := CheckFieldEditable(Rec.FieldNo("Field 9")) and Editable_L;
        Field10Editable_G := CheckFieldEditable(Rec.FieldNo("Field 10")) and Editable_L;
        Field11Editable_G := CheckFieldEditable(Rec.FieldNo("Field 11")) and Editable_L;
        Field12Editable_G := CheckFieldEditable(Rec.FieldNo("Field 12")) and Editable_L;
        Field13Editable_G := CheckFieldEditable(Rec.FieldNo("Field 13")) and Editable_L;
        Field14Editable_G := CheckFieldEditable(Rec.FieldNo("Field 14")) and Editable_L;
        Field15Editable_G := CheckFieldEditable(Rec.FieldNo("Field 15")) and Editable_L;
        Field16Editable_G := CheckFieldEditable(Rec.FieldNo("Field 16")) and Editable_L;
        Field17Editable_G := CheckFieldEditable(Rec.FieldNo("Field 17")) and Editable_L;
        Field18Editable_G := CheckFieldEditable(Rec.FieldNo("Field 18")) and Editable_L;
        Field19Editable_G := CheckFieldEditable(Rec.FieldNo("Field 19")) and Editable_L;
        Field20Editable_G := CheckFieldEditable(Rec.FieldNo("Field 20")) and Editable_L;
        Field21Editable_G := CheckFieldEditable(Rec.FieldNo("Field 21")) and Editable_L;
        Field22Editable_G := CheckFieldEditable(Rec.FieldNo("Field 22")) and Editable_L;
        Field23Editable_G := CheckFieldEditable(Rec.FieldNo("Field 23")) and Editable_L;
        Field24Editable_G := CheckFieldEditable(Rec.FieldNo("Field 24")) and Editable_L;
        Field25Editable_G := CheckFieldEditable(Rec.FieldNo("Field 25")) and Editable_L;
        Field26Editable_G := CheckFieldEditable(Rec.FieldNo("Field 26")) and Editable_L;
        Field27Editable_G := CheckFieldEditable(Rec.FieldNo("Field 27")) and Editable_L;
        Field28Editable_G := CheckFieldEditable(Rec.FieldNo("Field 28")) and Editable_L;
        Field29Editable_G := CheckFieldEditable(Rec.FieldNo("Field 29")) and Editable_L;
        Field30Editable_G := CheckFieldEditable(Rec.FieldNo("Field 30")) and Editable_L;
        // ..BEDAV DAN #790
    end;

    [Scope('OnPrem')]
    procedure UpdateLot(LP_Anzeige: Boolean)
    begin
        LotVisible_G := LP_Anzeige;
        LotEditable_G := LP_Anzeige;
        CurrPage.Update(false);
    end;

    local procedure LotQuantityOnAfterValidate()
    begin
        CurrPage.Update(false);
    end;

    local procedure FieldOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(FieldNo_P: Integer): Text
    begin
        // BEDAV USC 11.02.13..
        if Name_G[FieldNo_P] = '' then
            exit(' ')
        else
            exit(Name_G[FieldNo_P]);
    end;

    local procedure CheckFieldEditable(FieldNo_P: Integer): Boolean
    var
        Value_L: Code[10];
        Qty_L: Decimal;
    begin
        if Rec."Attached to" = 0 then
            exit(false);

        Value_L := Format(DistributionLine_GRR.Field(FieldNo_P));

        // beterna DAN 09.05.17..
        // IF Value_L = '' then begin
        //  exit(false);
        if Value_L = '' then begin
            if Rec."Line Type" = Rec."Line Type"::Distribute then
                exit(CheckInventoryRecRef(FieldNo_P))
            else
                exit(false);
        end;
        // ..beterna DAN 09.05.17

        if Evaluate(Qty_L, Value_L) and (Qty_L > 0) then
            exit(true);
    end;

    local procedure GetDistributionRecRef()
    var
        DistributionLineSale_LT: Record "BET FN Distribution Line Sale";
    begin
        if Rec."Attached to" <> 0 then begin
            DistributionLineSale_LT.Reset();
            DistributionLineSale_LT.SetCurrentKey("Distribution No.", "Line Type", "Item No.", Colour, "Size Run", "Branch No.");
            DistributionLineSale_LT.SetRange("Distribution No.", Rec."Distribution No.");
            DistributionLineSale_LT.SetRange("Attached to", Rec."Attached to");
            DistributionLineSale_LT.SetRange("Line Type", DistributionLineSale_LT."Line Type"::Distribute);
            DistributionLineSale_LT.FindFirst();
            DistributionLine_GRR.GetTable(DistributionLineSale_LT);
        end;
    end;

    [Scope('OnPrem')]
    procedure DisplaySizes()
    var
        IntegerBuffer_L: Integer;
    begin
        //BEDAV DAN #790 erstellt
        IntegerBuffer_L := GetMaxSizeRange();

        //QuantityTotalVisible_G := IntegerBuffer_L > 1;
        Field1Visible_G := IntegerBuffer_L > 0;
        Field2Visible_G := IntegerBuffer_L > 1;
        Field3Visible_G := IntegerBuffer_L > 2;
        Field4Visible_G := IntegerBuffer_L > 3;
        Field5Visible_G := IntegerBuffer_L > 4;
        Field6Visible_G := IntegerBuffer_L > 5;
        Field7Visible_G := IntegerBuffer_L > 6;
        Field8Visible_G := IntegerBuffer_L > 7;
        Field9Visible_G := IntegerBuffer_L > 8;
        Field10Visible_G := IntegerBuffer_L > 9;
        Field11Visible_G := IntegerBuffer_L > 10;
        Field12Visible_G := IntegerBuffer_L > 11;
        Field13Visible_G := IntegerBuffer_L > 12;
        Field14Visible_G := IntegerBuffer_L > 13;
        Field15Visible_G := IntegerBuffer_L > 14;
        Field16Visible_G := IntegerBuffer_L > 15;
        Field17Visible_G := IntegerBuffer_L > 16;
        Field18Visible_G := IntegerBuffer_L > 17;
        Field19Visible_G := IntegerBuffer_L > 18;
        Field20Visible_G := IntegerBuffer_L > 19;
        Field21Visible_G := IntegerBuffer_L > 20;
        Field22Visible_G := IntegerBuffer_L > 21;
        Field23Visible_G := IntegerBuffer_L > 22;
        Field24Visible_G := IntegerBuffer_L > 23;
        Field25Visible_G := IntegerBuffer_L > 24;
        Field26Visible_G := IntegerBuffer_L > 25;
        Field27Visible_G := IntegerBuffer_L > 26;
        Field28Visible_G := IntegerBuffer_L > 27;
        Field29Visible_G := IntegerBuffer_L > 28;
        Field30Visible_G := IntegerBuffer_L > 29;

        VisibilityProcessed_G := true;
    end;

    local procedure GetMaxSizeRange() Max_R: Integer
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        IntegerBuffer_L: Integer;
    begin
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", Rec."Item No.");
        if SizeRunsAssigned_LT.FindSet(false, false) then begin
            repeat
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                IntegerBuffer_L := SizesAssigned_LT.Count();
                if IntegerBuffer_L > Max_R then
                    Max_R := IntegerBuffer_L;
            until SizeRunsAssigned_LT.Next() = 0;
        end;
    end;

    local procedure UpdateSizeCaption()
    var
        DistributionLine_LT: Record "BET FN Distribution Line Sale";
        DistributionLine2_LT: Record "BET FN Distribution Line Sale";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
    begin
        xAttachedTo_G := Rec."Attached to";
        Clear(DistributionLine_LT);
        DistributionLine_LT.SetRange("Distribution No.", Rec."Distribution No.");
        DistributionLine_LT.SetRange("Line Type", DistributionLine_LT."Line Type"::"Size Run");
        if Rec."Attached to" <> 0 then
            DistributionLine_LT.SetRange("Attached to", Rec."Attached to")
        else begin
            Clear(DistributionLine2_LT);
            DistributionLine2_LT.SetRange("Distribution No.", Rec."Distribution No.");
            DistributionLine2_LT.SetFilter("Attached to", '<>%1', 0);
            DistributionLine2_LT.SetFilter("Line No.", '>%1', Rec."Line No.");
            if DistributionLine2_LT.FindFirst() then
                DistributionLine_LT.SetRange("Attached to", DistributionLine2_LT."Attached to")
        end;
        Clear(RecRef_LTR);
        RecRef_LTR.Open(Database::"BET FN Distribution Line Sale");
        RecRef_LTR.GetTable(DistributionLine_LT);
        if RecRef_LTR.Find('-') then
            for i_L := 200 to 229 do begin
                FieldRef_L := RecRef_LTR.Field(i_L);
                Name_G[i_L - 199] := Format(FieldRef_L.Value());
            end;
        RecRef_LTR.Close();
    end;

    local procedure CheckInventoryRecRef(FieldNo_L: Integer): Boolean
    var
        DistributionLineSale_LT: Record "BET FN Distribution Line Sale";
        DistributionLine_LRR: RecordRef;
    begin
        // beterna DAN 09.05.17
        if Rec."Attached to" <> 0 then begin
            DistributionLineSale_LT.Reset();
            DistributionLineSale_LT.SetCurrentKey("Distribution No.", "Line Type", "Item No.", Colour, "Size Run", "Branch No.");
            DistributionLineSale_LT.SetRange("Distribution No.", Rec."Distribution No.");
            DistributionLineSale_LT.SetRange("Attached to", Rec."Attached to");
            DistributionLineSale_LT.SetRange("Line Type", DistributionLineSale_LT."Line Type"::Inventory);
            DistributionLineSale_LT.FindFirst();
            DistributionLine_LRR.GetTable(DistributionLineSale_LT);
            exit(Format(DistributionLine_LRR.Field(FieldNo_L)) <> '');
        end;
    end;
}

