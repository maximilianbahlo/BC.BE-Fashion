namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Inventory.Item;

page 5594139 "Dispo NOS Matrix"
{
    ApplicationArea = All;
    Caption = 'Dispo NOS Matrix';
    PageType = ListPart;
    SourceTable = "Dispo NOS Matrix";
    UsageCategory = None;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTableTemporary = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                FreezeColumn = "Customer No.";
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                }
                field("Line Type"; Rec."Line Type")
                {
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                }
                field("Item No 2"; Rec."Item No 2")
                {
                    Editable = false;
                    HideValue = HideValue;
                    Visible = ItemNo2Visible;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Editable = false;
                    HideValue = HideValue;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Editable = false;
                    HideValue = HideValue;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Editable = false;
                    HideValue = HideValue;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                    HideValue = HideValue;
                    Visible = SizeVisible;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                    HideValue = HideValue;
                    Visible = SizeVisible;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Editable = false;
                    HideValue = HideValue;
                    Visible = ShowCustomerLines;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    Editable = false;
                    Visible = ShowCustomerLines;
                    StyleExpr = LineStyle;
                }
                field(Factor; ValueArray[99])
                {
                    Caption = 'Factor';
                    ToolTip = 'Specifies the factor.';
                    Editable = FactorIsEditable;
                    BlankZero = true;
                    StyleExpr = StylePlanFactor;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 99, ValueArray[99]);
                    end;
                }
                field(ValueArray_1; ValueArray[1])
                {
                    ToolTip = 'Specifies the value for column 1.';
                    Editable = CellIsEditable01;
                    BlankZero = false;
                    HideValue = CellHideValue01;
                    CaptionClass = CaptionArray[1];
                    DrillDown = true;
                    Enabled = CellIsEnabled;
                    StyleExpr = LineStyle01;
                    DecimalPlaces = 0 : 0;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(1);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 1, ValueArray[1]);
                    end;
                }
                field(ValueArray_2; ValueArray[2])
                {
                    ToolTip = 'Specifies the value for column 2.';
                    Editable = CellIsEditable02;
                    BlankZero = false;
                    HideValue = CellHideValue02;
                    CaptionClass = CaptionArray[2];
                    StyleExpr = LineStyle02;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(2);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 2, ValueArray[2]);
                    end;
                }
                field(ValueArray_3; ValueArray[3])
                {
                    ToolTip = 'Specifies the value for column 3.';
                    Editable = CellIsEditable03;
                    BlankZero = false;
                    HideValue = CellHideValue03;
                    CaptionClass = CaptionArray[3];
                    StyleExpr = LineStyle03;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(3);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 3, ValueArray[3]);
                    end;
                }
                field(ValueArray_4; ValueArray[4])
                {
                    ToolTip = 'Specifies the value for column 4.';
                    Editable = CellIsEditable04;
                    BlankZero = false;
                    HideValue = CellHideValue04;
                    CaptionClass = CaptionArray[4];
                    StyleExpr = LineStyle04;
                    Visible = Col04Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(4);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 4, ValueArray[4]);
                    end;
                }
                field(ValueArray_5; ValueArray[5])
                {
                    ToolTip = 'Specifies the value for column 5.';
                    Editable = CellIsEditable05;
                    BlankZero = false;
                    HideValue = CellHideValue05;
                    CaptionClass = CaptionArray[5];
                    StyleExpr = LineStyle05;
                    Visible = Col05Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(5);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 5, ValueArray[5]);
                    end;
                }
                field(ValueArray_6; ValueArray[6])
                {
                    ToolTip = 'Specifies the value for column 6.';
                    Editable = CellIsEditable06;
                    BlankZero = false;
                    HideValue = CellHideValue06;
                    CaptionClass = CaptionArray[6];
                    StyleExpr = LineStyle06;
                    Visible = Col06Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(6);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 6, ValueArray[6]);
                    end;

                }
                field(ValueArray_7; ValueArray[7])
                {
                    ToolTip = 'Specifies the value for column 7.';
                    Editable = CellIsEditable07;
                    BlankZero = false;
                    HideValue = CellHideValue07;
                    CaptionClass = CaptionArray[7];
                    StyleExpr = LineStyle07;
                    Visible = Col07Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(7);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 7, ValueArray[7]);
                    end;
                }
                field(ValueArray_8; ValueArray[8])
                {
                    ToolTip = 'Specifies the value for column 8.';
                    Editable = CellIsEditable08;
                    BlankZero = false;
                    HideValue = CellHideValue08;
                    CaptionClass = CaptionArray[8];
                    StyleExpr = LineStyle08;
                    Visible = Col08Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(8);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 8, ValueArray[8]);
                    end;
                }
                field(ValueArray_9; ValueArray[9])
                {
                    ToolTip = 'Specifies the value for column 9.';
                    Editable = CellIsEditable09;
                    BlankZero = false;
                    HideValue = CellHideValue09;
                    CaptionClass = CaptionArray[9];
                    StyleExpr = LineStyle09;
                    Visible = Col09Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(9);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 9, ValueArray[9]);
                    end;
                }
                field(ValueArray_10; ValueArray[10])
                {
                    ToolTip = 'Specifies the value for column 10.';
                    Editable = CellIsEditable10;
                    BlankZero = false;
                    HideValue = CellHideValue10;
                    CaptionClass = CaptionArray[10];
                    StyleExpr = LineStyle10;
                    Visible = Col10Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(10);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 10, ValueArray[10]);
                    end;
                }
                field(ValueArray_11; ValueArray[11])
                {
                    ToolTip = 'Specifies the value for column 11.';
                    Editable = CellIsEditable11;
                    BlankZero = false;
                    HideValue = CellHideValue11;
                    CaptionClass = CaptionArray[11];
                    StyleExpr = LineStyle11;
                    Visible = Col11Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(11);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 11, ValueArray[11]);
                    end;
                }
                field(ValueArray_12; ValueArray[12])
                {
                    ToolTip = 'Specifies the value for column 12.';
                    Editable = CellIsEditable12;
                    BlankZero = false;
                    HideValue = CellHideValue12;
                    CaptionClass = CaptionArray[12];
                    StyleExpr = LineStyle12;
                    Visible = Col12Visible;
                    DecimalPlaces = 0 : 0;
                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(12);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 12, ValueArray[12]);
                    end;
                }
                field(ValueArray_13; ValueArray[13])
                {
                    ToolTip = 'Specifies the value for column 13.';
                    Editable = CellIsEditable13;
                    BlankZero = false;
                    HideValue = CellHideValue13;
                    CaptionClass = CaptionArray[13];
                    StyleExpr = LineStyle13;
                    Visible = Col13Visible;
                    DecimalPlaces = 0 : 0;
                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(13);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 13, ValueArray[13]);
                    end;
                }
                field(ValueArray_14; ValueArray[14])
                {
                    ToolTip = 'Specifies the value for column 14.';
                    Editable = CellIsEditable14;
                    BlankZero = false;
                    HideValue = CellHideValue14;
                    CaptionClass = CaptionArray[14];
                    StyleExpr = LineStyle14;
                    Visible = WeeksCol14Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(14);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 14, ValueArray[14]);
                    end;
                }
                field(ValueArray_15; ValueArray[15])
                {
                    ToolTip = 'Specifies the value for column 15.';
                    Editable = CellIsEditable15;
                    BlankZero = false;
                    HideValue = CellHideValue15;
                    CaptionClass = CaptionArray[15];
                    StyleExpr = LineStyle15;
                    Visible = WeeksCol15Visible;
                    DecimalPlaces = 0 : 0;
                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(15);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 15, ValueArray[15]);
                    end;
                }
                field(ValueArray_16; ValueArray[16])
                {
                    ToolTip = 'Specifies the value for column 16.';
                    Editable = CellIsEditable16;
                    BlankZero = false;
                    HideValue = CellHideValue16;
                    CaptionClass = CaptionArray[16];
                    StyleExpr = LineStyle16;
                    Visible = WeeksCol16Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(16);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 16, ValueArray[16]);
                    end;
                }
                field(ValueArray_17; ValueArray[17])
                {
                    ToolTip = 'Specifies the value for column 17.';
                    Editable = CellIsEditable17;
                    BlankZero = false;
                    HideValue = CellHideValue17;
                    CaptionClass = CaptionArray[17];
                    StyleExpr = LineStyle17;
                    Visible = WeeksCol17Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(17);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 17, ValueArray[17]);
                    end;
                }
                field(ValueArray_18; ValueArray[18])
                {
                    ToolTip = 'Specifies the value for column 18.';
                    Editable = CellIsEditable18;
                    BlankZero = false;
                    HideValue = CellHideValue18;
                    CaptionClass = CaptionArray[18];
                    StyleExpr = LineStyle18;
                    Visible = WeeksCol18Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(18);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 18, ValueArray[18]);
                    end;
                }
                field(ValueArray_19; ValueArray[19])
                {
                    ToolTip = 'Specifies the value for column 19.';
                    Editable = CellIsEditable19;
                    BlankZero = false;
                    HideValue = CellHideValue19;
                    CaptionClass = CaptionArray[19];
                    StyleExpr = LineStyle19;
                    Visible = WeeksCol19Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(19);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 19, ValueArray[19]);
                    end;
                }
                field(ValueArray_20; ValueArray[20])
                {
                    ToolTip = 'Specifies the value for column 20.';
                    Editable = CellIsEditable20;
                    BlankZero = false;
                    HideValue = CellHideValue20;
                    CaptionClass = CaptionArray[20];
                    StyleExpr = LineStyle20;
                    Visible = WeeksCol20Visible;
                    DecimalPlaces = 0 : 0;
                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(20);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 20, ValueArray[20]);
                    end;
                }
                field(ValueArray_21; ValueArray[21])
                {
                    ToolTip = 'Specifies the value for column 21.';
                    Editable = CellIsEditable21;
                    BlankZero = false;
                    HideValue = CellHideValue21;
                    CaptionClass = CaptionArray[21];
                    StyleExpr = LineStyle21;
                    Visible = WeeksCol21Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(21);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 21, ValueArray[21]);
                    end;
                }
                field(ValueArray_22; ValueArray[22])
                {
                    ToolTip = 'Specifies the value for column 22.';
                    Editable = CellIsEditable22;
                    BlankZero = false;
                    HideValue = CellHideValue22;
                    CaptionClass = CaptionArray[22];
                    StyleExpr = LineStyle22;
                    Visible = WeeksCol22Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(22);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 22, ValueArray[22]);
                    end;
                }
                field(ValueArray_23; ValueArray[23])
                {
                    ToolTip = 'Specifies the value for column 23.';
                    Editable = CellIsEditable23;
                    BlankZero = false;
                    HideValue = CellHideValue23;
                    CaptionClass = CaptionArray[23];
                    StyleExpr = LineStyle23;
                    Visible = WeeksCol23Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(23);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 23, ValueArray[23]);
                    end;
                }
                field(ValueArray_24; ValueArray[24])
                {
                    ToolTip = 'Specifies the value for column 24.';
                    Editable = CellIsEditable24;
                    BlankZero = false;
                    HideValue = CellHideValue24;
                    CaptionClass = CaptionArray[24];
                    StyleExpr = LineStyle24;
                    Visible = WeeksCol24Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(24);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 24, ValueArray[24]);
                    end;
                }
                field(ValueArray_25; ValueArray[25])
                {
                    ToolTip = 'Specifies the value for column 25.';
                    Editable = CellIsEditable25;
                    BlankZero = false;
                    HideValue = CellHideValue25;
                    CaptionClass = CaptionArray[25];
                    StyleExpr = LineStyle25;
                    Visible = WeeksCol25Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(25);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 25, ValueArray[25]);
                    end;
                }
                field(ValueArray_26; ValueArray[26])
                {
                    ToolTip = 'Specifies the value for column 26.';
                    Editable = CellIsEditable26;
                    BlankZero = false;
                    HideValue = CellHideValue26;
                    CaptionClass = CaptionArray[26];
                    StyleExpr = LineStyle26;
                    Visible = WeeksCol26Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(26);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 26, ValueArray[26]);
                    end;
                }
                field(ValueArray_27; ValueArray[27])
                {
                    ToolTip = 'Specifies the value for column 27.';
                    Editable = CellIsEditable27;
                    BlankZero = false;
                    HideValue = CellHideValue27;
                    CaptionClass = CaptionArray[27];
                    StyleExpr = LineStyle27;
                    Visible = WeeksCol27Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(27);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 27, ValueArray[27]);
                    end;
                }
                field(ValueArray_28; ValueArray[28])
                {
                    ToolTip = 'Specifies the value for column 28.';
                    Editable = CellIsEditable28;
                    BlankZero = false;
                    HideValue = CellHideValue28;
                    CaptionClass = CaptionArray[28];
                    StyleExpr = LineStyle28;
                    Visible = WeeksCol28Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(28);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 28, ValueArray[28]);
                    end;
                }
                field(ValueArray_29; ValueArray[29])
                {
                    ToolTip = 'Specifies the value for column 29.';
                    Editable = CellIsEditable29;
                    BlankZero = false;
                    HideValue = CellHideValue29;
                    CaptionClass = CaptionArray[29];
                    StyleExpr = LineStyle29;
                    Visible = WeeksCol29Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(29);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 29, ValueArray[29]);
                    end;
                }
                field(ValueArray_30; ValueArray[30])
                {
                    ToolTip = 'Specifies the value for column 30.';
                    Editable = CellIsEditable30;
                    BlankZero = false;
                    HideValue = CellHideValue30;
                    CaptionClass = CaptionArray[30];
                    StyleExpr = LineStyle30;
                    Visible = WeeksCol30Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(30);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 30, ValueArray[30]);
                    end;
                }
                field(ValueArray_31; ValueArray[31])
                {
                    ToolTip = 'Specifies the value for column 31.';
                    Editable = CellIsEditable31;
                    BlankZero = false;
                    HideValue = CellHideValue31;
                    CaptionClass = CaptionArray[31];
                    StyleExpr = LineStyle31;
                    Visible = WeeksCol31Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(31);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 31, ValueArray[31]);
                    end;
                }
                field(ValueArray_32; ValueArray[32])
                {
                    ToolTip = 'Specifies the value for column 32.';
                    Editable = CellIsEditable32;
                    BlankZero = false;
                    HideValue = CellHideValue32;
                    CaptionClass = CaptionArray[32];
                    StyleExpr = LineStyle32;
                    Visible = WeeksCol32Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(32);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 32, ValueArray[32]);
                    end;
                }
                field(ValueArray_33; ValueArray[33])
                {
                    ToolTip = 'Specifies the value for column 33.';
                    Editable = CellIsEditable33;
                    BlankZero = false;
                    HideValue = CellHideValue33;
                    CaptionClass = CaptionArray[33];
                    StyleExpr = LineStyle33;
                    Visible = WeeksCol33Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(33);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 33, ValueArray[33]);
                    end;
                }
                field(ValueArray_34; ValueArray[34])
                {
                    ToolTip = 'Specifies the value for column 34.';
                    Editable = CellIsEditable34;
                    BlankZero = false;
                    HideValue = CellHideValue34;
                    CaptionClass = CaptionArray[34];
                    StyleExpr = LineStyle34;
                    Visible = WeeksCol34Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(34);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 34, ValueArray[34]);
                    end;
                }
                field(ValueArray_35; ValueArray[35])
                {
                    ToolTip = 'Specifies the value for column 35.';
                    Editable = CellIsEditable35;
                    BlankZero = false;
                    HideValue = CellHideValue35;
                    CaptionClass = CaptionArray[35];
                    StyleExpr = LineStyle35;
                    Visible = WeeksCol35Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(35);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 35, ValueArray[35]);
                    end;
                }
                field(ValueArray_36; ValueArray[36])
                {
                    ToolTip = 'Specifies the value for column 36.';
                    Editable = CellIsEditable36;
                    BlankZero = false;
                    HideValue = CellHideValue36;
                    CaptionClass = CaptionArray[36];
                    StyleExpr = LineStyle36;
                    Visible = WeeksCol36Visible;
                    DecimalPlaces = 0 : 0;

                    DrillDown = true;
                    Enabled = CellIsEnabled;

                    trigger OnDrillDown()
                    begin
                        LookupColumnDetails(36);
                    end;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 36, ValueArray[36]);
                    end;
                }
                field(ValueArray_100; ValueArray[100])
                {
                    Caption = 'Total';
                    ToolTip = 'Specifies the sum over the displayed periods. For opening and closing inventory, this is the average per period, displayed in whole pieces, not the final period''s balance.';
                    Style = Strong;
                    StyleExpr = true;
                    BlankZero = false;
                    HideValue = HideTotalValue;
                    Editable = false;
                    DecimalPlaces = 0 : 0;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(LineGroup)
            {
                Caption = '&Line';

                action(CalcLotSizeAction)
                {
                    ApplicationArea = All;
                    Caption = 'Calc. Lot Size';
                    Image = Calculate;
                    ToolTip = 'Calculates the lot size for the current line.';
                    Visible = false;

                    trigger OnAction()
                    begin
                        CalcLotSize();
                    end;
                }
                action(ShowItemCardAction)
                {
                    ApplicationArea = All;
                    Caption = 'Show Item Card';
                    Image = Item;
                    ToolTip = 'Opens the item card for the current item.';
                    RunObject = page "Item Card";
                    RunPageLink = "No." = field("Item No.");
                }
                separator(Sep1)
                {
                }
                action(CopyLineCorrectionsAction)
                {
                    ApplicationArea = All;
                    Caption = 'Copy Line Corrections Forward';
                    Image = Copy;
                    ToolTip = 'Copies the selected planning line correction to all following periods in this document.';
                    Enabled = CanCopyLineCorrections;

                    trigger OnAction()
                    begin
                        CopyCorrections(false);
                    end;
                }
                action(CopyAllCorrectionsAction)
                {
                    ApplicationArea = All;
                    Caption = 'Copy All Corrections Forward';
                    Image = Copy;
                    ToolTip = 'Copies each planning line own nonzero correction to all following periods, including lines hidden by matrix filters.';
                    Enabled = CanCopyAllCorrections;

                    trigger OnAction()
                    begin
                        CopyCorrections(true);
                    end;
                }
                action(RestoreAutomaticPlanOrderAction)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Plan Order';
                    Image = Recalculate;
                    ToolTip = 'Calculates a purchase quantity once for the selected planning line and period. Later recalculations do not increase it automatically. Processed periods remain protected.';
                    Enabled = CanRestoreAutomaticPlanOrder;

                    trigger OnAction()
                    begin
                        RestoreAutomaticPlanOrder();
                    end;
                }
                action(CreatePurchOrderAction)
                {
                    ApplicationArea = All;
                    Caption = 'Create Purchase Order';
                    Image = CreateDocument;
                    ToolTip = 'Creates a purchase order for the selected period. Click on a period column first to select it.';
                    ShortcutKey = 'Ctrl+O';

                    trigger OnAction()
                    begin
                        CreateOrderForSelectedPeriod();
                    end;
                }
                action(ResetFiltersAction)
                {
                    ApplicationArea = All;
                    Caption = 'Reset filters';
                    Image = ClearFilter;
                    ToolTip = 'Resets all filters on the matrix.';
                    ShortcutKey = 'Ctrl+R';

                    trigger OnAction()
                    begin
                        ResetFilters();
                    end;
                }
            }
        }
    }

    var
        GlobalDispoNOSHeader: Record "Dispo NOS Header";
        GlobalPlanningSetup: Record "BET FN Planning Setup";
        GlobalDocumentNo: Code[20];
        ShowCustomerLines: Boolean;
        HideZeroValues: Boolean;
        HideTotalValue: Boolean;
        CellHideValueArray: array[36] of Boolean;
        CellHideValue01: Boolean;
        CellHideValue02: Boolean;
        CellHideValue03: Boolean;
        CellHideValue04: Boolean;
        CellHideValue05: Boolean;
        CellHideValue06: Boolean;
        CellHideValue07: Boolean;
        CellHideValue08: Boolean;
        CellHideValue09: Boolean;
        CellHideValue10: Boolean;
        CellHideValue11: Boolean;
        CellHideValue12: Boolean;
        CellHideValue13: Boolean;
        CellHideValue14: Boolean;
        CellHideValue15: Boolean;
        CellHideValue16: Boolean;
        CellHideValue17: Boolean;
        CellHideValue18: Boolean;
        CellHideValue19: Boolean;
        CellHideValue20: Boolean;
        CellHideValue21: Boolean;
        CellHideValue22: Boolean;
        CellHideValue23: Boolean;
        CellHideValue24: Boolean;
        CellHideValue25: Boolean;
        CellHideValue26: Boolean;
        CellHideValue27: Boolean;
        CellHideValue28: Boolean;
        CellHideValue29: Boolean;
        CellHideValue30: Boolean;
        CellHideValue31: Boolean;
        CellHideValue32: Boolean;
        CellHideValue33: Boolean;
        CellHideValue34: Boolean;
        CellHideValue35: Boolean;
        CellHideValue36: Boolean;
        ValueArray: array[100] of Decimal;
        StartDateArray: array[100] of Date;
        LineStyle: Text;
        StylePlanFactor: Text;
        LineStyleArray: array[36] of Text;
        LineStyle01: Text;
        LineStyle02: Text;
        LineStyle03: Text;
        LineStyle04: Text;
        LineStyle05: Text;
        LineStyle06: Text;
        LineStyle07: Text;
        LineStyle08: Text;
        LineStyle09: Text;
        LineStyle10: Text;
        LineStyle11: Text;
        LineStyle12: Text;
        LineStyle13: Text;
        LineStyle14: Text;
        LineStyle15: Text;
        LineStyle16: Text;
        LineStyle17: Text;
        LineStyle18: Text;
        LineStyle19: Text;
        LineStyle20: Text;
        LineStyle21: Text;
        LineStyle22: Text;
        LineStyle23: Text;
        LineStyle24: Text;
        LineStyle25: Text;
        LineStyle26: Text;
        LineStyle27: Text;
        LineStyle28: Text;
        LineStyle29: Text;
        LineStyle30: Text;
        LineStyle31: Text;
        LineStyle32: Text;
        LineStyle33: Text;
        LineStyle34: Text;
        LineStyle35: Text;
        LineStyle36: Text;
        IsEditable: Boolean;
        CellIsEditableArray: array[36] of Boolean;
        CellIsEditable01: Boolean;
        CellIsEditable02: Boolean;
        CellIsEditable03: Boolean;
        CellIsEditable04: Boolean;
        CellIsEditable05: Boolean;
        CellIsEditable06: Boolean;
        CellIsEditable07: Boolean;
        CellIsEditable08: Boolean;
        CellIsEditable09: Boolean;
        CellIsEditable10: Boolean;
        CellIsEditable11: Boolean;
        CellIsEditable12: Boolean;
        CellIsEditable13: Boolean;
        CellIsEditable14: Boolean;
        CellIsEditable15: Boolean;
        CellIsEditable16: Boolean;
        CellIsEditable17: Boolean;
        CellIsEditable18: Boolean;
        CellIsEditable19: Boolean;
        CellIsEditable20: Boolean;
        CellIsEditable21: Boolean;
        CellIsEditable22: Boolean;
        CellIsEditable23: Boolean;
        CellIsEditable24: Boolean;
        CellIsEditable25: Boolean;
        CellIsEditable26: Boolean;
        CellIsEditable27: Boolean;
        CellIsEditable28: Boolean;
        CellIsEditable29: Boolean;
        CellIsEditable30: Boolean;
        CellIsEditable31: Boolean;
        CellIsEditable32: Boolean;
        CellIsEditable33: Boolean;
        CellIsEditable34: Boolean;
        CellIsEditable35: Boolean;
        CellIsEditable36: Boolean;
        CellIsEnabled: Boolean;
        FactorIsEditable: Boolean;
        CanCopyLineCorrections: Boolean;
        CanCopyAllCorrections: Boolean;
        CanRestoreAutomaticPlanOrder: Boolean;
        HideValue: Boolean;
        EndDateArray: array[100] of Date;
        CaptionArray: array[100] of Text;
        SizeVisible: Boolean;
        ItemNo2Visible: Boolean;
        Col04Visible: Boolean;
        Col05Visible: Boolean;
        Col06Visible: Boolean;
        Col07Visible: Boolean;
        Col08Visible: Boolean;
        Col09Visible: Boolean;
        Col10Visible: Boolean;
        Col11Visible: Boolean;
        Col12Visible: Boolean;
        Col13Visible: Boolean;
        WeeksCol14Visible: Boolean;
        WeeksCol15Visible: Boolean;
        WeeksCol16Visible: Boolean;
        WeeksCol17Visible: Boolean;
        WeeksCol18Visible: Boolean;
        WeeksCol19Visible: Boolean;
        WeeksCol20Visible: Boolean;
        WeeksCol21Visible: Boolean;
        WeeksCol22Visible: Boolean;
        WeeksCol23Visible: Boolean;
        WeeksCol24Visible: Boolean;
        WeeksCol25Visible: Boolean;
        WeeksCol26Visible: Boolean;
        WeeksCol27Visible: Boolean;
        WeeksCol28Visible: Boolean;
        WeeksCol29Visible: Boolean;
        WeeksCol30Visible: Boolean;
        WeeksCol31Visible: Boolean;
        WeeksCol32Visible: Boolean;
        WeeksCol33Visible: Boolean;
        WeeksCol34Visible: Boolean;
        WeeksCol35Visible: Boolean;
        WeeksCol36Visible: Boolean;

    trigger OnOpenPage()
    begin
        ReloadMatrix();
    end;

    trigger OnAfterGetRecord()
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        DispoPlanNOSMgt.CalcTempValueArray(Rec, ValueArray);
        SetStyle();
        SetEditable();
        CellIsEnabled := (IsEditable and (GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open)) or
            (Rec."Line Type" in [Rec."Line Type"::SalesOrder, Rec."Line Type"::Hist, Rec."Line Type"::PurchOrder,
                Rec."Line Type"::ActualSales, Rec."Line Type"::ColourSummarySalesOrder, Rec."Line Type"::ColourSummaryHist,
                Rec."Line Type"::ColourSummaryActualSales, Rec."Line Type"::ColourSummaryPurchOrder]);
        SetVisibility();
        SetActionAvailability();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetActionAvailability();
    end;

    local procedure SetActionAvailability()
    begin
        CanCopyAllCorrections := GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open;
        CanCopyLineCorrections := CanCopyAllCorrections and (Rec."Line Type" = Rec."Line Type"::Correction);
        CanRestoreAutomaticPlanOrder := CanCopyAllCorrections and (Rec."Line Type" = Rec."Line Type"::PlanOrder);
    end;


    local procedure LookupColumnDetails(ColumnNo: Integer): Boolean
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        DocumentContextErr: Label 'No drilldown: the matrix row does not belong to the displayed NOS document.';
    begin
        if not (Rec."Line Type" in [Rec."Line Type"::SalesOrder, Rec."Line Type"::Hist, Rec."Line Type"::PurchOrder,
            Rec."Line Type"::ActualSales, Rec."Line Type"::ColourSummarySalesOrder, Rec."Line Type"::ColourSummaryHist,
            Rec."Line Type"::ColourSummaryActualSales, Rec."Line Type"::ColourSummaryPurchOrder]) then
            exit(true);
        if Rec."Document No." <> GlobalDocumentNo then
            Error(DocumentContextErr);
        if (Rec."Line Type" in [Rec."Line Type"::ActualSales, Rec."Line Type"::ColourSummaryActualSales]) and
            (StartDateArray[ColumnNo] > WorkDate()) then
            exit(true);
        DispoPlanNOSMgt.ShowMatrixCellDetails(Rec, ColumnNo, StartDateArray[ColumnNo], EndDateArray[ColumnNo], ValueArray[ColumnNo]);
        exit(true);
    end;

    procedure SetParameters(DocumentNo: Code[20])
    begin
        GlobalDocumentNo := DocumentNo;
    end;

    procedure SetCustomerLinesVisible(DoShowCustomerLines: Boolean; DoReloadMatrix: Boolean)
    begin
        ShowCustomerLines := DoShowCustomerLines;
        if DoReloadMatrix then
            ReloadMatrix();
    end;

    procedure ReloadMatrix()
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        TotalWeeks: Integer;
    begin
        if not GlobalDispoNOSHeader.Get(GlobalDocumentNo) then
            exit;
        if not GlobalPlanningSetup.Get(0) then
            Clear(GlobalPlanningSetup);

        DispoPlanNOSMgt.CreateTempNOSMatrix(GlobalDispoNOSHeader, Rec, ShowCustomerLines, GlobalDispoNOSHeader."Hide Covered Colours");
        DispoPlanNOSMgt.GetDateArrays(GlobalDispoNOSHeader, StartDateArray, EndDateArray, CaptionArray);
        SizeVisible := (GlobalDispoNOSHeader."NOS Planning Type" = GlobalDispoNOSHeader."NOS Planning Type"::ItemVariant);
        ItemNo2Visible := GlobalPlanningSetup."NOS Show Item No. 2";
        TotalWeeks := DispoPlanNOSMgt.GetTotalPeriodColumns(GlobalDispoNOSHeader);
        SetWeeksColVisibility(TotalWeeks);
        Rec.Reset();
        Rec.SetCurrentKey("Item No.", "Colour Code", "Sort Size Run", "Sort Size Sequence", "Variant Code", "Line No.");
        if not Rec.IsEmpty() then
            Rec.FindSet();
    end;

    local procedure SetWeeksColVisibility(TotalWeeks: Integer)
    begin
        Col04Visible := TotalWeeks >= 4;
        Col05Visible := TotalWeeks >= 5;
        Col06Visible := TotalWeeks >= 6;
        Col07Visible := TotalWeeks >= 7;
        Col08Visible := TotalWeeks >= 8;
        Col09Visible := TotalWeeks >= 9;
        Col10Visible := TotalWeeks >= 10;
        Col11Visible := TotalWeeks >= 11;
        Col12Visible := TotalWeeks >= 12;
        Col13Visible := TotalWeeks >= 13;
        WeeksCol14Visible := TotalWeeks >= 14;
        WeeksCol15Visible := TotalWeeks >= 15;
        WeeksCol16Visible := TotalWeeks >= 16;
        WeeksCol17Visible := TotalWeeks >= 17;
        WeeksCol18Visible := TotalWeeks >= 18;
        WeeksCol19Visible := TotalWeeks >= 19;
        WeeksCol20Visible := TotalWeeks >= 20;
        WeeksCol21Visible := TotalWeeks >= 21;
        WeeksCol22Visible := TotalWeeks >= 22;
        WeeksCol23Visible := TotalWeeks >= 23;
        WeeksCol24Visible := TotalWeeks >= 24;
        WeeksCol25Visible := TotalWeeks >= 25;
        WeeksCol26Visible := TotalWeeks >= 26;
        WeeksCol27Visible := TotalWeeks >= 27;
        WeeksCol28Visible := TotalWeeks >= 28;
        WeeksCol29Visible := TotalWeeks >= 29;
        WeeksCol30Visible := TotalWeeks >= 30;
        WeeksCol31Visible := TotalWeeks >= 31;
        WeeksCol32Visible := TotalWeeks >= 32;
        WeeksCol33Visible := TotalWeeks >= 33;
        WeeksCol34Visible := TotalWeeks >= 34;
        WeeksCol35Visible := TotalWeeks >= 35;
        WeeksCol36Visible := TotalWeeks >= 36;
    end;

    local procedure SetStyle()
    begin
        LineStyle := Format(PageStyle::Standard);
        StylePlanFactor := Format(PageStyle::Standard);
        SetDecadeStyles(LineStyle);

        // Colour summary lines get a strong style to stand out
        if IsColourSummaryLineType() then begin
            LineStyle := Format(PageStyle::Strong);
            StylePlanFactor := Format(PageStyle::Strong);
            SetDecadeStyles(Format(PageStyle::Strong));
            exit;
        end;

        case Rec."Line Type" of
            Rec."Line Type"::Hist, Rec."Line Type"::ActualSales, Rec."Line Type"::Depot, Rec."Line Type"::SalesOrder:
                begin
                    LineStyle := Format(PageStyle::Subordinate);
                    StylePlanFactor := Format(PageStyle::Subordinate);
                    SetDecadeStyles(LineStyle);
                end;

            Rec."Line Type"::PurchOrder:
                begin
                    LineStyle := Format(PageStyle::Ambiguous);
                    SetDecadeStyles(LineStyle);
                end;

            Rec."Line Type"::StartInv, Rec."Line Type"::ClosInv:
                SetNegativeValueStyles(Format(PageStyle::Attention));

            Rec."Line Type"::PlanOrder:
                begin
                    LineStyle := Format(PageStyle::StandardAccent);
                    SetDecadeStyles(LineStyle);
                    SetPlanOrderStyles();
                end;

            Rec."Line Type"::Correction:
                begin
                    LineStyle := Format(PageStyle::StandardAccent);
                    SetDecadeStyles(LineStyle);
                end;

            Rec."Line Type"::Base:
                StylePlanFactor := Format(PageStyle::StrongAccent);
        end;
    end;

    local procedure SetPlanOrderStyles()
    var
        DispoNOSLine: Record "Dispo NOS Line";
        ColumnNo: Integer;
    begin
        DispoNOSLine.SetRange("Document No.", Rec."Document No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Item No.", Rec."Item No.");
        DispoNOSLine.SetRange("Variant Code", Rec."Variant Code");
        DispoNOSLine.SetRange("Colour Code", Rec."Colour Code");
        DispoNOSLine.SetRange("Automatic Plan Order", false);
        if DispoNOSLine.FindSet() then
            repeat
                for ColumnNo := 1 to 36 do
                    if StartDateArray[ColumnNo] = DispoNOSLine."Start Date" then
                        if DispoNOSLine."Plan Order Processed" and (DispoNOSLine."Plan Order Quantity" = 0) then
                            LineStyleArray[ColumnNo] := Format(PageStyle::Subordinate)
                        else
                            LineStyleArray[ColumnNo] := Format(PageStyle::StrongAccent);
            until DispoNOSLine.Next() = 0;
        SyncStyleArrayToVariables();
    end;

    local procedure SetDecadeStyles(Style: Text)
    var
        i: Integer;
    begin
        for i := 1 to 36 do
            LineStyleArray[i] := Style;
        SyncStyleArrayToVariables();
    end;

    local procedure SetNegativeValueStyles(Style: Text)
    var
        i: Integer;
    begin
        for i := 1 to 36 do
            if ValueArray[i] < 0 then
                LineStyleArray[i] := Style;
        SyncStyleArrayToVariables();
    end;

    local procedure SyncStyleArrayToVariables()
    begin
        LineStyle01 := LineStyleArray[1];
        LineStyle02 := LineStyleArray[2];
        LineStyle03 := LineStyleArray[3];
        LineStyle04 := LineStyleArray[4];
        LineStyle05 := LineStyleArray[5];
        LineStyle06 := LineStyleArray[6];
        LineStyle07 := LineStyleArray[7];
        LineStyle08 := LineStyleArray[8];
        LineStyle09 := LineStyleArray[9];
        LineStyle10 := LineStyleArray[10];
        LineStyle11 := LineStyleArray[11];
        LineStyle12 := LineStyleArray[12];
        LineStyle13 := LineStyleArray[13];
        LineStyle14 := LineStyleArray[14];
        LineStyle15 := LineStyleArray[15];
        LineStyle16 := LineStyleArray[16];
        LineStyle17 := LineStyleArray[17];
        LineStyle18 := LineStyleArray[18];
        LineStyle19 := LineStyleArray[19];
        LineStyle20 := LineStyleArray[20];
        LineStyle21 := LineStyleArray[21];
        LineStyle22 := LineStyleArray[22];
        LineStyle23 := LineStyleArray[23];
        LineStyle24 := LineStyleArray[24];
        LineStyle25 := LineStyleArray[25];
        LineStyle26 := LineStyleArray[26];
        LineStyle27 := LineStyleArray[27];
        LineStyle28 := LineStyleArray[28];
        LineStyle29 := LineStyleArray[29];
        LineStyle30 := LineStyleArray[30];
        LineStyle31 := LineStyleArray[31];
        LineStyle32 := LineStyleArray[32];
        LineStyle33 := LineStyleArray[33];
        LineStyle34 := LineStyleArray[34];
        LineStyle35 := LineStyleArray[35];
        LineStyle36 := LineStyleArray[36];
    end;

    local procedure SetEditable()
    begin
        // Colour summary lines are always readonly
        if IsColourSummaryLineType() then begin
            IsEditable := false;
            FactorIsEditable := false;
            SetColumnEditable();
            exit;
        end;

        if GlobalPlanningSetup."Dispo NOS Hist. Val. Edit" then
            IsEditable := (GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open) and
                          (Rec."Line Type" in [Rec."Line Type"::Correction, Rec."Line Type"::PlanOrder, Rec."Line Type"::Hist])
        else
            IsEditable := (GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open) and
                          (Rec."Line Type" in [Rec."Line Type"::Correction, Rec."Line Type"::PlanOrder]);

        FactorIsEditable := (GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open) and (Rec."Line Type" = Rec."Line Type"::Base);
        SetColumnEditable();
    end;

    local procedure SetColumnEditable()
    var
        ColumnNo: Integer;
    begin
        for ColumnNo := 1 to ArrayLen(CellIsEditableArray) do
            CellIsEditableArray[ColumnNo] := IsEditable and
                ((Rec."Line Type" <> Rec."Line Type"::PlanOrder) or (EndDateArray[ColumnNo] >= WorkDate()));

        CellIsEditable01 := CellIsEditableArray[1];
        CellIsEditable02 := CellIsEditableArray[2];
        CellIsEditable03 := CellIsEditableArray[3];
        CellIsEditable04 := CellIsEditableArray[4];
        CellIsEditable05 := CellIsEditableArray[5];
        CellIsEditable06 := CellIsEditableArray[6];
        CellIsEditable07 := CellIsEditableArray[7];
        CellIsEditable08 := CellIsEditableArray[8];
        CellIsEditable09 := CellIsEditableArray[9];
        CellIsEditable10 := CellIsEditableArray[10];
        CellIsEditable11 := CellIsEditableArray[11];
        CellIsEditable12 := CellIsEditableArray[12];
        CellIsEditable13 := CellIsEditableArray[13];
        CellIsEditable14 := CellIsEditableArray[14];
        CellIsEditable15 := CellIsEditableArray[15];
        CellIsEditable16 := CellIsEditableArray[16];
        CellIsEditable17 := CellIsEditableArray[17];
        CellIsEditable18 := CellIsEditableArray[18];
        CellIsEditable19 := CellIsEditableArray[19];
        CellIsEditable20 := CellIsEditableArray[20];
        CellIsEditable21 := CellIsEditableArray[21];
        CellIsEditable22 := CellIsEditableArray[22];
        CellIsEditable23 := CellIsEditableArray[23];
        CellIsEditable24 := CellIsEditableArray[24];
        CellIsEditable25 := CellIsEditableArray[25];
        CellIsEditable26 := CellIsEditableArray[26];
        CellIsEditable27 := CellIsEditableArray[27];
        CellIsEditable28 := CellIsEditableArray[28];
        CellIsEditable29 := CellIsEditableArray[29];
        CellIsEditable30 := CellIsEditableArray[30];
        CellIsEditable31 := CellIsEditableArray[31];
        CellIsEditable32 := CellIsEditableArray[32];
        CellIsEditable33 := CellIsEditableArray[33];
        CellIsEditable34 := CellIsEditableArray[34];
        CellIsEditable35 := CellIsEditableArray[35];
        CellIsEditable36 := CellIsEditableArray[36];
    end;

    local procedure IsColourSummaryLineType(): Boolean
    begin
        exit(Rec."Line Type" in [
            Rec."Line Type"::ColourSummaryHist,
            Rec."Line Type"::ColourSummaryActualSales,
            Rec."Line Type"::ColourSummaryCorrection,
            Rec."Line Type"::ColourSummaryBase,
            Rec."Line Type"::ColourSummarySalesOrder,
            Rec."Line Type"::ColourSummaryPlan,
            Rec."Line Type"::ColourSummaryPlanOrder,
            Rec."Line Type"::ColourSummaryPurchOrder,
            Rec."Line Type"::ColourSummaryAdvice,
            Rec."Line Type"::ColourSummaryStartInv,
            Rec."Line Type"::ColourSummaryClosInv,
            Rec."Line Type"::ColourSummaryEmpty
        ]);
    end;

    local procedure SetVisibility()
    var
        ColumnNo: Integer;
    begin
        HideValue := (Rec."Line Type" = Rec."Line Type"::Empty) or (Rec."Line Type" = Rec."Line Type"::ColourSummaryEmpty);
        HideZeroValues := not (Rec."Line Type" in [Rec."Line Type"::StartInv, Rec."Line Type"::ClosInv,
            Rec."Line Type"::ColourSummaryStartInv, Rec."Line Type"::ColourSummaryClosInv]);
        for ColumnNo := 1 to ArrayLen(CellHideValueArray) do
            CellHideValueArray[ColumnNo] := (ValueArray[ColumnNo] = 0) and
                (HideZeroValues or (StartDateArray[ColumnNo] = 0D));
        HideTotalValue := HideZeroValues and (ValueArray[100] = 0);

        CellHideValue01 := CellHideValueArray[1];
        CellHideValue02 := CellHideValueArray[2];
        CellHideValue03 := CellHideValueArray[3];
        CellHideValue04 := CellHideValueArray[4];
        CellHideValue05 := CellHideValueArray[5];
        CellHideValue06 := CellHideValueArray[6];
        CellHideValue07 := CellHideValueArray[7];
        CellHideValue08 := CellHideValueArray[8];
        CellHideValue09 := CellHideValueArray[9];
        CellHideValue10 := CellHideValueArray[10];
        CellHideValue11 := CellHideValueArray[11];
        CellHideValue12 := CellHideValueArray[12];
        CellHideValue13 := CellHideValueArray[13];
        CellHideValue14 := CellHideValueArray[14];
        CellHideValue15 := CellHideValueArray[15];
        CellHideValue16 := CellHideValueArray[16];
        CellHideValue17 := CellHideValueArray[17];
        CellHideValue18 := CellHideValueArray[18];
        CellHideValue19 := CellHideValueArray[19];
        CellHideValue20 := CellHideValueArray[20];
        CellHideValue21 := CellHideValueArray[21];
        CellHideValue22 := CellHideValueArray[22];
        CellHideValue23 := CellHideValueArray[23];
        CellHideValue24 := CellHideValueArray[24];
        CellHideValue25 := CellHideValueArray[25];
        CellHideValue26 := CellHideValueArray[26];
        CellHideValue27 := CellHideValueArray[27];
        CellHideValue28 := CellHideValueArray[28];
        CellHideValue29 := CellHideValueArray[29];
        CellHideValue30 := CellHideValueArray[30];
        CellHideValue31 := CellHideValueArray[31];
        CellHideValue32 := CellHideValueArray[32];
        CellHideValue33 := CellHideValueArray[33];
        CellHideValue34 := CellHideValueArray[34];
        CellHideValue35 := CellHideValueArray[35];
        CellHideValue36 := CellHideValueArray[36];
    end;

    local procedure StoreValue(var DispoNOSMatrix: Record "Dispo NOS Matrix" temporary; ColNo: Integer; NewValue: Decimal)
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        StartDate: Date;
    begin
        if StartDateArray[ColNo] <> 0D then
            StartDate := StartDateArray[ColNo]
        else
            StartDate := StartDateArray[1];

        DispoPlanNOSMgt.StoreValues(DispoNOSMatrix, ColNo, NewValue, StartDate);
        CurrPage.Update();
    end;

    local procedure CalcLotSize()
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        DispoPlanNOSMgt.CalculateLotSize(Rec);
    end;

    local procedure CopyCorrections(AllLines: Boolean)
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ColNo: Integer;
    begin
        ColNo := SelectPeriodByDate();
        if ColNo < 1 then
            exit;

        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(Rec, StartDateArray[ColNo], AllLines);
        ReloadMatrix();
        CurrPage.Update(false);
    end;

    local procedure RestoreAutomaticPlanOrder()
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ColNo: Integer;
    begin
        ColNo := SelectPeriodByDate();
        if ColNo < 1 then
            exit;

        DispoPlanNOSMgt.RestoreAutomaticPlanOrder(Rec, StartDateArray[ColNo]);
        ReloadMatrix();
        CurrPage.Update(false);
    end;

    local procedure CreateOrderForSelectedPeriod()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ColNo: Integer;
        NoPlanOrderQtyErr: Label 'The selected period has no Plan Order Quantity.';
    begin
        ColNo := SelectPeriodByDate();
        if ColNo < 1 then
            exit;

        DispoNOSHeader.Get(GlobalDocumentNo);

        if not DispoPlanNOSMgt.HasPlanOrderQuantity(DispoNOSHeader."No.", StartDateArray[ColNo]) then
            Error(NoPlanOrderQtyErr);

        CreateOrder(Rec, ColNo);
    end;

    local procedure SelectPeriodByDate(): Integer
    var
        StandardDialog: Page "BET FN Standard Dialog";
        SelectedDate: Date;
        ColNo: Integer;
        SelectDateLbl: Label 'Select Date';
        NoPeriodFoundErr: Label 'No period found for the selected date.';
    begin
        StandardDialog.SetUpDateValue(true, SelectDateLbl, WorkDate());
        if StandardDialog.RunModal() <> Action::OK then
            exit(0);

        SelectedDate := StandardDialog.GetValueDate();
        if SelectedDate = 0D then
            exit(0);

        ColNo := FindColumnForDate(SelectedDate);
        if ColNo < 1 then
            Error(NoPeriodFoundErr);

        exit(ColNo);
    end;

    local procedure FindColumnForDate(SelectedDate: Date): Integer
    var
        i: Integer;
    begin
        for i := 1 to ArrayLen(StartDateArray) do
            if (StartDateArray[i] <> 0D) and (SelectedDate >= StartDateArray[i]) and (SelectedDate <= EndDateArray[i]) then
                exit(i);
        exit(0);
    end;

    local procedure ResetFilters()
    begin
        Rec.Reset();
    end;

    local procedure CreateOrder(var DispoNOSMatrix: Record "Dispo NOS Matrix" temporary; ColNo: Integer)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        StartDate: Date;
        EndDate: Date;
        PurchaseOrderProcessed: Boolean;
        CreatePurchOrderQst: Label 'Create purchase order for period %1 - %2?', Comment = '%1 = Start date, %2 = End date';
        CreatedOrderMsg: Label 'A purchase order was created or extended.';
        NoOrderCreatedMsg: Label 'No purchase orders were created or extended.';
    begin
        if (ColNo < 1) or (ColNo > 36) then
            exit;

        if StartDateArray[ColNo] <> 0D then
            StartDate := StartDateArray[ColNo]
        else
            StartDate := StartDateArray[1];

        EndDate := EndDateArray[ColNo];

        if not Confirm(CreatePurchOrderQst, false, StartDate, EndDate) then
            exit;

        DispoNOSHeader.Get(DispoNOSMatrix."Document No.");

        if not DispoPlanNOSMgt.HasPlanOrderQuantity(DispoNOSHeader."No.", StartDate) then begin
            DispoPlanNOSMgt.CopyPlanSalesToPlanOrder(DispoNOSHeader."No.", StartDate);
            if not DispoPlanNOSMgt.HasPlanOrderQuantity(DispoNOSHeader."No.", StartDate) then begin
                Message(NoOrderCreatedMsg);
                exit;
            end;
        end;

        PurchaseOrderProcessed := DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, StartDate, EndDate);

        SetParameters(DispoNOSHeader."No.");
        ReloadMatrix();

        CurrPage.Update(false);

        if PurchaseOrderProcessed then
            Message(CreatedOrderMsg)
        else
            Message(NoOrderCreatedMsg);
    end;
}

