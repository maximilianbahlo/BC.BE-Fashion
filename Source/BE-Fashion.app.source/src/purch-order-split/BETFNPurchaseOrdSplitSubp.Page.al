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
                    Tooltip = 'Specifies the Total Quantity Order Split.';
                    Caption = 'Total Quantity Order Split';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
            }
            repeater(Control1)
            {
                FreezeColumn = Value21;
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Item Descritption"; "Item Descritption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                }
                field("Planned Shipment Date"; "Planned Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planned Shipment Date.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Realized Shipment Date"; "Realized Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Shipment Date.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Editable = false;
                    HideValue = HideValue_G;
                    StyleExpr = GeneralStyle_G;
                    Visible = false;
                }
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    StyleExpr = GeneralStyle_G;
                }
                field(Value21; ValueSet_G[21])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 21.';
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
                    Tooltip = 'Specifies the Value 1.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 1");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable1_G;
                    StyleExpr = Style1_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 1", ValueSet_G[1]);
                    end;
                }
                field(Value2; ValueSet_G[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 2.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 2");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable2_G;
                    StyleExpr = Style2_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 2", ValueSet_G[2]);
                    end;
                }
                field(Value3; ValueSet_G[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 3.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 3");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable3_G;
                    StyleExpr = Style3_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 3", ValueSet_G[3]);
                    end;
                }
                field(Value4; ValueSet_G[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 4.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 4");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable4_G;
                    StyleExpr = Style4_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 4", ValueSet_G[4]);
                    end;
                }
                field(Value5; ValueSet_G[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 5.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 5");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable5_G;
                    StyleExpr = Style5_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 5", ValueSet_G[5]);
                    end;
                }
                field(Value6; ValueSet_G[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 6.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 6");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable6_G;
                    StyleExpr = Style6_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 6", ValueSet_G[6]);
                    end;
                }
                field(Value7; ValueSet_G[7])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 7.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 7");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable7_G;
                    StyleExpr = Style7_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 7", ValueSet_G[7]);
                    end;
                }
                field(Value8; ValueSet_G[8])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 8.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 8");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable8_G;
                    StyleExpr = Style8_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 8", ValueSet_G[8]);
                    end;
                }
                field(Value9; ValueSet_G[9])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 9.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 9");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable9_G;
                    StyleExpr = Style9_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 9", ValueSet_G[9]);
                    end;
                }
                field(Value10; ValueSet_G[10])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 10.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 10");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable10_G;
                    StyleExpr = Style10_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 10", ValueSet_G[10]);
                    end;
                }
                field(Value11; ValueSet_G[11])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 11.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 11");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable11_G;
                    StyleExpr = Style11_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 11", ValueSet_G[11]);
                    end;
                }
                field(Value12; ValueSet_G[12])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 12.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 12");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable12_G;
                    StyleExpr = Style12_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 12", ValueSet_G[12]);
                    end;
                }
                field(Value13; ValueSet_G[13])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 13.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 13");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable13_G;
                    StyleExpr = Style13_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 13", ValueSet_G[13]);
                    end;
                }
                field(Value14; ValueSet_G[14])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 14.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 14");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable14_G;
                    StyleExpr = Style14_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 14", ValueSet_G[14]);
                    end;
                }
                field(Value15; ValueSet_G[15])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 15.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 15");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable15_G;
                    StyleExpr = Style15_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 15", ValueSet_G[15]);
                    end;
                }
                field(Value16; ValueSet_G[16])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 16.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 16");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable16_G;
                    StyleExpr = Style16_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 16", ValueSet_G[16]);
                    end;
                }
                field(Value17; ValueSet_G[17])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 17.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 17");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable17_G;
                    StyleExpr = Style17_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 17", ValueSet_G[17]);
                    end;
                }
                field(Value18; ValueSet_G[18])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 18.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 18");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable18_G;
                    StyleExpr = Style18_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 18", ValueSet_G[18]);
                    end;
                }
                field(Value19; ValueSet_G[19])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 19.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 19");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable19_G;
                    StyleExpr = Style19_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 19", ValueSet_G[19]);
                    end;
                }
                field(Value20; ValueSet_G[20])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value 20.';
                    BlankZero = true;
                    CaptionClass = GetCaptionClassValue("Item No.", "Variant 20");
                    DecimalPlaces = 0 : 0;
                    Editable = Editable20_G;
                    StyleExpr = Style20_G;

                    trigger OnValidate()
                    begin
                        PostValue(Rec, "Variant 20", ValueSet_G[20]);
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
        ValueSet_G: array[21] of Decimal;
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

    [Scope('OnPrem')]
    procedure PostValue(PurchaseOrderSplitLine_PT: Record "BET FN Purchase Order Split Ln"; Variant_P: Code[10]; NewValue_P: Decimal)
    var
        NegativeValuesNotAllowedErr: Label 'Negative values are not allowed.';
    begin
        case "Line Type" of
            "Line Type"::"Quantity for Split Order",
            "Line Type"::"Outst. Quantity in Source Purchase Order":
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
        HideValue_G := "Line Type" in ["Line Type"::"Possible Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order", "Line Type"::Separator]
    end;

    [Scope('OnPrem')]
    procedure SetEditable()
    begin
        Editable1_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 1") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 1") and
                       (not Finished);

        Editable2_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 2") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 2") and
                       (not Finished);

        Editable3_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 3") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 3") and
                       (not Finished);

        Editable4_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 4") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 4") and
                       (not Finished);

        Editable5_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 5") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 5") and
                       (not Finished);

        Editable6_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 6") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 6") and
                       (not Finished);

        Editable7_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 7") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 7") and
                       (not Finished);

        Editable8_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 8") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 8") and
                       (not Finished);

        Editable9_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                       OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 9") and
                       OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 9") and
                       (not Finished);

        Editable10_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 10") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 10") and
                        (not Finished);

        Editable11_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 11") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 11") and
                        (not Finished);

        Editable12_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 12") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 12") and
                        (not Finished);

        Editable13_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 13") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 13") and
                        (not Finished);

        Editable14_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 14") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 14") and
                        (not Finished);

        Editable15_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 15") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 15") and
                        (not Finished);

        Editable16_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 16") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 16") and
                        (not Finished);

        Editable17_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 17") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 17") and
                        (not Finished);

        Editable19_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 18") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 18") and
                        (not Finished);

        Editable18_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 19") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 19") and
                        (not Finished);

        Editable20_G := ("Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::"Outst. Quantity in Source Purchase Order"]) and
                        OrderSplitMgt_GC.CheckVariantExists("Item No.", "Variant 20") and
                        OrderSplitMgt_GC.CheckIfVariantIsInPurchaseOrder("Source Document No.", "Item No.", "Variant 20") and
                        (not Finished);
    end;

    [Scope('OnPrem')]
    procedure SetGeneralStyle()
    begin
        GeneralStyle_G := 'Standard';

        if "Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::Separator] then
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

        if "Line Type" in ["Line Type"::"Quantity for Split Order", "Line Type"::Separator] then begin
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

