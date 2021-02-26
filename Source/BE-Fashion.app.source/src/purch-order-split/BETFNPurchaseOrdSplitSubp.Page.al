/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
page 5407537 "BET FN Purchase Ord Split Subp"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Document No.", "Line No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = "BET FN Purchase Order Split Ln";

    layout
    {
        area(content)
        {
            group(Control71037)
            {
                ShowCaption = false;
                field(TotalQuantityOrderSplit; TotalQuantityOrderSplit_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity for the order split.';
                    Caption = 'Total Quantity Order Split';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
            }
            repeater(Control1)
            {
                FreezeColumn = Value41;
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Item Descritption"; Rec."Item Descritption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Planned Shipment Date"; Rec."Planned Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planned Shipment Date.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Realized Shipment Date"; Rec."Realized Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Shipment Date.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    StyleExpr = GeneralStyle_G;
                }
                field(Value41; ValueSet_G[41])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total quantity.';
                    BlankZero = true;
                    Caption = 'Total';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    begin
                        //PostValue(Rec,"Variant 1",ValueSet_G[1]);
                    end;
                }
                field(Value1; ValueSet_G[1])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 1.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 1");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable1_G;
                    StyleExpr = Style1_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 1", ValueSet_G[1]);
                    end;
                }
                field(Value2; ValueSet_G[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 2.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 2");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable2_G;
                    StyleExpr = Style2_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 2", ValueSet_G[2]);
                    end;
                }
                field(Value3; ValueSet_G[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 3.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 3");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable3_G;
                    StyleExpr = Style3_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 3", ValueSet_G[3]);
                    end;
                }
                field(Value4; ValueSet_G[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 4.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 4");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable4_G;
                    StyleExpr = Style4_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 4", ValueSet_G[4]);
                    end;
                }
                field(Value5; ValueSet_G[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 5.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 5");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable5_G;
                    StyleExpr = Style5_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 5", ValueSet_G[5]);
                    end;
                }
                field(Value6; ValueSet_G[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 6.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 6");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable6_G;
                    StyleExpr = Style6_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 6", ValueSet_G[6]);
                    end;
                }
                field(Value7; ValueSet_G[7])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 7.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 7");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable7_G;
                    StyleExpr = Style7_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 7", ValueSet_G[7]);
                    end;
                }
                field(Value8; ValueSet_G[8])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 8.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 8");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable8_G;
                    StyleExpr = Style8_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 8", ValueSet_G[8]);
                    end;
                }
                field(Value9; ValueSet_G[9])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 9.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 9");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable9_G;
                    StyleExpr = Style9_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 9", ValueSet_G[9]);
                    end;
                }
                field(Value10; ValueSet_G[10])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 10.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 10");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable10_G;
                    StyleExpr = Style10_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 10", ValueSet_G[10]);
                    end;
                }
                field(Value11; ValueSet_G[11])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 11.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 11");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable11_G;
                    StyleExpr = Style11_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 11", ValueSet_G[11]);
                    end;
                }
                field(Value12; ValueSet_G[12])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 12.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 12");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable12_G;
                    StyleExpr = Style12_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 12", ValueSet_G[12]);
                    end;
                }
                field(Value13; ValueSet_G[13])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 13.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 13");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable13_G;
                    StyleExpr = Style13_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 13", ValueSet_G[13]);
                    end;
                }
                field(Value14; ValueSet_G[14])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 14.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 14");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable14_G;
                    StyleExpr = Style14_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 14", ValueSet_G[14]);
                    end;
                }
                field(Value15; ValueSet_G[15])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 15.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 15");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable15_G;
                    StyleExpr = Style15_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 15", ValueSet_G[15]);
                    end;
                }
                field(Value16; ValueSet_G[16])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 16.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 16");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable16_G;
                    StyleExpr = Style16_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 16", ValueSet_G[16]);
                    end;
                }
                field(Value17; ValueSet_G[17])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 17.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 17");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable17_G;
                    StyleExpr = Style17_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 17", ValueSet_G[17]);
                    end;
                }
                field(Value18; ValueSet_G[18])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 18.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 18");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable18_G;
                    StyleExpr = Style18_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 18", ValueSet_G[18]);
                    end;
                }
                field(Value19; ValueSet_G[19])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 19.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 19");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable19_G;
                    StyleExpr = Style19_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 19", ValueSet_G[19]);
                    end;
                }
                field(Value20; ValueSet_G[20])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 20.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 20");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable20_G;
                    StyleExpr = Style20_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 20", ValueSet_G[20]);
                    end;
                }
                field(Value21; ValueSet_G[21])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 21.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 21");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable21_G;
                    StyleExpr = Style21_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 21", ValueSet_G[21]);
                    end;
                }
                field(Value22; ValueSet_G[22])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 22.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 22");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable22_G;
                    StyleExpr = Style22_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 22", ValueSet_G[22]);
                    end;
                }
                field(Value23; ValueSet_G[23])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 23.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 23");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable23_G;
                    StyleExpr = Style23_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 23", ValueSet_G[23]);
                    end;
                }
                field(Value24; ValueSet_G[24])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 24.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 24");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable24_G;
                    StyleExpr = Style24_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 24", ValueSet_G[24]);
                    end;
                }
                field(Value25; ValueSet_G[25])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 25.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 25");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable25_G;
                    StyleExpr = Style25_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 25", ValueSet_G[25]);
                    end;
                }
                field(Value26; ValueSet_G[26])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 26.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 26");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable26_G;
                    StyleExpr = Style26_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 26", ValueSet_G[26]);
                    end;
                }
                field(Value27; ValueSet_G[27])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 27.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 27");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable27_G;
                    StyleExpr = Style27_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 27", ValueSet_G[27]);
                    end;
                }
                field(Value28; ValueSet_G[28])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 28.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 28");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable28_G;
                    StyleExpr = Style28_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 28", ValueSet_G[28]);
                    end;
                }
                field(Value29; ValueSet_G[29])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 29.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 29");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable29_G;
                    StyleExpr = Style29_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 29", ValueSet_G[29]);
                    end;
                }
                field(Value30; ValueSet_G[30])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 30.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 30");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable30_G;
                    StyleExpr = Style30_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 30", ValueSet_G[30]);
                    end;
                }
                field(Value31; ValueSet_G[31])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 31.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 31");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable31_G;
                    StyleExpr = Style31_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 31", ValueSet_G[31]);
                    end;
                }
                field(Value32; ValueSet_G[32])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 32.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 32");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable32_G;
                    StyleExpr = Style32_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 32", ValueSet_G[32]);
                    end;
                }
                field(Value33; ValueSet_G[33])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 33.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 33");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable33_G;
                    StyleExpr = Style33_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 33", ValueSet_G[33]);
                    end;
                }
                field(Value34; ValueSet_G[34])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 34.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 34");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable34_G;
                    StyleExpr = Style34_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 34", ValueSet_G[34]);
                    end;
                }
                field(Value35; ValueSet_G[35])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 35.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 35");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable35_G;
                    StyleExpr = Style35_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 35", ValueSet_G[35]);
                    end;
                }
                field(Value36; ValueSet_G[36])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 36.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 36");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable36_G;
                    StyleExpr = Style36_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 36", ValueSet_G[36]);
                    end;
                }
                field(Value37; ValueSet_G[37])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 37.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 37");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable37_G;
                    StyleExpr = Style37_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 37", ValueSet_G[37]);
                    end;
                }
                field(Value38; ValueSet_G[38])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 38.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 38");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable38_G;
                    StyleExpr = Style38_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 38", ValueSet_G[38]);
                    end;
                }
                field(Value39; ValueSet_G[39])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 39.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 39");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable39_G;
                    StyleExpr = Style39_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 39", ValueSet_G[39]);
                    end;
                }
                field(Value40; ValueSet_G[40])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the size 40.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue(Rec."Item No.", Rec."Variant 40");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable40_G;
                    StyleExpr = Style40_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, Rec."Variant 40", ValueSet_G[40]);
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable();
        TotalQuantityOrderSplit_G := CalculateTotalSplitQuantity(Rec);
    end;

    trigger OnAfterGetRecord()
    begin
        OrderSplitMgt_GC.CalculateMatrixValues(Rec, ValueSet_G);
        SetHideValue();
        SetGeneralStyle();
        SetSizeStyle();
    end;

    var
        OrderSplitMgt_GC: Codeunit "BET FN Purchase Order Spt Mgt";
        ValueSet_G: array[41] of Decimal;
        HideValue_G: Boolean;
        GeneralStyle_G: Text;
        TotalQuantityOrderSplit_G: Decimal;
        Style1_G: Text;
        Style2_G: Text;
        Style3_G: Text;
        Style4_G: Text;
        Style5_G: Text;
        Style6_G: Text;
        Style7_G: Text;
        Style8_G: Text;
        Style9_G: Text;
        Style10_G: Text;
        Style11_G: Text;
        Style12_G: Text;
        Style13_G: Text;
        Style14_G: Text;
        Style15_G: Text;
        Style16_G: Text;
        Style17_G: Text;
        Style18_G: Text;
        Style19_G: Text;
        Style20_G: Text;
        Style21_G: Text;
        Style22_G: Text;
        Style23_G: Text;
        Style24_G: Text;
        Style25_G: Text;
        Style26_G: Text;
        Style27_G: Text;
        Style28_G: Text;
        Style29_G: Text;
        Style30_G: Text;
        Style31_G: Text;
        Style32_G: Text;
        Style33_G: Text;
        Style34_G: Text;
        Style35_G: Text;
        Style36_G: Text;
        Style37_G: Text;
        Style38_G: Text;
        Style39_G: Text;
        Style40_G: Text;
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
        Editable11_G: Boolean;
        Editable12_G: Boolean;
        Editable13_G: Boolean;
        Editable14_G: Boolean;
        Editable15_G: Boolean;
        Editable16_G: Boolean;
        Editable17_G: Boolean;
        Editable18_G: Boolean;
        Editable19_G: Boolean;
        Editable20_G: Boolean;
        Editable21_G: Boolean;
        Editable22_G: Boolean;
        Editable23_G: Boolean;
        Editable24_G: Boolean;
        Editable25_G: Boolean;
        Editable26_G: Boolean;
        Editable27_G: Boolean;
        Editable28_G: Boolean;
        Editable29_G: Boolean;
        Editable30_G: Boolean;
        Editable31_G: Boolean;
        Editable32_G: Boolean;
        Editable33_G: Boolean;
        Editable34_G: Boolean;
        Editable35_G: Boolean;
        Editable36_G: Boolean;
        Editable37_G: Boolean;
        Editable38_G: Boolean;
        Editable39_G: Boolean;
        Editable40_G: Boolean;

    [Scope('OnPrem')]
    procedure PostValue(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; NewValue_P: Decimal)
    var
        NegativeValuesNotAllowedErr: Label 'Negative values are not allowed.';
    begin
        case Rec."Line Type" of
            Rec."Line Type"::"Quantity for Split Order",
            Rec."Line Type"::"Outst. Quantity in Source Purchase Order":
                begin
                    if NewValue_P < 0 then
                        Error(NegativeValuesNotAllowedErr);

                    OrderSplitMgt_GC.SaveValueFromMatrix(PurchaseOrderSplitLine_PT, Variant_P, NewValue_P);
                    CurrPage.Update();
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetCaptionClassValue(ItemNo_P: Code[20]; VariantCode_P: Code[10]): Text[50]
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if ItemVariant_LT.Get(ItemNo_P, VariantCode_P) then
            exit('3,' + ItemVariant_LT."BET FN Size");

        exit(' ');
    end;

    [Scope('OnPrem')]
    procedure SetHideValue()
    begin
        HideValue_G := Rec."Line Type" in [Rec."Line Type"::"Possible Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order", Rec."Line Type"::Separator]
    end;

    [Scope('OnPrem')]
    procedure SetEditable()
    begin
        Editable1_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 1") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 1") and
                       (not Rec.Finished);

        Editable2_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 2") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 2") and
                       (not Rec.Finished);

        Editable3_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 3") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 3") and
                       (not Rec.Finished);

        Editable4_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 4") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 4") and
                       (not Rec.Finished);

        Editable5_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 5") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 5") and
                       (not Rec.Finished);

        Editable6_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 6") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 6") and
                       (not Rec.Finished);

        Editable7_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 7") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 7") and
                       (not Rec.Finished);

        Editable8_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 8") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 8") and
                       (not Rec.Finished);

        Editable9_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 9") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 9") and
                       (not Rec.Finished);

        Editable10_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 10") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 10") and
                        (not Rec.Finished);

        Editable11_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 11") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 11") and
                        (not Rec.Finished);

        Editable12_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 12") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 12") and
                        (not Rec.Finished);

        Editable13_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 13") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 13") and
                        (not Rec.Finished);

        Editable14_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 14") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 14") and
                        (not Rec.Finished);

        Editable15_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 15") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 15") and
                        (not Rec.Finished);

        Editable16_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 16") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 16") and
                        (not Rec.Finished);

        Editable17_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 17") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 17") and
                        (not Rec.Finished);

        Editable19_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 18") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 18") and
                        (not Rec.Finished);

        Editable18_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 19") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 19") and
                        (not Rec.Finished);

        Editable20_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 20") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 20") and
                        (not Rec.Finished);

        Editable21_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 21") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 21") and
                        (not Rec.Finished);

        Editable22_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 22") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 22") and
                        (not Rec.Finished);

        Editable23_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 23") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 23") and
                        (not Rec.Finished);

        Editable24_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 24") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 24") and
                        (not Rec.Finished);

        Editable25_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 25") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 25") and
                        (not Rec.Finished);

        Editable26_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 26") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 26") and
                        (not Rec.Finished);

        Editable27_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 27") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 27") and
                        (not Rec.Finished);

        Editable28_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 28") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 28") and
                        (not Rec.Finished);

        Editable29_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 29") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 29") and
                        (not Rec.Finished);

        Editable30_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 30") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 30") and
                        (not Rec.Finished);

        Editable31_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 31") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 31") and
                        (not Rec.Finished);

        Editable32_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 32") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 32") and
                        (not Rec.Finished);

        Editable33_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 33") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 33") and
                        (not Rec.Finished);

        Editable34_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 34") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 34") and
                        (not Rec.Finished);

        Editable35_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 35") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 35") and
                        (not Rec.Finished);

        Editable36_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 36") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 36") and
                        (not Rec.Finished);

        Editable37_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 37") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 37") and
                        (not Rec.Finished);

        Editable38_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 38") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 38") and
                        (not Rec.Finished);

        Editable39_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 39") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 39") and
                        (not Rec.Finished);

        Editable40_G := (Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists(Rec."Item No.", Rec."Variant 40") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder(Rec."Source Document No.", Rec."Item No.", Rec."Variant 40") and
                        (not Rec.Finished);

    end;

    [Scope('OnPrem')]
    procedure SetGeneralStyle()
    begin
        GeneralStyle_G := 'Standard';

        if Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::Separator] then
            GeneralStyle_G := 'Strong';
    end;

    [Scope('OnPrem')]
    procedure SetSizeStyle()
    begin
        Style1_G := 'Standard';
        Style2_G := 'Standard';
        Style3_G := 'Standard';
        Style4_G := 'Standard';
        Style5_G := 'Standard';
        Style6_G := 'Standard';
        Style7_G := 'Standard';
        Style8_G := 'Standard';
        Style9_G := 'Standard';
        Style10_G := 'Standard';
        Style11_G := 'Standard';
        Style12_G := 'Standard';
        Style13_G := 'Standard';
        Style14_G := 'Standard';
        Style15_G := 'Standard';
        Style16_G := 'Standard';
        Style17_G := 'Standard';
        Style18_G := 'Standard';
        Style19_G := 'Standard';
        Style20_G := 'Standard';
        Style21_G := 'Standard';
        Style22_G := 'Standard';
        Style23_G := 'Standard';
        Style24_G := 'Standard';
        Style25_G := 'Standard';
        Style26_G := 'Standard';
        Style27_G := 'Standard';
        Style28_G := 'Standard';
        Style29_G := 'Standard';
        Style30_G := 'Standard';
        Style31_G := 'Standard';
        Style32_G := 'Standard';
        Style33_G := 'Standard';
        Style34_G := 'Standard';
        Style35_G := 'Standard';
        Style36_G := 'Standard';
        Style37_G := 'Standard';
        Style38_G := 'Standard';
        Style39_G := 'Standard';
        Style40_G := 'Standard';

        if Rec."Line Type" in [Rec."Line Type"::"Quantity for Split Order", Rec."Line Type"::Separator] then begin
            Style1_G := 'Unfavorable';
            Style2_G := 'Unfavorable';
            Style3_G := 'Unfavorable';
            Style4_G := 'Unfavorable';
            Style5_G := 'Unfavorable';
            Style6_G := 'Unfavorable';
            Style7_G := 'Unfavorable';
            Style8_G := 'Unfavorable';
            Style9_G := 'Unfavorable';
            Style10_G := 'Unfavorable';
            Style11_G := 'Unfavorable';
            Style12_G := 'Unfavorable';
            Style13_G := 'Unfavorable';
            Style14_G := 'Unfavorable';
            Style15_G := 'Unfavorable';
            Style16_G := 'Unfavorable';
            Style17_G := 'Unfavorable';
            Style18_G := 'Unfavorable';
            Style19_G := 'Unfavorable';
            Style20_G := 'Unfavorable';
            Style21_G := 'Unfavorable';
            Style22_G := 'Unfavorable';
            Style23_G := 'Unfavorable';
            Style24_G := 'Unfavorable';
            Style25_G := 'Unfavorable';
            Style26_G := 'Unfavorable';
            Style27_G := 'Unfavorable';
            Style28_G := 'Unfavorable';
            Style29_G := 'Unfavorable';
            Style30_G := 'Unfavorable';
            Style31_G := 'Unfavorable';
            Style32_G := 'Unfavorable';
            Style33_G := 'Unfavorable';
            Style34_G := 'Unfavorable';
            Style35_G := 'Unfavorable';
            Style36_G := 'Unfavorable';
            Style37_G := 'Unfavorable';
            Style38_G := 'Unfavorable';
            Style39_G := 'Unfavorable';
            Style40_G := 'Unfavorable';
        end;
    end;

    [Scope('OnPrem')]
    procedure CalculateTotalSplitQuantity(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"): Decimal
    var
        PurchaseOrderSplitEntry_LT: Record "BET FN Purchase Order Spt Ent";
    begin
        PurchaseOrderSplitEntry_LT.Reset();
        PurchaseOrderSplitEntry_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        PurchaseOrderSplitEntry_LT.SetRange("Document No.", PurchaseOrderSplitLine_PT."Document No.");
        if not PurchaseOrderSplitEntry_LT.IsEmpty() then
            PurchaseOrderSplitEntry_LT.CalcSums(Quantity);

        exit(PurchaseOrderSplitEntry_LT.Quantity);
    end;
}

