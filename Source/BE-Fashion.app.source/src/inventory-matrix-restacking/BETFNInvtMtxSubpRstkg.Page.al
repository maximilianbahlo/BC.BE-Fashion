/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
page 5407803 "BET FN Invt Mtx Subp Rstkg"
{
    Caption = 'Inventory MatrixSub Restacking';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Inventory Matrix Rstkg";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            field("Status Text"; StatusText_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Status.';
                Caption = 'Status';
                Style = StrongAccent;
                StyleExpr = StatusTextStyle_G;
            }
            repeater(Group)
            {
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    StyleExpr = MasterDataStyle_G;
                }
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    StyleExpr = MasterDataStyle_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    StyleExpr = MasterDataStyle_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    StyleExpr = MasterDataStyle_G;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    StyleExpr = TotalTextStyle_G;

                    trigger OnAssistEdit()
                    begin
                        RestackWholeLine();
                    end;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = SizeCaption_G[1];
                    Editable = false;
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field1Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 1", Rec."Field 1");
                    end;
                }
                field(RestackingText1; Rec."Restack. Quantity Receive F1" - Rec."Restack. Quantity Deliver F1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value1.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[1];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle1_G;
                    Visible = Field1Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 1");
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = SizeCaption_G[2];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field2Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 2", Rec."Field 2");
                    end;
                }
                field(RestackingText2; Rec."Restack. Quantity Receive F2" - Rec."Restack. Quantity Deliver F2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value2.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[2];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle2_G;
                    Visible = Field2Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 2");
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = SizeCaption_G[3];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field3Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 3", Rec."Field 3");
                    end;
                }
                field(RestackingText3; Rec."Restack. Quantity Receive F3" - Rec."Restack. Quantity Deliver F3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value3.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[3];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle3_G;
                    Visible = Field3Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 3");
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = SizeCaption_G[4];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field4Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 4", Rec."Field 4");
                    end;
                }
                field(RestackingText4; Rec."Restack. Quantity Receive F4" - Rec."Restack. Quantity Deliver F4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value4.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[4];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle4_G;
                    Visible = Field4Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 4");
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = SizeCaption_G[5];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field5Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 5", Rec."Field 5");
                    end;
                }
                field(RestackingText5; Rec."Restack. Quantity Receive F5" - Rec."Restack. Quantity Deliver F5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value5.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[5];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle5_G;
                    Visible = Field5Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 5");
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = SizeCaption_G[6];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field6Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 6", Rec."Field 6");
                    end;
                }
                field(RestackingText6; Rec."Restack. Quantity Receive F6" - Rec."Restack. Quantity Deliver F6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value6.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[6];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle6_G;
                    Visible = Field6Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 6");
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = SizeCaption_G[7];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field7Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 7", Rec."Field 7");
                    end;
                }
                field(RestackingText7; Rec."Restack. Quantity Receive F7" - Rec."Restack. Quantity Deliver F7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value7.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[7];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle7_G;
                    Visible = Field7Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 7");
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = SizeCaption_G[8];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field8Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 8", Rec."Field 8");
                    end;
                }
                field(RestackingText8; Rec."Restack. Quantity Receive F8" - Rec."Restack. Quantity Deliver F8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value8.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[8];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle8_G;
                    Visible = Field8Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 8");
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = SizeCaption_G[9];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field9Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 9", Rec."Field 9");
                    end;
                }
                field(RestackingText9; Rec."Restack. Quantity Receive F9" - Rec."Restack. Quantity Deliver F9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value9.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[9];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle9_G;
                    Visible = Field9Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 9");
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = SizeCaption_G[10];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field10Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 10", Rec."Field 10");
                    end;
                }
                field(RestackingText10; Rec."Restack. Quantity Receive F10" - Rec."Restack. Quantity Deliver F10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value10.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[10];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle10_G;
                    Visible = Field10Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 10");
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = SizeCaption_G[11];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field11Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 11", Rec."Field 11");
                    end;
                }
                field(RestackingText11; Rec."Restack. Quantity Receive F11" - Rec."Restack. Quantity Deliver F11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value11.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[11];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle11_G;
                    Visible = Field11Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 11");
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = SizeCaption_G[12];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field12Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 12", Rec."Field 12");
                    end;
                }
                field(RestackingText12; Rec."Restack. Quantity Receive F12" - Rec."Restack. Quantity Deliver F12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value12.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[12];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle12_G;
                    Visible = Field12Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 12");
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = SizeCaption_G[13];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field13Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 13", Rec."Field 13");
                    end;
                }
                field(RestackingText13; Rec."Restack. Quantity Receive F13" - Rec."Restack. Quantity Deliver F13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value13.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[13];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle13_G;
                    Visible = Field13Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 13");
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = SizeCaption_G[14];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field14Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 14", Rec."Field 14");
                    end;
                }
                field(RestackingText14; Rec."Restack. Quantity Receive F14" - Rec."Restack. Quantity Deliver F14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value14.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[14];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle14_G;
                    Visible = Field14Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 14");
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = SizeCaption_G[15];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field15Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 15", Rec."Field 15");
                    end;
                }
                field(RestackingText15; Rec."Restack. Quantity Receive F15" - Rec."Restack. Quantity Deliver F15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value15.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[15];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle15_G;
                    Visible = Field15Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 15");
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = SizeCaption_G[16];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field16Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 16", Rec."Field 16");
                    end;
                }
                field(RestackingText16; Rec."Restack. Quantity Receive F16" - Rec."Restack. Quantity Deliver F16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value16.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[16];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle16_G;
                    Visible = Field16Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 16");
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = SizeCaption_G[17];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field17Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 17", Rec."Field 17");
                    end;
                }
                field(RestackingText17; Rec."Restack. Quantity Receive F17" - Rec."Restack. Quantity Deliver F17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value17.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[17];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle17_G;
                    Visible = Field17Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 17");
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = SizeCaption_G[18];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field18Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 18", Rec."Field 18");
                    end;
                }
                field(RestackingText18; Rec."Restack. Quantity Receive F18" - Rec."Restack. Quantity Deliver F18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value18.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[18];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle18_G;
                    Visible = Field18Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 18");
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = SizeCaption_G[19];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field19Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 19", Rec."Field 19");
                    end;
                }
                field(RestackingText19; Rec."Restack. Quantity Receive F19" - Rec."Restack. Quantity Deliver F19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value19.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[19];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle19_G;
                    Visible = Field19Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 19");
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = SizeCaption_G[20];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field20Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 20", Rec."Field 20");
                    end;
                }
                field(RestackingText20; Rec."Restack. Quantity Receive F20" - Rec."Restack. Quantity Deliver F20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value20.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[20];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle20_G;
                    Visible = Field20Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 20");
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 21.';
                    CaptionClass = SizeCaption_G[21];
                    Editable = false;
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field21Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 21", Rec."Field 21");
                    end;
                }
                field(RestackingText21; Rec."Restack. Quantity Receive F21" - Rec."Restack. Quantity Deliver F21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value21.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[21];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle21_G;
                    Visible = Field21Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 21");
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 22.';
                    CaptionClass = SizeCaption_G[22];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field22Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 22", Rec."Field 22");
                    end;
                }
                field(RestackingText22; Rec."Restack. Quantity Receive F22" - Rec."Restack. Quantity Deliver F22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value22.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[22];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle22_G;
                    Visible = Field22Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 22");
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 23.';
                    CaptionClass = SizeCaption_G[23];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field23Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 23", Rec."Field 23");
                    end;
                }
                field(RestackingText23; Rec."Restack. Quantity Receive F23" - Rec."Restack. Quantity Deliver F23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value23.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[23];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle23_G;
                    Visible = Field23Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 23");
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 24.';
                    CaptionClass = SizeCaption_G[24];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field24Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 24", Rec."Field 24");
                    end;
                }
                field(RestackingText24; Rec."Restack. Quantity Receive F24" - Rec."Restack. Quantity Deliver F24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value24.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[24];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle24_G;
                    Visible = Field24Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 24");
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 25.';
                    CaptionClass = SizeCaption_G[25];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field25Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 25", Rec."Field 25");
                    end;
                }
                field(RestackingText25; Rec."Restack. Quantity Receive F25" - Rec."Restack. Quantity Deliver F25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value25.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[25];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle25_G;
                    Visible = Field25Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 25");
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 26.';
                    CaptionClass = SizeCaption_G[26];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field26Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 26", Rec."Field 26");
                    end;
                }
                field(RestackingText26; Rec."Restack. Quantity Receive F26" - Rec."Restack. Quantity Deliver F26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value26.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[26];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle26_G;
                    Visible = Field26Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 26");
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 27.';
                    CaptionClass = SizeCaption_G[27];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field27Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 27", Rec."Field 27");
                    end;
                }
                field(RestackingText27; Rec."Restack. Quantity Receive F27" - Rec."Restack. Quantity Deliver F27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value27.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[27];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle27_G;
                    Visible = Field27Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 27");
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 28.';
                    CaptionClass = SizeCaption_G[28];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field28Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 28", Rec."Field 28");
                    end;
                }
                field(RestackingText28; Rec."Restack. Quantity Receive F28" - Rec."Restack. Quantity Deliver F28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value28.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[28];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle28_G;
                    Visible = Field28Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 28");
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 29.';
                    CaptionClass = SizeCaption_G[29];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field29Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 29", Rec."Field 29");
                    end;
                }
                field(RestackingText29; Rec."Restack. Quantity Receive F29" - Rec."Restack. Quantity Deliver F29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value29.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[29];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle29_G;
                    Visible = Field29Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 29");
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 30.';
                    CaptionClass = SizeCaption_G[30];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field30Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 30", Rec."Field 30");
                    end;
                }
                field(RestackingText30; Rec."Restack. Quantity Receive F30" - Rec."Restack. Quantity Deliver F30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value30.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[30];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle30_G;
                    Visible = Field30Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 30");
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 31.';
                    CaptionClass = SizeCaption_G[31];
                    Editable = false;
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field31Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 31", Rec."Field 31");
                    end;
                }
                field(RestackingText31; Rec."Restack. Quantity Receive F31" - Rec."Restack. Quantity Deliver F31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value31.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[31];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle31_G;
                    Visible = Field31Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 31");
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 32.';
                    CaptionClass = SizeCaption_G[32];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field32Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 32", Rec."Field 32");
                    end;
                }
                field(RestackingText32; Rec."Restack. Quantity Receive F32" - Rec."Restack. Quantity Deliver F32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value32.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[32];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle32_G;
                    Visible = Field32Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 32");
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 33.';
                    CaptionClass = SizeCaption_G[33];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field33Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 33", Rec."Field 33");
                    end;
                }
                field(RestackingText33; Rec."Restack. Quantity Receive F33" - Rec."Restack. Quantity Deliver F33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value33.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[33];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle33_G;
                    Visible = Field33Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 33");
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 34.';
                    CaptionClass = SizeCaption_G[34];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field34Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 34", Rec."Field 34");
                    end;
                }
                field(RestackingText34; Rec."Restack. Quantity Receive F34" - Rec."Restack. Quantity Deliver F34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value34.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[34];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle34_G;
                    Visible = Field34Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 34");
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 35.';
                    CaptionClass = SizeCaption_G[35];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field35Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 35", Rec."Field 35");
                    end;
                }
                field(RestackingText35; Rec."Restack. Quantity Receive F35" - Rec."Restack. Quantity Deliver F35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value35.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[35];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle35_G;
                    Visible = Field35Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 35");
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 36.';
                    CaptionClass = SizeCaption_G[36];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field36Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 36", Rec."Field 36");
                    end;
                }
                field(RestackingText36; Rec."Restack. Quantity Receive F36" - Rec."Restack. Quantity Deliver F36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value36.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[36];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle36_G;
                    Visible = Field36Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 36");
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 37.';
                    CaptionClass = SizeCaption_G[37];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field37Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 37", Rec."Field 37");
                    end;
                }
                field(RestackingText37; Rec."Restack. Quantity Receive F37" - Rec."Restack. Quantity Deliver F37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value37.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[37];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle37_G;
                    Visible = Field37Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 37");
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 38.';
                    CaptionClass = SizeCaption_G[38];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field38Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 38", Rec."Field 38");
                    end;
                }
                field(RestackingText38; Rec."Restack. Quantity Receive F38" - Rec."Restack. Quantity Deliver F38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value38.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[38];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle38_G;
                    Visible = Field38Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 38");
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 39.';
                    CaptionClass = SizeCaption_G[39];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field39Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 39", Rec."Field 39");
                    end;
                }
                field(RestackingText39; Rec."Restack. Quantity Receive F39" - Rec."Restack. Quantity Deliver F39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value39.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[39];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle39_G;
                    Visible = Field39Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 39");
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 40.';
                    CaptionClass = SizeCaption_G[40];
                    StyleExpr = FieldTextStyle_G;
                    Visible = Field40Visible_G;

                    trigger OnAssistEdit()
                    begin
                        CallRestackFromField(Rec."Variant 40", Rec."Field 40");
                    end;
                }
                field(RestackingText40; Rec."Restack. Quantity Receive F40" - Rec."Restack. Quantity Deliver F40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restacking Value40.';
                    BlankZero = true;
                    CaptionClass = RestackCaption_G[40];
                    DecimalPlaces = 0 : 2;
                    StyleExpr = RestackingTextStyle40_G;
                    Visible = Field40Visible_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupRestackingLines(Rec."Variant 40");
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Collect Shipments")
            {
                ApplicationArea = All;
                Caption = 'Collect Shipments';
                Tooltip = 'Collect Shipments';
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    SetCollectDelivery();
                end;
            }
            action("Split receipt")
            {
                ApplicationArea = All;
                Caption = 'Split receipt';
                Tooltip = 'Split receipt';
                Image = Delivery;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    SetSplitReceive();
                end;
            }
            action(Cancel)
            {
                ApplicationArea = All;
                Caption = 'Cancel';
                Tooltip = 'Cancel';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    SetCancel();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        TempInventoryMatrix_GTT.Get(Rec."Size Line No.");
        ShowSize(TempInventoryMatrix_GTT);
        UpdateStatusText();
        FieldTextStyle_G := GetFieldTextStyle();
        TotalTextStyle_G := GetTotalTextStyle();
        MasterDataStyle_G := GetMasterDataTextStyle();
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec."Line Type" = Rec."Line Type"::Inventory then
            CalcAllFields();
        FieldTextStyle_G := GetFieldTextStyle();
        TotalTextStyle_G := GetTotalTextStyle();
        MasterDataStyle_G := GetMasterDataTextStyle();
        UpdateStatusText();
    end;

    trigger OnInit()
    begin
        Field1Visible_G := true;
        Field2Visible_G := true;
        Field3Visible_G := true;
        Field4Visible_G := true;
        Field5Visible_G := true;
        Field6Visible_G := true;
        Field7Visible_G := true;
        Field8Visible_G := true;
        Field9Visible_G := true;
        Field10Visible_G := true;
        Field11Visible_G := true;
        Field12Visible_G := true;
        Field13Visible_G := true;
        Field14Visible_G := true;
        Field15Visible_G := true;
        Field16Visible_G := true;
        Field17Visible_G := true;
        Field18Visible_G := true;
        Field19Visible_G := true;
        Field20Visible_G := true;
        // beterna CLI 19.05.20 #1405...
        Field21Visible_G := true;
        Field22Visible_G := true;
        Field23Visible_G := true;
        Field24Visible_G := true;
        Field25Visible_G := true;
        Field26Visible_G := true;
        Field27Visible_G := true;
        Field28Visible_G := true;
        Field29Visible_G := true;
        Field30Visible_G := true;
        Field31Visible_G := true;
        Field32Visible_G := true;
        Field33Visible_G := true;
        Field34Visible_G := true;
        Field35Visible_G := true;
        Field36Visible_G := true;
        Field37Visible_G := true;
        Field38Visible_G := true;
        Field39Visible_G := true;
        Field40Visible_G := true;
        // ...beterna CLI 19.05.20
    end;

    trigger OnOpenPage()
    begin
        TempInventoryMatrix_GTT.Copy(Rec, true);
        SetLineFilter();
    end;

    var
        TempInventoryMatrix_GTT: Record "BET FN Inventory Matrix Rstkg" temporary;
        SizeCaption_G: array[100] of Code[30];
        RestackCaption_G: array[100] of Text[30];
        NoOfSizes_G: Integer;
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
        [InDataSet]
        Field31Visible_G: Boolean;
        [InDataSet]
        Field32Visible_G: Boolean;
        [InDataSet]
        Field33Visible_G: Boolean;
        [InDataSet]
        Field34Visible_G: Boolean;
        [InDataSet]
        Field35Visible_G: Boolean;
        [InDataSet]
        Field36Visible_G: Boolean;
        [InDataSet]
        Field37Visible_G: Boolean;
        [InDataSet]
        Field38Visible_G: Boolean;
        [InDataSet]
        Field39Visible_G: Boolean;
        [InDataSet]
        Field40Visible_G: Boolean;
        RestackingTextStyle1_G: Text;
        RestackingTextStyle2_G: Text;
        RestackingTextStyle3_G: Text;
        RestackingTextStyle4_G: Text;
        RestackingTextStyle5_G: Text;
        RestackingTextStyle6_G: Text;
        RestackingTextStyle7_G: Text;
        RestackingTextStyle8_G: Text;
        RestackingTextStyle9_G: Text;
        RestackingTextStyle10_G: Text;
        RestackingTextStyle11_G: Text;
        RestackingTextStyle12_G: Text;
        RestackingTextStyle13_G: Text;
        RestackingTextStyle14_G: Text;
        RestackingTextStyle15_G: Text;
        RestackingTextStyle16_G: Text;
        RestackingTextStyle17_G: Text;
        RestackingTextStyle18_G: Text;
        RestackingTextStyle19_G: Text;
        RestackingTextStyle20_G: Text;
        RestackingTextStyle21_G: Text;
        RestackingTextStyle22_G: Text;
        RestackingTextStyle23_G: Text;
        RestackingTextStyle24_G: Text;
        RestackingTextStyle25_G: Text;
        RestackingTextStyle26_G: Text;
        RestackingTextStyle27_G: Text;
        RestackingTextStyle28_G: Text;
        RestackingTextStyle29_G: Text;
        RestackingTextStyle30_G: Text;
        RestackingTextStyle31_G: Text;
        RestackingTextStyle32_G: Text;
        RestackingTextStyle33_G: Text;
        RestackingTextStyle34_G: Text;
        RestackingTextStyle35_G: Text;
        RestackingTextStyle36_G: Text;
        RestackingTextStyle37_G: Text;
        RestackingTextStyle38_G: Text;
        RestackingTextStyle39_G: Text;
        RestackingTextStyle40_G: Text;
        FieldTextStyle_G: Text;
        TotalTextStyle_G: Text;
        MasterDataStyle_G: Text;
        ShowSizeLine_G: Boolean;
        StatusText_G: Text[100];
        StatusTextStyle_G: Text;
        RestackWholeLine_G: Boolean;
        RestackingQuantity_G: Integer;
        RestackingType_G: Option Deliver,Receive;
        CurrVariant_G: Code[10];
        CollectDelivery_G: Boolean;
        Cancel_G: Boolean;
        SplitReceive_G: Boolean;

    procedure CallInventoryMatrixCreation(var Item_PT: Record Item; CalcSales_P: Boolean; CalcPurch_P: Boolean)
    var
        InventoryMatrixFilter_LT: Record "BET FN Inventory Matrix";
        CreateInventoryMatrix_LC: Codeunit "BET FN Create Invt Mtx Rstkg";
    begin
        //Fashion BEDAV FLB 31.01.06
        CreateInventoryMatrix_LC.SetDefaultFilterOnMatrix(Item_PT, InventoryMatrixFilter_LT, CalcSales_P, CalcPurch_P);
        NoOfSizes_G := CreateInventoryMatrix_LC.StartTempCreation(InventoryMatrixFilter_LT, Rec);
        SetLineFilter();
        DisplaySizes();
    end;

    procedure ShowSize(InvMatrix: Record "BET FN Inventory Matrix Rstkg")
    var
        i_L: Integer;
        RestackingLbl: Label 'Restacking %1', Comment = '%1';
        Size_L: array[20] of Code[20];
    begin
        Clear(SizeCaption_G);
        Clear(RestackCaption_G);
        Size_L[1] := InvMatrix."Field 1";
        Size_L[2] := InvMatrix."Field 2";
        Size_L[3] := InvMatrix."Field 3";
        Size_L[4] := InvMatrix."Field 4";
        Size_L[5] := InvMatrix."Field 5";
        Size_L[6] := InvMatrix."Field 6";
        Size_L[7] := InvMatrix."Field 7";
        Size_L[8] := InvMatrix."Field 8";
        Size_L[9] := InvMatrix."Field 9";
        Size_L[10] := InvMatrix."Field 10";
        Size_L[11] := InvMatrix."Field 11";
        Size_L[12] := InvMatrix."Field 12";
        Size_L[13] := InvMatrix."Field 13";
        Size_L[14] := InvMatrix."Field 14";
        Size_L[15] := InvMatrix."Field 15";
        Size_L[16] := InvMatrix."Field 16";
        Size_L[17] := InvMatrix."Field 17";
        Size_L[18] := InvMatrix."Field 18";
        Size_L[19] := InvMatrix."Field 19";
        Size_L[20] := InvMatrix."Field 20";
        // beterna CLI 19.05.20 #1405...
        Size_L[21] := InvMatrix."Field 21";
        Size_L[22] := InvMatrix."Field 22";
        Size_L[23] := InvMatrix."Field 23";
        Size_L[24] := InvMatrix."Field 24";
        Size_L[25] := InvMatrix."Field 25";
        Size_L[26] := InvMatrix."Field 26";
        Size_L[27] := InvMatrix."Field 27";
        Size_L[28] := InvMatrix."Field 28";
        Size_L[29] := InvMatrix."Field 29";
        Size_L[30] := InvMatrix."Field 30";
        Size_L[31] := InvMatrix."Field 31";
        Size_L[32] := InvMatrix."Field 32";
        Size_L[33] := InvMatrix."Field 33";
        Size_L[34] := InvMatrix."Field 34";
        Size_L[35] := InvMatrix."Field 35";
        Size_L[36] := InvMatrix."Field 36";
        Size_L[37] := InvMatrix."Field 37";
        Size_L[38] := InvMatrix."Field 38";
        Size_L[39] := InvMatrix."Field 39";
        Size_L[40] := InvMatrix."Field 40";
        // ...beterna CLI 19.05.20

        // beterna CLI 19.05.20 #1405...
        // statt: for i_L := 1 to 20 do begin
        for i_L := 1 to 40 do begin
            // ...beterna CLI 19.05.20
            SizeCaption_G[i_L] := '11,' + InvMatrix."Size Run" + ',' + Format(i_L) + ',' + Size_L[i_L];
            RestackCaption_G[i_L] := StrSubstNo(RestackingLbl, Size_L[i_L]);
        end;
    end;

    procedure DisplaySizes()
    var
        IntegerBuffer_L: Integer;
    begin
        IntegerBuffer_L := NoOfSizes_G;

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
        // beterna CLI 19.05.20 #1405...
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
        Field31Visible_G := IntegerBuffer_L > 30;
        Field32Visible_G := IntegerBuffer_L > 31;
        Field33Visible_G := IntegerBuffer_L > 32;
        Field34Visible_G := IntegerBuffer_L > 33;
        Field35Visible_G := IntegerBuffer_L > 34;
        Field36Visible_G := IntegerBuffer_L > 35;
        Field37Visible_G := IntegerBuffer_L > 36;
        Field38Visible_G := IntegerBuffer_L > 37;
        Field39Visible_G := IntegerBuffer_L > 38;
        Field40Visible_G := IntegerBuffer_L > 39;
        // ...beterna CLI 19.05.20
    end;

    local procedure SetLineFilter()
    begin
        if ShowSizeLine_G then
            Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::" ")
        else
            Rec.SetFilter("Line Type", '<>%1&<>%2', Rec."Line Type"::" ", Rec."Line Type"::Size);

        Rec.SetFilter("Location Code", '<>%1', '');
    end;

    local procedure CallRestackFromField(Variant_P: Code[10]; QuantityField_P: Code[10])
    var
        ErrorText_L: Text[100];
    begin
        if (Rec."Line Type" = Rec."Line Type"::Inventory) and (Rec."Location Code" <> '') then begin
            ErrorText_L := Restacking(Rec, Variant_P, QuantityField_P, true);
            if ErrorText_L <> '' then
                Error(ErrorText_L);
            CurrPage.Update(false);
        end;
    end;

    local procedure CalcAllFields()
    begin
        Rec.CalcFields("Restack. Quantity Deliver F1");
        Rec.CalcFields("Restack. Quantity Receive F1");
        Rec.CalcFields("Restack. Quantity Deliver F2");
        Rec.CalcFields("Restack. Quantity Receive F2");
        Rec.CalcFields("Restack. Quantity Deliver F3");
        Rec.CalcFields("Restack. Quantity Receive F3");
        Rec.CalcFields("Restack. Quantity Deliver F4");
        Rec.CalcFields("Restack. Quantity Receive F4");
        Rec.CalcFields("Restack. Quantity Deliver F5");
        Rec.CalcFields("Restack. Quantity Receive F5");
        Rec.CalcFields("Restack. Quantity Deliver F6");
        Rec.CalcFields("Restack. Quantity Receive F6");
        Rec.CalcFields("Restack. Quantity Deliver F7");
        Rec.CalcFields("Restack. Quantity Receive F7");
        Rec.CalcFields("Restack. Quantity Deliver F8");
        Rec.CalcFields("Restack. Quantity Receive F8");
        Rec.CalcFields("Restack. Quantity Deliver F9");
        Rec.CalcFields("Restack. Quantity Receive F9");
        Rec.CalcFields("Restack. Quantity Deliver F10");
        Rec.CalcFields("Restack. Quantity Receive F10");
        Rec.CalcFields("Restack. Quantity Deliver F11");
        Rec.CalcFields("Restack. Quantity Receive F11");
        Rec.CalcFields("Restack. Quantity Deliver F12");
        Rec.CalcFields("Restack. Quantity Receive F12");
        Rec.CalcFields("Restack. Quantity Deliver F13");
        Rec.CalcFields("Restack. Quantity Receive F13");
        Rec.CalcFields("Restack. Quantity Deliver F14");
        Rec.CalcFields("Restack. Quantity Receive F14");
        Rec.CalcFields("Restack. Quantity Deliver F15");
        Rec.CalcFields("Restack. Quantity Receive F15");
        Rec.CalcFields("Restack. Quantity Deliver F16");
        Rec.CalcFields("Restack. Quantity Receive F16");
        Rec.CalcFields("Restack. Quantity Deliver F17");
        Rec.CalcFields("Restack. Quantity Receive F17");
        Rec.CalcFields("Restack. Quantity Deliver F18");
        Rec.CalcFields("Restack. Quantity Receive F18");
        Rec.CalcFields("Restack. Quantity Deliver F19");
        Rec.CalcFields("Restack. Quantity Receive F19");
        Rec.CalcFields("Restack. Quantity Deliver F20");
        Rec.CalcFields("Restack. Quantity Receive F20");

        // beterna CLI 19.05.20 #1405...
        Rec.CalcFields("Restack. Quantity Deliver F21");
        Rec.CalcFields("Restack. Quantity Receive F21");
        Rec.CalcFields("Restack. Quantity Deliver F22");
        Rec.CalcFields("Restack. Quantity Receive F22");
        Rec.CalcFields("Restack. Quantity Deliver F23");
        Rec.CalcFields("Restack. Quantity Receive F23");
        Rec.CalcFields("Restack. Quantity Deliver F24");
        Rec.CalcFields("Restack. Quantity Receive F24");
        Rec.CalcFields("Restack. Quantity Deliver F25");
        Rec.CalcFields("Restack. Quantity Receive F25");
        Rec.CalcFields("Restack. Quantity Deliver F26");
        Rec.CalcFields("Restack. Quantity Receive F26");
        Rec.CalcFields("Restack. Quantity Deliver F27");
        Rec.CalcFields("Restack. Quantity Receive F27");
        Rec.CalcFields("Restack. Quantity Deliver F28");
        Rec.CalcFields("Restack. Quantity Receive F28");
        Rec.CalcFields("Restack. Quantity Deliver F29");
        Rec.CalcFields("Restack. Quantity Receive F29");
        Rec.CalcFields("Restack. Quantity Deliver F30");
        Rec.CalcFields("Restack. Quantity Receive F30");
        Rec.CalcFields("Restack. Quantity Deliver F31");
        Rec.CalcFields("Restack. Quantity Receive F31");
        Rec.CalcFields("Restack. Quantity Deliver F32");
        Rec.CalcFields("Restack. Quantity Receive F32");
        Rec.CalcFields("Restack. Quantity Deliver F33");
        Rec.CalcFields("Restack. Quantity Receive F33");
        Rec.CalcFields("Restack. Quantity Deliver F34");
        Rec.CalcFields("Restack. Quantity Receive F34");
        Rec.CalcFields("Restack. Quantity Deliver F35");
        Rec.CalcFields("Restack. Quantity Receive F35");
        Rec.CalcFields("Restack. Quantity Deliver F36");
        Rec.CalcFields("Restack. Quantity Receive F36");
        Rec.CalcFields("Restack. Quantity Deliver F37");
        Rec.CalcFields("Restack. Quantity Receive F37");
        Rec.CalcFields("Restack. Quantity Deliver F38");
        Rec.CalcFields("Restack. Quantity Receive F38");
        Rec.CalcFields("Restack. Quantity Deliver F39");
        Rec.CalcFields("Restack. Quantity Receive F39");
        Rec.CalcFields("Restack. Quantity Deliver F40");
        Rec.CalcFields("Restack. Quantity Receive F40");
        // ...beterna CLI 19.05.20

        RestackingTextStyle1_G := GetRestackingTextStyle(Rec."Variant 1");
        RestackingTextStyle2_G := GetRestackingTextStyle(Rec."Variant 2");
        RestackingTextStyle3_G := GetRestackingTextStyle(Rec."Variant 3");
        RestackingTextStyle4_G := GetRestackingTextStyle(Rec."Variant 4");
        RestackingTextStyle5_G := GetRestackingTextStyle(Rec."Variant 5");
        RestackingTextStyle6_G := GetRestackingTextStyle(Rec."Variant 6");
        RestackingTextStyle7_G := GetRestackingTextStyle(Rec."Variant 7");
        RestackingTextStyle8_G := GetRestackingTextStyle(Rec."Variant 8");
        RestackingTextStyle9_G := GetRestackingTextStyle(Rec."Variant 9");
        RestackingTextStyle10_G := GetRestackingTextStyle(Rec."Variant 10");
        RestackingTextStyle11_G := GetRestackingTextStyle(Rec."Variant 11");
        RestackingTextStyle12_G := GetRestackingTextStyle(Rec."Variant 12");
        RestackingTextStyle13_G := GetRestackingTextStyle(Rec."Variant 13");
        RestackingTextStyle14_G := GetRestackingTextStyle(Rec."Variant 14");
        RestackingTextStyle15_G := GetRestackingTextStyle(Rec."Variant 15");
        RestackingTextStyle16_G := GetRestackingTextStyle(Rec."Variant 16");
        RestackingTextStyle17_G := GetRestackingTextStyle(Rec."Variant 17");
        RestackingTextStyle18_G := GetRestackingTextStyle(Rec."Variant 18");
        RestackingTextStyle19_G := GetRestackingTextStyle(Rec."Variant 19");
        RestackingTextStyle20_G := GetRestackingTextStyle(Rec."Variant 20");
        // beterna CLI 19.05.20 #1405...
        RestackingTextStyle21_G := GetRestackingTextStyle(Rec."Variant 21");
        RestackingTextStyle22_G := GetRestackingTextStyle(Rec."Variant 22");
        RestackingTextStyle23_G := GetRestackingTextStyle(Rec."Variant 23");
        RestackingTextStyle24_G := GetRestackingTextStyle(Rec."Variant 24");
        RestackingTextStyle25_G := GetRestackingTextStyle(Rec."Variant 25");
        RestackingTextStyle26_G := GetRestackingTextStyle(Rec."Variant 26");
        RestackingTextStyle27_G := GetRestackingTextStyle(Rec."Variant 27");
        RestackingTextStyle28_G := GetRestackingTextStyle(Rec."Variant 28");
        RestackingTextStyle29_G := GetRestackingTextStyle(Rec."Variant 29");
        RestackingTextStyle30_G := GetRestackingTextStyle(Rec."Variant 30");
        RestackingTextStyle31_G := GetRestackingTextStyle(Rec."Variant 31");
        RestackingTextStyle32_G := GetRestackingTextStyle(Rec."Variant 32");
        RestackingTextStyle33_G := GetRestackingTextStyle(Rec."Variant 33");
        RestackingTextStyle34_G := GetRestackingTextStyle(Rec."Variant 34");
        RestackingTextStyle35_G := GetRestackingTextStyle(Rec."Variant 35");
        RestackingTextStyle36_G := GetRestackingTextStyle(Rec."Variant 36");
        RestackingTextStyle37_G := GetRestackingTextStyle(Rec."Variant 37");
        RestackingTextStyle38_G := GetRestackingTextStyle(Rec."Variant 38");
        RestackingTextStyle39_G := GetRestackingTextStyle(Rec."Variant 39");
        RestackingTextStyle40_G := GetRestackingTextStyle(Rec."Variant 40");
        // ...beterna CLI 19.05.20
    end;

    local procedure RestackWholeLine()
    var
        MatrixLineRecRef: RecordRef;
        i_L: Integer;
        LastRestackingQuantity_L: Integer;
        ErrorText_L: Text;
    begin
        if (Rec."Line Type" <> Rec."Line Type"::Inventory) or (Rec."Location Code" = '') then
            exit;

        LastRestackingQuantity_L := RestackingQuantity_G;
        MatrixLineRecRef.GetTable(Rec);
        RestackWholeLine_G := true;
        RestackingQuantity_G := 0;

        // beterna CLI 19.05.20 #1405...
        // statt: for i_L := FieldNo("Field 1") to FieldNo("Field 20") do
        for i_L := Rec.FieldNo("Field 1") to Rec.FieldNo("Field 40") do begin
            // ...beterna CLI 19.05.20
            if Format(MatrixLineRecRef.Field(300 + i_L)) <> '' then begin  //Variante
                if (RestackingType_G = RestackingType_G::Deliver) then begin
                    if Format(MatrixLineRecRef.Field(i_L)) <> '' then
                        // beterna CLI 19.05.20 #1405...
                        // statt: ErrorText_L := Restacking(Rec, Format(MatrixLineRecRef.Field(300 + i_L)), Format(MatrixLineRecRef.Field(i_L)), i_L = FieldNo("Field 20"));
                        ErrorText_L := Restacking(Rec, Format(MatrixLineRecRef.Field(300 + i_L)), Format(MatrixLineRecRef.Field(i_L)), i_L = Rec.FieldNo("Field 40"));
                end;
                // ...beterna CLI 19.05.20

                if (RestackingType_G = RestackingType_G::Receive) then
                    // beterna CLI 19.05.20 #1405...
                    // statt: ErrorText_L := Restacking(Rec, Format(MatrixLineRecRef.Field(300 + i_L)), Format(MatrixLineRecRef.Field(i_L)), i_L = FieldNo("Field 20"));
                    ErrorText_L := Restacking(Rec, Format(MatrixLineRecRef.Field(300 + i_L)), Format(MatrixLineRecRef.Field(i_L)), i_L = Rec.FieldNo("Field 40"));
                // ...beterna CLI 19.05.20


                if ErrorText_L <> '' then
                    Error(ErrorText_L);
            end;
        end;

        RestackingQuantity_G := LastRestackingQuantity_L;

        if (RestackingType_G = RestackingType_G::Deliver) then
            RestackingType_G := RestackingType_G::Receive
        else begin
            if (RestackingType_G = RestackingType_G::Receive) then
                RestackingType_G := RestackingType_G::Deliver;
        end;

        CurrPage.Update(false);

        RestackWholeLine_G := false;
    end;

    procedure Restacking(MatrixLine_PT: Record "BET FN Inventory Matrix Rstkg"; Variant_P: Code[10]; QuantityField_P: Code[10]; RestackTheLineReady: Boolean) ErrorText: Text[100]
    var
        InventoryRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        InventoryRestackingLines2_LT: Record "BET FN Inventory Rstkg Lns";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        EntryNo_L: Integer;
        InventoryQuantity_L: Decimal;
        DeliverQuantity_L: Decimal;
        CollectleviseInOneItemVariantLbl: Label 'You can only collect levies in one item variant.';
        NoRemovalPossibleLbl: Label 'No removal possible. Goods have already been received.';
        NotEnoughQtyLbl: Label 'Not enough quantity to take anything out.';
        PlaceOnlyInSameSizeLbl: Label 'It can only be placed in the same size run.';
        NoDepositPossibleLbl: Label 'No deposit possible. Goods are already being removed.';
    begin
        //Nur 1 User darf denselben Artikel umschichten
        InventoryRestackingLines_LT.Reset();
        InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
        InventoryRestackingLines_LT.SetFilter("User ID", '<>%1', UserId());
        if InventoryRestackingLines_LT.FindFirst() then
            InventoryRestackingLines_LT.TestField("User ID", UserId());

        if Cancel_G then begin
            CancelRestacking(MatrixLine_PT, Variant_P);
            Cancel_G := false;
            exit('');
        end;

        Item_LT.Get(MatrixLine_PT."Item No.");

        if RestackingType_G = RestackingType_G::Deliver then begin
            //Test ob Lagerort bereits Ware der Variante empfängt
            InventoryRestackingLines_LT.Reset();
            InventoryRestackingLines_LT.SetCurrentKey("Item No.", "Variant Code", "To Location");
            InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
            InventoryRestackingLines_LT.SetRange("Variant Code", Variant_P);
            InventoryRestackingLines_LT.SetRange("To Location", MatrixLine_PT."Location Code");
            if InventoryRestackingLines_LT.FindFirst() then
                exit(NoRemovalPossibleLbl);

            //Außer bei kompletter Zeile darf immer nur eine Variante in einem Vorgang umgeschichtet werden
            if not RestackWholeLine_G then begin
                InventoryRestackingLines_LT.Reset();
                InventoryRestackingLines_LT.SetCurrentKey("Item No.", "Variant Code", "To Location");
                InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
                InventoryRestackingLines_LT.SetFilter("Variant Code", '<>%1', Variant_P);
                InventoryRestackingLines_LT.SetRange("To Location", '');
                if not InventoryRestackingLines_LT.IsEmpty() then
                    exit(CollectleviseInOneItemVariantLbl);
            end;

            //Berechnen der bereits geklickten abzugebenden Menge des Lagerorts
            InventoryRestackingLines_LT.Reset();
            InventoryRestackingLines_LT.SetCurrentKey("Item No.", "Variant Code", "From Location");
            InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
            InventoryRestackingLines_LT.SetRange("Variant Code", Variant_P);
            InventoryRestackingLines_LT.SetRange("From Location", MatrixLine_PT."Location Code");
            if InventoryRestackingLines_LT.FindFirst() then begin
                InventoryRestackingLines_LT.CalcSums(Quantity);
                DeliverQuantity_L := InventoryRestackingLines_LT.Quantity;
            end else
                DeliverQuantity_L := 0;

            ////Berechnen der noch nicht an Ziellagerort übertragenden Menge
            InventoryRestackingLines_LT.Reset();
            InventoryRestackingLines_LT.SetCurrentKey("Item No.", "Variant Code", "To Location");
            InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
            InventoryRestackingLines_LT.SetRange("Variant Code", Variant_P);
            InventoryRestackingLines_LT.SetRange("From Location", MatrixLine_PT."Location Code");
            InventoryRestackingLines_LT.SetRange("To Location", '');
            if InventoryRestackingLines_LT.FindFirst() then begin
                if not Evaluate(InventoryQuantity_L, QuantityField_P) then
                    InventoryQuantity_L := 0;

                if InventoryQuantity_L - DeliverQuantity_L > 0 then begin
                    if RestackingQuantity_G = 0 then
                        InventoryRestackingLines_LT.Quantity := InventoryRestackingLines_LT.Quantity + InventoryQuantity_L -
                          DeliverQuantity_L
                    else
                        if (InventoryQuantity_L - DeliverQuantity_L) >= RestackingQuantity_G then
                            InventoryRestackingLines_LT.Quantity := InventoryRestackingLines_LT.Quantity + RestackingQuantity_G
                        else
                            InventoryRestackingLines_LT.Quantity := InventoryRestackingLines_LT.Quantity + InventoryQuantity_L -
                              DeliverQuantity_L;
                end else
                    exit(NotEnoughQtyLbl);

                InventoryRestackingLines_LT.TestField("User ID", UserId());

                InventoryRestackingLines_LT.Modify();
            end else begin
                InventoryRestackingLines_LT.Reset();
                InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
                if InventoryRestackingLines_LT.FindLast() then
                    EntryNo_L := InventoryRestackingLines_LT."Line No."
                else
                    EntryNo_L := 0;

                InventoryRestackingLines_LT.Init();
                InventoryRestackingLines_LT."Item No." := MatrixLine_PT."Item No.";
                EntryNo_L := EntryNo_L + 1;
                InventoryRestackingLines_LT."Line No." := EntryNo_L;
                InventoryRestackingLines_LT."From Location" := MatrixLine_PT."Location Code";

                if not Evaluate(InventoryQuantity_L, QuantityField_P) then
                    InventoryQuantity_L := 0;

                if InventoryQuantity_L - DeliverQuantity_L > 0 then begin
                    if RestackingQuantity_G = 0 then //entnehme die gesamte verfügbare Menge
                        InventoryRestackingLines_LT.Quantity := InventoryQuantity_L - DeliverQuantity_L
                    else
                        if (InventoryQuantity_L - DeliverQuantity_L) >= RestackingQuantity_G then
                            InventoryRestackingLines_LT.Quantity := RestackingQuantity_G
                        else
                            InventoryRestackingLines_LT.Quantity := InventoryQuantity_L - DeliverQuantity_L;
                end else
                    exit(NotEnoughQtyLbl);

                ItemVariant_LT.Get(Item_LT."No.", Variant_P);

                InventoryRestackingLines_LT."Item Description" := Item_LT.Description;
                InventoryRestackingLines_LT."Variant Code" := ItemVariant_LT.Code;
                InventoryRestackingLines_LT."Item Category Code" := Item_LT."Item Category Code";
                InventoryRestackingLines_LT."Vendor No." := Item_LT."Vendor No.";
                InventoryRestackingLines_LT."Vendor Item No." := Item_LT."Vendor Item No.";
                InventoryRestackingLines_LT.Colour := ItemVariant_LT."BET FN Colour";
                InventoryRestackingLines_LT."Size Run" := ItemVariant_LT."BET FN Size Run";
                InventoryRestackingLines_LT.Size := ItemVariant_LT."BET FN Size";

                InventoryRestackingLines_LT."User ID" := UserId();
                InventoryRestackingLines_LT."Creation Date" := WorkDate();
                InventoryRestackingLines_LT."Creation Time" := Time();

                InventoryRestackingLines_LT.Insert();
            end;

            if RestackTheLineReady then begin
                if not CollectDelivery_G then
                    RestackingType_G := RestackingType_G::Receive;
            end;
            CurrVariant_G := Variant_P;
        end else begin
            //Test auf abgeben
            InventoryRestackingLines_LT.Reset();
            InventoryRestackingLines_LT.SetCurrentKey("Item No.", "Variant Code", "From Location");
            InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
            InventoryRestackingLines_LT.SetRange("Variant Code", Variant_P);
            InventoryRestackingLines_LT.SetRange("From Location", MatrixLine_PT."Location Code");
            if InventoryRestackingLines_LT.FindFirst() then
                exit(NoDepositPossibleLbl);

            if not (RestackWholeLine_G) then begin
                if Variant_P <> CurrVariant_G then
                    exit(PlaceOnlyInSameSizeLbl);
            end;

            if SplitReceive_G then begin
                InventoryRestackingLines_LT.Reset();
                InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
                InventoryRestackingLines_LT.SetFilter("From Location", '<>%1', MatrixLine_PT."Location Code");
                InventoryRestackingLines_LT.SetRange("To Location", '');
                InventoryRestackingLines_LT.FindFirst();

                InventoryRestackingLines_LT.TestField("User ID", UserId());

                if InventoryRestackingLines_LT.Quantity < RestackingQuantity_G then
                    exit(NotEnoughQtyLbl);

                InventoryRestackingLines_LT.Quantity := InventoryRestackingLines_LT.Quantity - RestackingQuantity_G;
                if InventoryRestackingLines_LT.Quantity = 0 then begin
                    InventoryRestackingLines_LT.Delete();
                    RestackingType_G := RestackingType_G::Deliver;
                    SetSplitReceive();
                end else
                    InventoryRestackingLines_LT.Modify();

                InventoryRestackingLines2_LT.Reset();
                InventoryRestackingLines2_LT.SetRange("Item No.", InventoryRestackingLines_LT."Item No.");
                if InventoryRestackingLines2_LT.FindLast() then
                    EntryNo_L := InventoryRestackingLines2_LT."Line No."
                else
                    EntryNo_L := 0;

                InventoryRestackingLines2_LT.Init();
                InventoryRestackingLines2_LT."Item No." := InventoryRestackingLines_LT."Item No.";
                EntryNo_L := EntryNo_L + 1;
                InventoryRestackingLines2_LT."Line No." := EntryNo_L;
                InventoryRestackingLines2_LT."From Location" := InventoryRestackingLines_LT."From Location";

                InventoryRestackingLines2_LT.Quantity := RestackingQuantity_G;

                ItemVariant_LT.Get(InventoryRestackingLines_LT."Item No.", Variant_P);

                InventoryRestackingLines2_LT."Variant Code" := ItemVariant_LT.Code;
                InventoryRestackingLines2_LT."Item Category Code" := Item_LT."Item Category Code";
                InventoryRestackingLines2_LT."Vendor No." := Item_LT."Vendor No.";
                InventoryRestackingLines2_LT."Vendor Item No." := Item_LT."Vendor Item No.";
                InventoryRestackingLines2_LT.Colour := ItemVariant_LT."BET FN Colour";
                InventoryRestackingLines2_LT."Size Run" := ItemVariant_LT."BET FN Size Run";
                InventoryRestackingLines2_LT.Size := ItemVariant_LT."BET FN Size";

                InventoryRestackingLines2_LT."To Location" := MatrixLine_PT."Location Code";

                InventoryRestackingLines2_LT."User ID" := UserId();
                InventoryRestackingLines2_LT."Creation Date" := WorkDate();
                InventoryRestackingLines2_LT."Creation Time" := Time();

                InventoryRestackingLines2_LT.Insert()
            end else begin
                InventoryRestackingLines_LT.Reset();
                InventoryRestackingLines_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
                InventoryRestackingLines_LT.SetRange("Variant Code", Variant_P);
                InventoryRestackingLines_LT.SetRange("To Location", '');
                if InventoryRestackingLines_LT.Find('-') then
                    repeat
                            InventoryRestackingLines_LT."To Location" := MatrixLine_PT."Location Code";
                        InventoryRestackingLines_LT.TestField("User ID", UserId());
                        InventoryRestackingLines_LT.Modify();
                    until InventoryRestackingLines_LT.Next() = 0;
            end;

            if RestackTheLineReady then begin
                if not SplitReceive_G then begin
                    RestackingType_G := RestackingType_G::Deliver;
                    CurrVariant_G := '';
                end;
            end;
        end;
    end;

    procedure CancelRestacking(InvMatrixRestacking_PT: Record "BET FN Inventory Matrix Rstkg"; Variant_P: Code[10])
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        CancelRestackingQst: Label 'Cancel restacking?';
    begin
        if not Confirm(CancelRestackingQst, false) then
            exit;

        InvRestackingLines_LT.Reset();
        InvRestackingLines_LT.SetRange("Item No.", InvMatrixRestacking_PT."Item No.");
        InvRestackingLines_LT.SetRange("Variant Code", Variant_P);
        InvRestackingLines_LT.DeleteAll();

        InvRestackingLines_LT.Reset();
        InvRestackingLines_LT.SetRange("Item No.", InvMatrixRestacking_PT."Item No.");
        InvRestackingLines_LT.SetRange("Variant Code", Variant_P);
        InvRestackingLines_LT.DeleteAll();
    end;

    procedure SetRestacking(RestackingType_P: Option; RestackingQuantity_P: Decimal)
    begin
        RestackingType_G := RestackingType_P;
        RestackingQuantity_G := RestackingQuantity_P;

        CurrPage.Update(false);
    end;

    procedure SetCollectDelivery()
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
    begin
        CollectDelivery_G := not CollectDelivery_G;

        if not CollectDelivery_G and (RestackingType_G = RestackingType_G::Deliver) then begin
            InvRestackingLines_LT.Reset();
            InvRestackingLines_LT.SetRange("Item No.", Rec."Item No.");
            InvRestackingLines_LT.SetFilter("To Location", '%1', '');
            if not InvRestackingLines_LT.IsEmpty() then
                RestackingType_G := RestackingType_G::Receive;
        end;

        if CollectDelivery_G and (RestackingType_G = RestackingType_G::Receive) then
            RestackingType_G := RestackingType_G::Deliver;

        if SplitReceive_G then
            SetSplitReceive();
        if Cancel_G then
            SetCancel();

        CurrPage.Update(false);
    end;

    procedure SetCancel()
    begin
        Cancel_G := not Cancel_G;
        CurrPage.Update(false);
    end;

    procedure SetSplitReceive()
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        DistributionOnlyFromOneLocErr: Label 'It can only be distributed from one selected location.';
    begin
        SplitReceive_G := not SplitReceive_G;

        if SplitReceive_G then begin
            InvRestackingLines_LT.Reset();
            InvRestackingLines_LT.SetRange("Item No.", Rec."Item No.");
            InvRestackingLines_LT.SetFilter("To Location", '%1', '');
            if (InvRestackingLines_LT.Count() <> 1) then begin
                SplitReceive_G := false;
                Error(DistributionOnlyFromOneLocErr);
            end;

            RestackingType_G := RestackingType_G::Receive;
            CollectDelivery_G := false;
        end;

        CurrPage.Update(false);
    end;

    procedure GetRestackingType(): Integer
    begin
        exit(RestackingType_G);
    end;

    procedure GetRestackingTextStyle(Variant_P: Code[10]): Text
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
    begin
        if Variant_P = '' then
            exit('');

        InvRestackingLines_LT.Reset();
        InvRestackingLines_LT.SetRange("Item No.", Rec."Item No.");
        InvRestackingLines_LT.SetRange("Variant Code", Variant_P);
        InvRestackingLines_LT.SetRange("From Location", Rec."Location Code");
        InvRestackingLines_LT.SetRange("To Location", '');
        if not InvRestackingLines_LT.IsEmpty() then
            exit('Attention')
        else
            exit('Favorable');
    end;

    local procedure GetFieldTextStyle(): Text
    begin
        case Rec."Line Type" of
            Rec."Line Type"::Inventory:
                exit('Strong');
            Rec."Line Type"::"Purch. Order":
                exit('Subordinate');
            Rec."Line Type"::Sale:
                exit('StandardAccent');
        end;
    end;

    local procedure GetTotalTextStyle(): Text
    begin
        case Rec."Line Type" of
            Rec."Line Type"::Inventory:
                exit('Strong');
            Rec."Line Type"::"Purch. Order":
                exit('Subordinate');
            Rec."Line Type"::Sale:
                exit('StrongAccent');
        end;
    end;

    local procedure GetMasterDataTextStyle(): Text
    begin
        case Rec."Line Type" of
            Rec."Line Type"::Inventory:
                exit('None');
            Rec."Line Type"::"Purch. Order":
                exit('Subordinate');
            Rec."Line Type"::Sale:
                exit('StandardAccent');
        end;
    end;

    procedure UpdateStatusText()
    var
        CollectLeviesTxt: Label 'Collect levies';
        CancelTxt: Label 'Cancel';
        SplitReceptionTxt: Label 'Split reception';
        SubmitTxt: Label 'Submit';
        ReceiveTxt: Label 'Receive';
    begin
        if RestackingType_G = RestackingType_G::Deliver then
            StatusText_G := SubmitTxt
        else
            StatusText_G := ReceiveTxt;

        if CollectDelivery_G then
            StatusText_G := StatusText_G + '-' + CollectLeviesTxt;

        if Cancel_G then
            StatusText_G := CancelTxt;

        if SplitReceive_G then
            StatusText_G := StatusText_G + '-' + SplitReceptionTxt;

        StatusText_G := '  ' + StatusText_G;

        case true of
            (RestackingType_G = RestackingType_G::Deliver) and not Cancel_G:
                StatusTextStyle_G := 'Favorable';
            (RestackingType_G = RestackingType_G::Receive) and not Cancel_G:
                StatusTextStyle_G := 'StrongAccent';
            Cancel_G:
                StatusTextStyle_G := 'Unfavorable';
            else
                StatusTextStyle_G := '';
        end;
    end;

    procedure LookupRestackingLines(Variant_P: Code[10])
    var
        InventoryRestacking_LT: Record "BET FN Inventory Rstkg Lns";
        TempInventoryRestacking_LTT: Record "BET FN Inventory Rstkg Lns" temporary;
    begin
        TempInventoryRestacking_LTT.Reset();
        TempInventoryRestacking_LTT.DeleteAll();

        InventoryRestacking_LT.Reset();
        InventoryRestacking_LT.SetCurrentKey("Item No.", "Variant Code", "To Location");
        InventoryRestacking_LT.SetRange("Item No.", Rec."Item No.");
        InventoryRestacking_LT.SetRange("Variant Code", Variant_P);
        InventoryRestacking_LT.SetRange("To Location", Rec."Location Code");
        if InventoryRestacking_LT.FindSet() then
                repeat
                    TempInventoryRestacking_LTT.Init();
                    TempInventoryRestacking_LTT := InventoryRestacking_LT;
                    TempInventoryRestacking_LTT.Insert();
                until InventoryRestacking_LT.Next() = 0;

        InventoryRestacking_LT.Reset();
        InventoryRestacking_LT.SetCurrentKey("Item No.", "Variant Code", "From Location");
        InventoryRestacking_LT.SetRange("Item No.", Rec."Item No.");
        InventoryRestacking_LT.SetRange("Variant Code", Variant_P);
        InventoryRestacking_LT.SetRange("From Location", Rec."Location Code");
        if InventoryRestacking_LT.FindSet() then
            repeat
                    TempInventoryRestacking_LTT.Init();
                TempInventoryRestacking_LTT := InventoryRestacking_LT;
                TempInventoryRestacking_LTT.Insert();
            until InventoryRestacking_LT.Next() = 0;

        Page.RunModal(0, TempInventoryRestacking_LTT);
    end;

    local procedure ProcessItemTracking()
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        InvRestackingLines2_LT: Record "BET FN Inventory Rstkg Lns";
        TempInvRestackingLines_LTT: Record "BET FN Inventory Rstkg Lns" temporary;
        Item_LT: Record Item;
        TempKeepinStockQuantities_LTT: Record "BET FN Keep In Stock Qties" temporary;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        EntryNo_L: Integer;
        IdentNo_L: Code[20];
        QtyToShip_L: Decimal;
    begin
        InvRestackingLines_LT.Reset();
        InvRestackingLines_LT.SetRange("User ID", UserId());
        if InvRestackingLines_LT.Find('-') then
                repeat
                    Item_LT.Get(InvRestackingLines_LT."Item No.");
                    if Item_LT."BET FN Identification Nos Type" in [Item_LT."BET FN Identification Nos Type"::"Single Ident", Item_LT."BET FN Identification Nos Type"::"Group Ident"] then begin
                        //Verteilung für Artikelvariante und Lagerort zusammen durchführen (falls Empfang aufgeteilt wurde)
                        if not TempKeepinStockQuantities_LTT.Get(InvRestackingLines_LT."Item No.", InvRestackingLines_LT."Variant Code", InvRestackingLines_LT."From Location", 0D) then begin
                            TempKeepinStockQuantities_LTT.Init();
                            TempKeepinStockQuantities_LTT."Item No." := InvRestackingLines_LT."Item No.";
                            TempKeepinStockQuantities_LTT."Variant Code" := InvRestackingLines_LT."Variant Code";
                            TempKeepinStockQuantities_LTT."Location Code" := InvRestackingLines_LT."From Location";
                            TempKeepinStockQuantities_LTT.Insert();

                            //Hole Bestand je Identnummer
                            TempInvRestackingLines_LTT.Reset();
                            TempInvRestackingLines_LTT.DeleteAll();
                            ItemLedgerEntry_LT.Reset();
                            ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
                            ItemLedgerEntry_LT.SetRange("Item No.", InvRestackingLines_LT."Item No.");
                            ItemLedgerEntry_LT.SetRange("Variant Code", InvRestackingLines_LT."Variant Code");
                            ItemLedgerEntry_LT.SetRange(Positive, true);
                            ItemLedgerEntry_LT.SetRange("Location Code", InvRestackingLines_LT."From Location");
                            ItemLedgerEntry_LT.SetFilter("Remaining Quantity", '>0');
                            if ItemLedgerEntry_LT.FindSet(false, false) then
                                    repeat
                                        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::"Single Ident" then
                                            IdentNo_L := ItemLedgerEntry_LT."Serial No."
                                        else
                                            IdentNo_L := ItemLedgerEntry_LT."Lot No.";
                                        TempInvRestackingLines_LTT.Reset();
                                        TempInvRestackingLines_LTT.SetRange("Item No.", InvRestackingLines_LT."Item No.");
                                        TempInvRestackingLines_LTT.SetRange("Ident No.", IdentNo_L);
                                        if TempInvRestackingLines_LTT.Find('-') then begin
                                            TempInvRestackingLines_LTT.Quantity += ItemLedgerEntry_LT."Remaining Quantity";
                                            TempInvRestackingLines_LTT.Modify();
                                        end else begin
                                            TempInvRestackingLines_LTT := InvRestackingLines_LT;
                                            EntryNo_L += 1;
                                            TempInvRestackingLines_LTT."Line No." := EntryNo_L;
                                            TempInvRestackingLines_LTT."Ident No." := IdentNo_L;
                                            TempInvRestackingLines_LTT.Quantity := ItemLedgerEntry_LT."Remaining Quantity";
                                            TempInvRestackingLines_LTT.Insert();
                                        end;
                                    until ItemLedgerEntry_LT.Next() = 0;

                            //Verarbeite alle Zeilen zu Lagerort Artikelvariante
                            TempInvRestackingLines_LTT.Reset();
                            TempInvRestackingLines_LTT.FindSet(true, false);
                                                                                                                                                                                             repeat
                                                                                                                                                                                                 InvRestackingLines2_LT.Reset();
                                                                                                                                                                                                 InvRestackingLines2_LT.SetCurrentKey("Item No.", "Variant Code", "From Location");
                                                                                                                                                                                                 InvRestackingLines2_LT.SetRange("Item No.", InvRestackingLines_LT."Item No.");
                                                                                                                                                                                                 InvRestackingLines2_LT.SetRange("Variant Code", InvRestackingLines_LT."Variant Code");
                                                                                                                                                                                                 InvRestackingLines2_LT.SetRange("From Location", InvRestackingLines_LT."From Location");
                                                                                                                                                                                                 InvRestackingLines2_LT.SetRange("Ident No.", '');
                                                                                                                                                                                                 if InvRestackingLines2_LT.FindSet(true, false) then
                                                                                                                                                                                                     repeat
                                                                                                                                                                                                             QtyToShip_L := InvRestackingLines2_LT.Quantity;
                                                                                                                                                                                                         if TempInvRestackingLines_LTT.Quantity >= QtyToShip_L then begin
                                                                                                                                                                                                             InvRestackingLines2_LT."Ident No." := TempInvRestackingLines_LTT."Ident No.";
                                                                                                                                                                                                             InvRestackingLines2_LT.Modify();
                                                                                                                                                                                                             TempInvRestackingLines_LTT.Quantity := TempInvRestackingLines_LTT.Quantity - QtyToShip_L;
                                                                                                                                                                                                             TempInvRestackingLines_LTT.Modify();
                                                                                                                                                                                                         end else begin
                                                                                                                                                                                                             InvRestackingLines2_LT."Ident No." := TempInvRestackingLines_LTT."Ident No.";
                                                                                                                                                                                                             InvRestackingLines2_LT.Quantity := TempInvRestackingLines_LTT.Quantity;
                                                                                                                                                                                                             InvRestackingLines2_LT.Modify();
                                                                                                                                                                                                             QtyToShip_L := QtyToShip_L - TempInvRestackingLines_LTT.Quantity;
                                                                                                                                                                                                             InvRestackingLines2_LT."Line No." := 0;
                                                                                                                                                                                                             InvRestackingLines2_LT.Quantity := QtyToShip_L;
                                                                                                                                                                                                             InvRestackingLines2_LT."Ident No." := '';
                                                                                                                                                                                                             InvRestackingLines2_LT.Insert(true);
                                                                                                                                                                                                             TempInvRestackingLines_LTT.Quantity := 0;
                                                                                                                                                                                                             TempInvRestackingLines_LTT.Modify();
                                                                                                                                                                                                         end;
                                                                                                                                                                                                     until (InvRestackingLines2_LT.Next() = 0) or (TempInvRestackingLines_LTT.Quantity = 0);
                                                                                                                                                                                             until (TempInvRestackingLines_LTT.Next() = 0) or InvRestackingLines2_LT.IsEmpty();
                        end;
                    end;
                until InvRestackingLines_LT.Next() = 0;
    end;

    procedure RegRestacking(ItemNo_P: Code[20]; var RegistrationNo_P: Code[20]) Result: Boolean
    var
        InvRestackingLines_LT: Record "BET FN Inventory Rstkg Lns";
        // TransferLine_LT: Record "Transfer Line";
        // Text001_L: Label '%1 from restacking existing for %2 %3 in %4 %5.';
        // TransferHeader_LT: Record "Transfer Header";
        // TransferHeaderTemp_LTT: Record "Transfer Header" temporary;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RegInvRestackingLines_LT: Record "BET FN Regd Invt Rstkg Lns";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        RegistrationNo_L: Code[20];
        FinishRestackingQst: Label 'Finish restacking?';
    begin
        Clear(Result);

        if not Confirm(FinishRestackingQst, false) then
            exit(Result);

        ProcessItemTracking();

        //...RM 20.02.2009
        /*noch nicht zu verwenden, bei Bedarf umbauen -> nicht pro Artikel
        if CreateTransferOrder_P then begin
          TransferLine_LT.Reset();
          TransferLine_LT.SetCurrentKey("Item No.","Variant Code");
          TransferLine_LT.SetRange("Item No.",ItemNo_P);
          TransferLine_LT.SetRange("Created from Restacking",true);
          if TransferLine_LT.FindFirst() then
            Error(Text001_L,TransferLine_LT.TABLECAPTION,TransferLine_LT.FIELDCAPTION("Item No."),ItemNo_P,
              TransferHeader_LT.TABLECAPTION,TransferLine_LT."Document No.");
        
          InvRestackingLines_LT.Reset();
          InvRestackingLines_LT.SetRange("Item No.",ItemNo_P);
          if InvRestackingLines_LT.Find('-') then begin
            repeat
        
              InvRestackingLines_LT.TestField("User ID",USERID);
        
              TransferHeaderTemp_LTT.Reset();
              TransferHeaderTemp_LTT.SetRange("Transfer-from Code",InvRestackingLines_LT."From Location");
              TransferHeaderTemp_LTT.SetRange("Transfer-to Code",InvRestackingLines_LT."To Location");
              if not TransferHeaderTemp_LTT.FindFirst() then begin
                TransferHeader_LT.Init();
                TransferHeader_LT."No." := '';
                TransferHeader_LT.Insert(true);
        
                TransferHeader_LT.Validate("Transfer-from Code",InvRestackingLines_LT."From Location");
                TransferHeader_LT.Validate("Transfer-to Code",InvRestackingLines_LT."To Location");
                TransferHeader_LT.Modify();
        
                TransferHeaderTemp_LTT.Init();
                TransferHeaderTemp_LTT.TRANSFERFIELDS(TransferHeader_LT);
                TransferHeaderTemp_LTT.Insert();
              end;
        
              TransferLine_LT.Reset();
              TransferLine_LT.SetRange("Document No.",TransferHeaderTemp_LTT."No.");
              TransferLine_LT.SetRange("Item No.",InvRestackingLines_LT."Item No.");
              TransferLine_LT.SetRange("Variant Code",InvRestackingLines_LT."Variant Code");
              if TransferLine_LT.FindFirst() then begin
                TransferLine_LT.Validate(Quantity,TransferLine_LT.Quantity + InvRestackingLines_LT.Quantity);
                TransferLine_LT.Modify();
              end else begin
                TransferLine_LT.Init();
                TransferLine_LT."Document No." := TransferHeaderTemp_LTT."No.";
                TransferLine_LT.Insert(true);
                TransferLine_LT.Validate("Item No.",InvRestackingLines_LT."Item No.");
                TransferLine_LT.Validate("Variant Code",InvRestackingLines_LT."Variant Code");
                TransferLine_LT.Validate(Quantity,TransferLine_LT.Quantity + InvRestackingLines_LT.Quantity);
                TransferLine_LT."Created from Restacking" := true;
                TransferLine_LT.Modify();
              end;
            until InvRestackingLines_LT.Next() = 0;
          end;
        end;
        */

        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Reg. Inv. Restacking Nos.");
        RegistrationNo_L := NoSeriesMgt_LC.GetNextNo(FashionSetup_LT."Reg. Inv. Restacking Nos.", WorkDate(), true);

        InvRestackingLines_LT.Reset();
        InvRestackingLines_LT.SetRange("User ID", UserId());
        if InvRestackingLines_LT.Find('-') then
                repeat
                    RegInvRestackingLines_LT.Init();
                    RegInvRestackingLines_LT.TransferFields(InvRestackingLines_LT);
                    Clear(RegInvRestackingLines_LT."Entry No.");
                    RegInvRestackingLines_LT."Registration No." := RegistrationNo_L;
                    RegInvRestackingLines_LT."Registration Date" := WorkDate();
                    RegInvRestackingLines_LT."Registration Time" := Time();
                    RegInvRestackingLines_LT.Quantity := InvRestackingLines_LT.Quantity;
                    RegInvRestackingLines_LT."Remaining Quantity" := InvRestackingLines_LT.Quantity;
                    RegInvRestackingLines_LT.Validate(Positive, true);
                    RegInvRestackingLines_LT.Validate(Open, true);
                    RegInvRestackingLines_LT.Insert(true);
                    InvRestackingLines_LT.Delete();
                until InvRestackingLines_LT.Next() = 0;

        Result := true;
        RegistrationNo_P := RegInvRestackingLines_LT."Registration No.";

        exit(Result);

    end;

    procedure PrintRegInventoryMatrix(PrintAsMail: Boolean; RegistrationNo_P: Code[20])
    begin
        Rec.PrintRegInventoryMatrix(PrintAsMail, RegistrationNo_P, '');
    end;

    procedure SetKeepInStockQuantities(ItemNo_P: Code[20]; ItemVariant_P: Code[10]; FromLocationCode_P: Code[10]; ToLocationCode_P: Code[10]; RedistributedQty_P: Decimal; RegistrationNo_P: Code[20])
    var
        KeepInStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();

        KeepInStockQuantities_LT.Reset();
        if KeepInStockQuantities_LT.Get(ItemVariant_P, ItemNo_P, FromLocationCode_P) then begin
            if ToLocationCode_P = FashionSetup_LT."Central Warehouse Retail" then
                KeepInStockQuantities_LT.Validate("Keep in Stock Quantity", 0)
            else
                KeepInStockQuantities_LT.Validate("Keep in Stock Quantity",
                                                  KeepInStockQuantities_LT."Keep in Stock Quantity" - RedistributedQty_P);

            KeepInStockQuantities_LT.Modify(true);
        end;

        if ToLocationCode_P <> FashionSetup_LT."Central Warehouse Retail" then begin
            KeepInStockQuantities_LT.Reset();
            if KeepInStockQuantities_LT.Get(ItemVariant_P, ItemNo_P, ToLocationCode_P) then begin
                KeepInStockQuantities_LT.Validate("Keep in Stock Quantity",
                                                  KeepInStockQuantities_LT."Keep in Stock Quantity" + RedistributedQty_P);

                KeepInStockQuantities_LT.Modify(true);
            end;
        end;
    end;
}

