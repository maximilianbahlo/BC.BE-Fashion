/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
page 5079398 "BET FN Price Lt Whl Sale Subp"
{
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 gelöscht

    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "BET FN Price List Ln Whl Sale";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Pos."; "Pos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pos.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        PosOnAfterValidate();
                    end;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';

                    trigger OnValidate()
                    begin
                        ItemNoOnAfterValidate();
                    end;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Editable = false;
                    Visible = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Visible = ColourVisible;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = "Size RunVisible";
                }
                field("Size 1"; "Size 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 1.';
                    Visible = "Size 1Visible";
                }
                field("Size 2"; "Size 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 2.';
                    Visible = "Size 2Visible";
                }
                field("Size 3"; "Size 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 3.';
                    Visible = "Size 3Visible";
                }
                field("Size 4"; "Size 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 4.';
                    Visible = "Size 4Visible";
                }
                field("Size 5"; "Size 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 5.';
                    Visible = "Size 5Visible";
                }
                field("Size 6"; "Size 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 6.';
                    Visible = "Size 6Visible";
                }
                field("Size 7"; "Size 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 7.';
                    Visible = "Size 7Visible";
                }
                field("Size 8"; "Size 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 8.';
                    Visible = "Size 8Visible";
                }
                field("Size 9"; "Size 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 9.';
                    Visible = "Size 9Visible";
                }
                field("Size 10"; "Size 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 10.';
                    Visible = "Size 10Visible";
                }
                field("Size 11"; "Size 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 11.';
                    Visible = "Size 11Visible";
                }
                field("Size 12"; "Size 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 12.';
                    Visible = "Size 12Visible";
                }
                field("Size 13"; "Size 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 13.';
                    Visible = "Size 13Visible";
                }
                field("Size 14"; "Size 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 14.';
                    Visible = "Size 14Visible";
                }
                field("Size 15"; "Size 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 15.';
                    Visible = "Size 15Visible";
                }
                field("Size 16"; "Size 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 16.';
                    Visible = "Size 16Visible";
                }
                field("Size 17"; "Size 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 17.';
                    Visible = "Size 17Visible";
                }
                field("Size 18"; "Size 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 18.';
                    Visible = "Size 18Visible";
                }
                field("Size 19"; "Size 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 19.';
                    Visible = "Size 19Visible";
                }
                field("Size 20"; "Size 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 20.';
                    Visible = "Size 20Visible";
                }
                field("Gen. Prod. Posting Group"; "Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Product Posting Group.';
                    Editable = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Editable = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("Calculation Model"; "Calculation Model")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Model.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Exchange Rate (Planned)"; "Exchange Rate (Planned)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exchange Rate (Planned).';
                    Editable = false;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Direct Unit Cost.';
                }
                field("Recalc. Unit Cost (ACY)"; "Recalc. Unit Cost (ACY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recalc. Unit Cost (ACY).';
                    Style = Attention;
                    StyleExpr = RecalcUnitCostACYAttention;
                }
                field("RdCalc.ResellerUnitPrice"; "RdCalc.ResellerUnitPrice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounded Calc. Reseller Unit Price.';
                }
                field("Reseller Unit Price"; "Reseller Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reseller Unit Price.';
                }
                field("Man. Calc. Reseller Unit Price"; "Man. Calc. Reseller Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Man. Calc. Reseller Unit Price.';
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("Retail rounded Price (smaller)"; "Retail rounded Price (smaller)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail rounded Price (smaller).';
                }
                field("Retail rounded Price"; "Retail rounded Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail rounded Price.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Recalc. Gross Sales Price"; "Recalc. Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Recalc. Gross Sales Price.';
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("Retail rounded Price (bigger)"; "Retail rounded Price (bigger)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail rounded Price (bigger).';
                }
                field("DIS FOB"; "DIS FOB")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DIS FOB.';
                }
                field("Man. DIS FOB"; "Man. DIS FOB")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Man. DIS FOB.';
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("DIS Non EU"; "DIS Non EU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DIS Non EU.';
                }
                field("Man. DIS Non EU"; "Man. DIS Non EU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Man. DIS Non EU.';
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("DIS EU"; "DIS EU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the DIS EU.';
                }
                field("Man. DIS EU"; "Man. DIS EU")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Man. DIS EU.';
                    Style = Attention;
                    StyleExpr = TRUE;
                }
                field("Order Proposal"; "Order Proposal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Proposal.';
                    Visible = false;
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        RecalcUnitCostACYOnFormat();
    end;

    trigger OnInit()
    begin
        "Size 20Visible" := true;
        "Size 19Visible" := true;
        "Size 18Visible" := true;
        "Size 17Visible" := true;
        "Size 16Visible" := true;
        "Size 15Visible" := true;
        "Size 14Visible" := true;
        "Size 13Visible" := true;
        "Size 12Visible" := true;
        "Size 11Visible" := true;
        "Size 10Visible" := true;
        "Size 9Visible" := true;
        "Size 8Visible" := true;
        "Size 7Visible" := true;
        "Size 6Visible" := true;
        "Size 5Visible" := true;
        "Size 4Visible" := true;
        "Size 3Visible" := true;
        "Size 2Visible" := true;
        "Size 1Visible" := true;
        "Size RunVisible" := true;
        ColourVisible := true;
    end;

    var
        [InDataSet]
        RecalcUnitCostACYAttention: Boolean;
        [InDataSet]
        ColourVisible: Boolean;
        [InDataSet]
        "Size RunVisible": Boolean;
        [InDataSet]
        "Size 1Visible": Boolean;
        [InDataSet]
        "Size 2Visible": Boolean;
        [InDataSet]
        "Size 3Visible": Boolean;
        [InDataSet]
        "Size 4Visible": Boolean;
        [InDataSet]
        "Size 5Visible": Boolean;
        [InDataSet]
        "Size 6Visible": Boolean;
        [InDataSet]
        "Size 7Visible": Boolean;
        [InDataSet]
        "Size 8Visible": Boolean;
        [InDataSet]
        "Size 9Visible": Boolean;
        [InDataSet]
        "Size 10Visible": Boolean;
        [InDataSet]
        "Size 11Visible": Boolean;
        [InDataSet]
        "Size 12Visible": Boolean;
        [InDataSet]
        "Size 13Visible": Boolean;
        [InDataSet]
        "Size 14Visible": Boolean;
        [InDataSet]
        "Size 15Visible": Boolean;
        [InDataSet]
        "Size 16Visible": Boolean;
        [InDataSet]
        "Size 17Visible": Boolean;
        [InDataSet]
        "Size 18Visible": Boolean;
        [InDataSet]
        "Size 19Visible": Boolean;
        [InDataSet]
        "Size 20Visible": Boolean;

    [Scope('OnPrem')]
    procedure ShowCard()
    var
        PrLine_LT: Record "BET FN Price List Ln Whl Sale";
    begin
        PrLine_LT.SetRange("Price List Code", "Price List Code");
        PrLine_LT.SetRange("Line No.", "Line No.");
        Page.RunModal(Page::"BET FN Price List Line As Card", PrLine_LT);
    end;

    [Scope('OnPrem')]
    procedure ShowSizeCulumn(WithSizes_P: Boolean)
    begin
        if WithSizes_P then begin
            ColourVisible := true;
            "Size RunVisible" := true;
            "Size 1Visible" := true;
            "Size 2Visible" := true;
            "Size 3Visible" := true;
            "Size 4Visible" := true;
            "Size 5Visible" := true;
            "Size 6Visible" := true;
            "Size 7Visible" := true;
            "Size 8Visible" := true;
            "Size 9Visible" := true;
            "Size 10Visible" := true;
            "Size 11Visible" := true;
            "Size 12Visible" := true;
            "Size 13Visible" := true;
            "Size 14Visible" := true;
            "Size 15Visible" := true;
            "Size 16Visible" := true;
            "Size 17Visible" := true;
            "Size 18Visible" := true;
            "Size 19Visible" := true;
            "Size 20Visible" := true;
        end else begin
            ColourVisible := false;
            "Size RunVisible" := false;
            "Size 1Visible" := false;
            "Size 2Visible" := false;
            "Size 3Visible" := false;
            "Size 4Visible" := false;
            "Size 5Visible" := false;
            "Size 6Visible" := false;
            "Size 7Visible" := false;
            "Size 8Visible" := false;
            "Size 9Visible" := false;
            "Size 10Visible" := false;
            "Size 11Visible" := false;
            "Size 12Visible" := false;
            "Size 13Visible" := false;
            "Size 14Visible" := false;
            "Size 15Visible" := false;
            "Size 16Visible" := false;
            "Size 17Visible" := false;
            "Size 18Visible" := false;
            "Size 19Visible" := false;
            "Size 20Visible" := false;
        end;
    end;

    local procedure PosOnAfterValidate()
    begin
        CurrPage.SaveRecord();
    end;

    local procedure ItemNoOnAfterValidate()
    begin
        CurrPage.SaveRecord();
    end;

    local procedure RecalcUnitCostACYOnFormat()
    begin
        if "Direct Unit Cost" > "Recalc. Unit Cost (ACY)" then
            RecalcUnitCostACYAttention := true;
    end;
}

