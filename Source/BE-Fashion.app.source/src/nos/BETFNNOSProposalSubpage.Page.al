/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079375 "BET FN NOS Proposal Subpage"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    InsertAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "BET FN NOS Proposal Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Pos."; Rec."Pos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pos.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        PosOnAfterValidate();
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Caption = 'Item No.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Editable = false;
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    Editable = "Field 1Editable";
                    Style = Strong;
                    StyleExpr = "Field 1Emphasize";
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    Editable = "Field 2Editable";
                    Style = Strong;
                    StyleExpr = "Field 2Emphasize";
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    Editable = "Field 3Editable";
                    Style = Strong;
                    StyleExpr = "Field 3Emphasize";
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    Editable = "Field 4Editable";
                    Style = Strong;
                    StyleExpr = "Field 4Emphasize";
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    Editable = "Field 5Editable";
                    Style = Strong;
                    StyleExpr = "Field 5Emphasize";
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    Editable = "Field 6Editable";
                    Style = Strong;
                    StyleExpr = "Field 6Emphasize";
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    Editable = "Field 7Editable";
                    Style = Strong;
                    StyleExpr = "Field 7Emphasize";
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    Editable = "Field 8Editable";
                    Style = Strong;
                    StyleExpr = "Field 8Emphasize";
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    Editable = "Field 9Editable";
                    Style = Strong;
                    StyleExpr = "Field 9Emphasize";
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    Editable = "Field 10Editable";
                    Style = Strong;
                    StyleExpr = "Field 10Emphasize";
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    Editable = "Field 11Editable";
                    Style = Strong;
                    StyleExpr = "Field 11Emphasize";
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    Editable = "Field 12Editable";
                    Style = Strong;
                    StyleExpr = "Field 12Emphasize";
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    Editable = "Field 13Editable";
                    Style = Strong;
                    StyleExpr = "Field 13Emphasize";
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    Editable = "Field 14Editable";
                    Style = Strong;
                    StyleExpr = "Field 14Emphasize";
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    Editable = "Field 15Editable";
                    Style = Strong;
                    StyleExpr = "Field 15Emphasize";
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    Editable = "Field 16Editable";
                    Style = Strong;
                    StyleExpr = "Field 16Emphasize";
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    Editable = "Field 17Editable";
                    Style = Strong;
                    StyleExpr = "Field 17Emphasize";
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    Editable = "Field 18Editable";
                    Style = Strong;
                    StyleExpr = "Field 18Emphasize";
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    Editable = "Field 19Editable";
                    Style = Strong;
                    StyleExpr = "Field 19Emphasize";
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    Editable = "Field 20Editable";
                    Style = Strong;
                    StyleExpr = "Field 20Emphasize";
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price.';
                }
                field("Unit Cost Amount"; Rec."Unit Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost Amount.';
                }
                field("Whole Sales Amount"; Rec."Whole Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whole Sales Amount.';
                }
                field("Gross Sales Amount"; Rec."Gross Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Amount.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Item_GT := '';
        if Rec."Line Type" = Rec."Line Type"::Size then
            Item_GT := Rec."Item No.";

        // if IsServiceTier then
        SetFieldsEditable();
        Field1OnFormat();
        Field2OnFormat();
        Field3OnFormat();
        Field4OnFormat();
        Field5OnFormat();
        Field6OnFormat();
        Field7OnFormat();
        Field8OnFormat();
        Field9OnFormat();
        Field10OnFormat();
        Field11OnFormat();
        Field12OnFormat();
        Field13OnFormat();
        Field14OnFormat();
        Field15OnFormat();
        Field16OnFormat();
        Field17OnFormat();
        Field18OnFormat();
        Field19OnFormat();
        Field20OnFormat();
    end;

    trigger OnInit()
    begin
        "Field 20Editable" := true;
        "Field 19Editable" := true;
        "Field 18Editable" := true;
        "Field 17Editable" := true;
        "Field 16Editable" := true;
        "Field 15Editable" := true;
        "Field 14Editable" := true;
        "Field 13Editable" := true;
        "Field 12Editable" := true;
        "Field 11Editable" := true;
        "Field 10Editable" := true;
        "Field 9Editable" := true;
        "Field 8Editable" := true;
        "Field 7Editable" := true;
        "Field 6Editable" := true;
        "Field 5Editable" := true;
        "Field 4Editable" := true;
        "Field 3Editable" := true;
        "Field 2Editable" := true;
        "Field 1Editable" := true;
    end;

    var
        Item_GT: Code[20];
        [InDataSet]
        "Field 1Emphasize": Boolean;
        [InDataSet]
        "Field 2Emphasize": Boolean;
        [InDataSet]
        "Field 3Emphasize": Boolean;
        [InDataSet]
        "Field 4Emphasize": Boolean;
        [InDataSet]
        "Field 5Emphasize": Boolean;
        [InDataSet]
        "Field 6Emphasize": Boolean;
        [InDataSet]
        "Field 7Emphasize": Boolean;
        [InDataSet]
        "Field 8Emphasize": Boolean;
        [InDataSet]
        "Field 9Emphasize": Boolean;
        [InDataSet]
        "Field 10Emphasize": Boolean;
        [InDataSet]
        "Field 11Emphasize": Boolean;
        [InDataSet]
        "Field 12Emphasize": Boolean;
        [InDataSet]
        "Field 13Emphasize": Boolean;
        [InDataSet]
        "Field 14Emphasize": Boolean;
        [InDataSet]
        "Field 15Emphasize": Boolean;
        [InDataSet]
        "Field 16Emphasize": Boolean;
        [InDataSet]
        "Field 17Emphasize": Boolean;
        [InDataSet]
        "Field 18Emphasize": Boolean;
        [InDataSet]
        "Field 19Emphasize": Boolean;
        [InDataSet]
        "Field 20Emphasize": Boolean;
        [InDataSet]
        "Field 1Editable": Boolean;
        [InDataSet]
        "Field 2Editable": Boolean;
        [InDataSet]
        "Field 3Editable": Boolean;
        [InDataSet]
        "Field 4Editable": Boolean;
        [InDataSet]
        "Field 5Editable": Boolean;
        [InDataSet]
        "Field 6Editable": Boolean;
        [InDataSet]
        "Field 7Editable": Boolean;
        [InDataSet]
        "Field 8Editable": Boolean;
        [InDataSet]
        "Field 9Editable": Boolean;
        [InDataSet]
        "Field 10Editable": Boolean;
        [InDataSet]
        "Field 11Editable": Boolean;
        [InDataSet]
        "Field 12Editable": Boolean;
        [InDataSet]
        "Field 13Editable": Boolean;
        [InDataSet]
        "Field 14Editable": Boolean;
        [InDataSet]
        "Field 15Editable": Boolean;
        [InDataSet]
        "Field 16Editable": Boolean;
        [InDataSet]
        "Field 17Editable": Boolean;
        [InDataSet]
        "Field 18Editable": Boolean;
        [InDataSet]
        "Field 19Editable": Boolean;
        [InDataSet]
        "Field 20Editable": Boolean;

    [Scope('OnPrem')]
    procedure CheckVariantExists(LotLine_PT: Record "BET FN NOS Proposal Line"; FieldNo_P: Integer) ItemVarFound: Boolean
    var
        ItemVar_LT: Record "Item Variant";
        LotSizeLine_LT: Record "BET FN NOS Proposal Line";
        LotSizeLineRef_LTR: RecordRef;
        LotSizeLineFieldRef_L: FieldRef;
        SizeCode_L: Code[10];
    begin
        ItemVarFound := false;
        if LotLine_PT."Line Type" = LotLine_PT."Line Type"::Quantity then begin
            LotSizeLine_LT.SetRange("Document No.", LotLine_PT."Document No.");
            LotSizeLine_LT.SetRange("Item No.", LotLine_PT."Item No.");
            LotSizeLine_LT.SetRange("Size Run", LotLine_PT."Size Run");
            LotSizeLine_LT.SetRange("Line Type", LotSizeLine_LT."Line Type"::Size);
            LotSizeLine_LT.SetFilter("Line No.", '<%1', LotLine_PT."Line No.");
            if LotSizeLine_LT.Find('+') then begin
                LotSizeLineRef_LTR.GetTable(LotSizeLine_LT);
                LotSizeLineFieldRef_L := LotSizeLineRef_LTR.Field(FieldNo_P);
                SizeCode_L := Format(LotSizeLineFieldRef_L.Value());
                ItemVar_LT.SetRange("Item No.", LotLine_PT."Item No.");
                ItemVar_LT.SetRange("BET FN Size Run", LotLine_PT."Size Run");
                ItemVar_LT.SetRange("BET FN Colour", LotLine_PT.Colour);
                ItemVar_LT.SetRange("BET FN Size", SizeCode_L);
                if not ItemVar_LT.IsEmpty() then
                    ItemVarFound := true
            end;
        end;
    end;

    local procedure SetFieldsEditable()
    var
        Editable_L: Boolean;
    begin
        if Rec."Line Type" <> Rec."Line Type"::Quantity then begin
            Editable_L := false;
            "Field 1Editable" := Editable_L;
            "Field 2Editable" := Editable_L;
            "Field 3Editable" := Editable_L;
            "Field 4Editable" := Editable_L;
            "Field 5Editable" := Editable_L;
            "Field 6Editable" := Editable_L;
            "Field 7Editable" := Editable_L;
            "Field 8Editable" := Editable_L;
            "Field 9Editable" := Editable_L;
            "Field 10Editable" := Editable_L;
            "Field 11Editable" := Editable_L;
            "Field 12Editable" := Editable_L;
            "Field 13Editable" := Editable_L;
            "Field 14Editable" := Editable_L;
            "Field 15Editable" := Editable_L;
            "Field 16Editable" := Editable_L;
            "Field 17Editable" := Editable_L;
            "Field 18Editable" := Editable_L;
            "Field 19Editable" := Editable_L;
            "Field 20Editable" := Editable_L;
        end else begin
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 1"));
            "Field 1Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 2"));
            "Field 2Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 3"));
            "Field 3Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 4"));
            "Field 4Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 5"));
            "Field 5Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 6"));
            "Field 6Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 7"));
            "Field 7Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 8"));
            "Field 8Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 9"));
            "Field 9Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 10"));
            "Field 10Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 11"));
            "Field 11Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 12"));
            "Field 12Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 13"));
            "Field 13Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 14"));
            "Field 14Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 15"));
            "Field 15Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 16"));
            "Field 16Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 17"));
            "Field 17Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 18"));
            "Field 18Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 19"));
            "Field 19Editable" := Editable_L;
            Editable_L := CheckVariantExists(Rec, Rec.FieldNo("Field 20"));
            "Field 20Editable" := Editable_L;
        end;
    end;

    local procedure PosOnAfterValidate()
    begin
        CurrPage.SaveRecord();
    end;

    local procedure Field1OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 1Emphasize" := true;
    end;

    local procedure Field2OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 2Emphasize" := true;
    end;

    local procedure Field3OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 3Emphasize" := true;
    end;

    local procedure Field4OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 4Emphasize" := true;
    end;

    local procedure Field5OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 5Emphasize" := true;
    end;

    local procedure Field6OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 6Emphasize" := true;
    end;

    local procedure Field7OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 7Emphasize" := true;
    end;

    local procedure Field8OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 8Emphasize" := true;
    end;

    local procedure Field9OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 9Emphasize" := true;
    end;

    local procedure Field10OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 10Emphasize" := true;
    end;

    local procedure Field11OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 11Emphasize" := true;
    end;

    local procedure Field12OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 12Emphasize" := true;
    end;

    local procedure Field13OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 13Emphasize" := true;
    end;

    local procedure Field14OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 14Emphasize" := true;
    end;

    local procedure Field15OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 15Emphasize" := true;
    end;

    local procedure Field16OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 16Emphasize" := true;
    end;

    local procedure Field17OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 17Emphasize" := true;
    end;

    local procedure Field18OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 18Emphasize" := true;
    end;

    local procedure Field19OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 19Emphasize" := true;
    end;

    local procedure Field20OnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Size then
            "Field 20Emphasize" := true;
    end;
}

