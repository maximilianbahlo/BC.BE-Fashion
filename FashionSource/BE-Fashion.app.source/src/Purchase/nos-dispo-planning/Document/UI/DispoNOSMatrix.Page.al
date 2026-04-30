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
                    ToolTip = 'Specifies the line number.';
                    Visible = false;
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                }
                field("Line Type"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the line type.';
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the item number.';
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the item description.';
                    Editable = false;
                    HideValue = HideValue;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the variant code.';
                    Editable = false;
                    HideValue = HideValue;
                    StyleExpr = LineStyle;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Caption = 'Colour';
                    ToolTip = 'Specifies the colour description.';
                    Editable = false;
                    HideValue = HideValue;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the colour code.';
                    Editable = false;
                    HideValue = HideValue;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the size run.';
                    Editable = false;
                    HideValue = HideValue;
                    Visible = SizeVisible;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the size.';
                    Editable = false;
                    HideValue = HideValue;
                    Visible = SizeVisible;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                    ToolTip = 'Specifies the customer number.';
                    Editable = false;
                    HideValue = HideValue;
                    Visible = ShowCustomerLines;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ToolTip = 'Specifies the customer name.';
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
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[1];
                    Lookup = true;
                    StyleExpr = LineStyle01;
                    DecimalPlaces = 0 : 0;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 1, ValueArray[1]);
                    end;
                }
                field(ValueArray_2; ValueArray[2])
                {
                    ToolTip = 'Specifies the value for column 2.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[2];
                    Lookup = true;
                    StyleExpr = LineStyle02;
                    DecimalPlaces = 0 : 0;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 2, ValueArray[2]);
                    end;
                }
                field(ValueArray_3; ValueArray[3])
                {
                    ToolTip = 'Specifies the value for column 3.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[3];
                    StyleExpr = LineStyle03;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 3, ValueArray[3]);
                    end;
                }
                field(ValueArray_4; ValueArray[4])
                {
                    ToolTip = 'Specifies the value for column 4.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[4];
                    StyleExpr = LineStyle04;
                    Visible = Col04Visible;
                    DecimalPlaces = 0 : 0;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 4, ValueArray[4]);
                    end;
                }
                field(ValueArray_5; ValueArray[5])
                {
                    ToolTip = 'Specifies the value for column 5.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[5];
                    StyleExpr = LineStyle05;
                    Visible = Col05Visible;
                    DecimalPlaces = 0 : 0;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 5, ValueArray[5]);
                    end;
                }
                field(ValueArray_6; ValueArray[6])
                {
                    ToolTip = 'Specifies the value for column 6.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[6];
                    StyleExpr = LineStyle06;
                    Visible = Col06Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 6, ValueArray[6]);
                    end;

                }
                field(ValueArray_7; ValueArray[7])
                {
                    ToolTip = 'Specifies the value for column 7.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[7];
                    StyleExpr = LineStyle07;
                    Visible = Col07Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 7, ValueArray[7]);
                    end;
                }
                field(ValueArray_8; ValueArray[8])
                {
                    ToolTip = 'Specifies the value for column 8.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[8];
                    StyleExpr = LineStyle08;
                    Visible = Col08Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 8, ValueArray[8]);
                    end;
                }
                field(ValueArray_9; ValueArray[9])
                {
                    ToolTip = 'Specifies the value for column 9.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[9];
                    StyleExpr = LineStyle09;
                    Visible = Col09Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 9, ValueArray[9]);
                    end;
                }
                field(ValueArray_10; ValueArray[10])
                {
                    ToolTip = 'Specifies the value for column 10.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[10];
                    StyleExpr = LineStyle10;
                    Visible = Col10Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 10, ValueArray[10]);
                    end;
                }
                field(ValueArray_11; ValueArray[11])
                {
                    ToolTip = 'Specifies the value for column 11.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[11];
                    StyleExpr = LineStyle11;
                    Visible = Col11Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 11, ValueArray[11]);
                    end;
                }
                field(ValueArray_12; ValueArray[12])
                {
                    ToolTip = 'Specifies the value for column 12.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[12];
                    StyleExpr = LineStyle12;
                    Visible = Col12Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;
                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 12, ValueArray[12]);
                    end;
                }
                field(ValueArray_13; ValueArray[13])
                {
                    ToolTip = 'Specifies the value for column 13.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[13];
                    StyleExpr = LineStyle13;
                    Visible = Col13Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;
                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 13, ValueArray[13]);
                    end;
                }
                field(ValueArray_14; ValueArray[14])
                {
                    ToolTip = 'Specifies the value for column 14.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[14];
                    StyleExpr = LineStyle14;
                    Visible = WeeksCol14Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 14, ValueArray[14]);
                    end;
                }
                field(ValueArray_15; ValueArray[15])
                {
                    ToolTip = 'Specifies the value for column 15.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[15];
                    StyleExpr = LineStyle15;
                    Visible = WeeksCol15Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;
                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 15, ValueArray[15]);
                    end;
                }
                field(ValueArray_16; ValueArray[16])
                {
                    ToolTip = 'Specifies the value for column 16.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[16];
                    StyleExpr = LineStyle16;
                    Visible = WeeksCol16Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 16, ValueArray[16]);
                    end;
                }
                field(ValueArray_17; ValueArray[17])
                {
                    ToolTip = 'Specifies the value for column 17.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[17];
                    StyleExpr = LineStyle17;
                    Visible = WeeksCol17Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 17, ValueArray[17]);
                    end;
                }
                field(ValueArray_18; ValueArray[18])
                {
                    ToolTip = 'Specifies the value for column 18.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[18];
                    StyleExpr = LineStyle18;
                    Visible = WeeksCol18Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 18, ValueArray[18]);
                    end;
                }
                field(ValueArray_19; ValueArray[19])
                {
                    ToolTip = 'Specifies the value for column 19.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[19];
                    StyleExpr = LineStyle19;
                    Visible = WeeksCol19Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 19, ValueArray[19]);
                    end;
                }
                field(ValueArray_20; ValueArray[20])
                {
                    ToolTip = 'Specifies the value for column 20.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[20];
                    StyleExpr = LineStyle20;
                    Visible = WeeksCol20Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;
                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 20, ValueArray[20]);
                    end;
                }
                field(ValueArray_21; ValueArray[21])
                {
                    ToolTip = 'Specifies the value for column 21.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[21];
                    StyleExpr = LineStyle21;
                    Visible = WeeksCol21Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 21, ValueArray[21]);
                    end;
                }
                field(ValueArray_22; ValueArray[22])
                {
                    ToolTip = 'Specifies the value for column 22.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[22];
                    StyleExpr = LineStyle22;
                    Visible = WeeksCol22Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 22, ValueArray[22]);
                    end;
                }
                field(ValueArray_23; ValueArray[23])
                {
                    ToolTip = 'Specifies the value for column 23.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[23];
                    StyleExpr = LineStyle23;
                    Visible = WeeksCol23Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 23, ValueArray[23]);
                    end;
                }
                field(ValueArray_24; ValueArray[24])
                {
                    ToolTip = 'Specifies the value for column 24.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[24];
                    StyleExpr = LineStyle24;
                    Visible = WeeksCol24Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 24, ValueArray[24]);
                    end;
                }
                field(ValueArray_25; ValueArray[25])
                {
                    ToolTip = 'Specifies the value for column 25.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[25];
                    StyleExpr = LineStyle25;
                    Visible = WeeksCol25Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 25, ValueArray[25]);
                    end;
                }
                field(ValueArray_26; ValueArray[26])
                {
                    ToolTip = 'Specifies the value for column 26.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[26];
                    StyleExpr = LineStyle26;
                    Visible = WeeksCol26Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 26, ValueArray[26]);
                    end;
                }
                field(ValueArray_27; ValueArray[27])
                {
                    ToolTip = 'Specifies the value for column 27.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[27];
                    StyleExpr = LineStyle27;
                    Visible = WeeksCol27Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 27, ValueArray[27]);
                    end;
                }
                field(ValueArray_28; ValueArray[28])
                {
                    ToolTip = 'Specifies the value for column 28.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[28];
                    StyleExpr = LineStyle28;
                    Visible = WeeksCol28Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 28, ValueArray[28]);
                    end;
                }
                field(ValueArray_29; ValueArray[29])
                {
                    ToolTip = 'Specifies the value for column 29.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[29];
                    StyleExpr = LineStyle29;
                    Visible = WeeksCol29Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 29, ValueArray[29]);
                    end;
                }
                field(ValueArray_30; ValueArray[30])
                {
                    ToolTip = 'Specifies the value for column 30.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[30];
                    StyleExpr = LineStyle30;
                    Visible = WeeksCol30Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 30, ValueArray[30]);
                    end;
                }
                field(ValueArray_31; ValueArray[31])
                {
                    ToolTip = 'Specifies the value for column 31.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[31];
                    StyleExpr = LineStyle31;
                    Visible = WeeksCol31Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 31, ValueArray[31]);
                    end;
                }
                field(ValueArray_32; ValueArray[32])
                {
                    ToolTip = 'Specifies the value for column 32.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[32];
                    StyleExpr = LineStyle32;
                    Visible = WeeksCol32Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 32, ValueArray[32]);
                    end;
                }
                field(ValueArray_33; ValueArray[33])
                {
                    ToolTip = 'Specifies the value for column 33.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[33];
                    StyleExpr = LineStyle33;
                    Visible = WeeksCol33Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 33, ValueArray[33]);
                    end;
                }
                field(ValueArray_34; ValueArray[34])
                {
                    ToolTip = 'Specifies the value for column 34.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[34];
                    StyleExpr = LineStyle34;
                    Visible = WeeksCol34Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 34, ValueArray[34]);
                    end;
                }
                field(ValueArray_35; ValueArray[35])
                {
                    ToolTip = 'Specifies the value for column 35.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[35];
                    StyleExpr = LineStyle35;
                    Visible = WeeksCol35Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 35, ValueArray[35]);
                    end;
                }
                field(ValueArray_36; ValueArray[36])
                {
                    ToolTip = 'Specifies the value for column 36.';
                    Editable = IsEditable;
                    BlankZero = true;
                    CaptionClass = CaptionArray[36];
                    StyleExpr = LineStyle36;
                    Visible = WeeksCol36Visible;
                    DecimalPlaces = 0 : 0;
                    Lookup = true;

                    trigger OnValidate()
                    begin
                        StoreValue(Rec, 36, ValueArray[36]);
                    end;
                }
                field(ValueArray_100; ValueArray[100])
                {
                    Caption = 'Total';
                    ToolTip = 'Specifies the total value.';
                    Style = Strong;
                    StyleExpr = True;
                    BlankZero = true;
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
        FactorIsEditable: Boolean;
        HideValue: Boolean;
        EndDateArray: array[100] of Date;
        CaptionArray: array[100] of Text;
        SizeVisible: Boolean;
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
        SetVisibility();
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
        TotalWeeks := DispoPlanNOSMgt.GetTotalPeriodColumns(GlobalDispoNOSHeader);
        SetWeeksColVisibility(TotalWeeks);
        Rec.Reset();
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
            Rec."Line Type"::Hist, Rec."Line Type"::Depot, Rec."Line Type"::SalesOrder:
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

            Rec."Line Type"::PlanOrder, Rec."Line Type"::Correction:
                begin
                    LineStyle := Format(PageStyle::StandardAccent);
                    SetDecadeStyles(LineStyle);
                end;

            Rec."Line Type"::Plan:
                StylePlanFactor := Format(PageStyle::StrongAccent);
        end;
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
            exit;
        end;

        if GlobalPlanningSetup."Dispo NOS Hist. Val. Edit" then
            IsEditable := (GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open) and
                          (Rec."Line Type" in [Rec."Line Type"::Correction, Rec."Line Type"::PlanOrder, Rec."Line Type"::Hist])
        else
            IsEditable := (GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open) and
                          (Rec."Line Type" in [Rec."Line Type"::Correction, Rec."Line Type"::PlanOrder]);

        FactorIsEditable := (GlobalDispoNOSHeader.Status = GlobalDispoNOSHeader.Status::Open) and (Rec."Line Type" = Rec."Line Type"::Plan);
    end;

    local procedure IsColourSummaryLineType(): Boolean
    begin
        exit(Rec."Line Type" in [
            Rec."Line Type"::ColourSummaryHist,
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
    begin
        HideValue := (Rec."Line Type" = Rec."Line Type"::Empty) or (Rec."Line Type" = Rec."Line Type"::ColourSummaryEmpty);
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
        CreatePurchOrderQst: Label 'Create purchase order for period %1 - %2?', Comment = '%1 = Start date, %2 = End date';
        CopyPlanSalesQst: Label 'No Plan Order Quantity found. Copy Plan Sales Quantity to Plan Order Quantity?';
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

        if not DispoPlanNOSMgt.HasPlanOrderQuantity(DispoNOSHeader."No.", StartDate) then
            if Confirm(CopyPlanSalesQst, true) then begin
                DispoPlanNOSMgt.CopyPlanSalesToPlanOrder(DispoNOSHeader."No.", StartDate);
                ReloadMatrix();
            end else
                exit;

        DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, StartDate, EndDate);

        SetParameters(DispoNOSHeader."No.");
        ReloadMatrix();

        CurrPage.Update(false);
    end;
}

