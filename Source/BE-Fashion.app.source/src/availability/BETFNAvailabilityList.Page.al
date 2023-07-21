/// <summary>
/// 
/// 
/// Modules: [availability]
/// </summary>
page 5232537 "BET FN Availability List"
{
    // BEDAV LT 20.04.15 Änderung PageType von Worksheet auf Liste wegen Filterung
    // BEDAV LT 20.04.15 Lagerort, Artikelnr.2

    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Availability List';
    PageType = List;
    SourceTable = "BET FN Availability Matrix Ln";
    SourceTableView = SORTING("Line No.");
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Editable = false;
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                    Editable = false;
                }
                field("Show Sizes"; ShowSizes_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show Sizes.';
                    Caption = 'Show Size Lines';

                    trigger OnValidate()
                    begin
                        ShowSizesGOnPush();
                    end;
                }
                field("Show Only Negatives"; ShowOnlyNegatives_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if only negatives will be shown.';
                    Caption = 'Show only negatives';

                    trigger OnValidate()
                    begin
                        ShowOnlyNegativesGOnPush();
                    end;
                }
            }
            repeater(Control1000000000)
            {
                Editable = false;
                ShowCaption = false;
                field(Location; Rec.Location)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Item No.Attention";
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Attention;
                    StyleExpr = DescriptionAttention;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                    Style = Attention;
                    StyleExpr = "Main WaregroupAttention";
                    Visible = MainWareGroupVisible;
                }
                field("Main Waregroup Description"; Rec."Main Waregroup Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup Description.';
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                    Style = Attention;
                    StyleExpr = MainWaregroupDescriptionAttent;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Style = Attention;
                    StyleExpr = "Item Category CodeAttention";
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                    DrillDown = false;
                    Lookup = false;
                    Style = Attention;
                    StyleExpr = ItemCategoryDescriptionAttenti;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Style = Attention;
                    StyleExpr = ColourAttention;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Style = Attention;
                    StyleExpr = "Description 2Attention";
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Style = Attention;
                    StyleExpr = "Size RunAttention";
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                    Style = Attention;
                    StyleExpr = "Unit PriceAttention";
                    Visible = false;
                }
                field("Suggested retail price"; Rec."Suggested retail price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Suggested retail price.';
                    Style = Attention;
                    StyleExpr = SuggestedretailpriceAttention;
                    Visible = false;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = DateAttention;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Start DateAttention";
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "End DateAttention";
                    Visible = false;
                }
                field(CW; CWText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the CW.';
                    Caption = 'Week';
                    Style = Attention;
                    StyleExpr = CWAttention;
                }
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = TextAttention;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Quantity.';
                    BlankZero = true;
                    Style = Attention;
                    StyleExpr = "Total QuantityAttention";
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 1.';
                    CaptionClass = SizeCaptions_G[1];
                    Style = Strong;
                    StyleExpr = "Field 1Emphasize";
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 2.';
                    CaptionClass = SizeCaptions_G[2];
                    Style = Strong;
                    StyleExpr = "Field 2Emphasize";
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 3.';
                    CaptionClass = SizeCaptions_G[3];
                    Style = Strong;
                    StyleExpr = "Field 3Emphasize";
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 4.';
                    CaptionClass = SizeCaptions_G[4];
                    Style = Strong;
                    StyleExpr = "Field 4Emphasize";
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 5.';
                    CaptionClass = SizeCaptions_G[5];
                    Style = Strong;
                    StyleExpr = "Field 5Emphasize";
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 6.';
                    CaptionClass = SizeCaptions_G[6];
                    Style = Strong;
                    StyleExpr = "Field 6Emphasize";
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 7.';
                    CaptionClass = SizeCaptions_G[7];
                    Style = Strong;
                    StyleExpr = "Field 7Emphasize";
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 8.';
                    CaptionClass = SizeCaptions_G[8];
                    Style = Strong;
                    StyleExpr = "Field 8Emphasize";
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 9.';
                    CaptionClass = SizeCaptions_G[9];
                    Style = Strong;
                    StyleExpr = "Field 9Emphasize";
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 10.';
                    CaptionClass = SizeCaptions_G[10];
                    Style = Strong;
                    StyleExpr = "Field 10Emphasize";
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 11.';
                    CaptionClass = SizeCaptions_G[11];
                    Style = Strong;
                    StyleExpr = "Field 11Emphasize";
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 12.';
                    CaptionClass = SizeCaptions_G[12];
                    Style = Strong;
                    StyleExpr = "Field 12Emphasize";
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 13.';
                    CaptionClass = SizeCaptions_G[13];
                    Style = Strong;
                    StyleExpr = "Field 13Emphasize";
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 14.';
                    CaptionClass = SizeCaptions_G[14];
                    Style = Strong;
                    StyleExpr = "Field 14Emphasize";
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 15.';
                    CaptionClass = SizeCaptions_G[15];
                    Style = Strong;
                    StyleExpr = "Field 15Emphasize";
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 16.';
                    CaptionClass = SizeCaptions_G[16];
                    Style = Strong;
                    StyleExpr = "Field 16Emphasize";
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 17.';
                    CaptionClass = SizeCaptions_G[17];
                    Style = Strong;
                    StyleExpr = "Field 17Emphasize";
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 18.';
                    CaptionClass = SizeCaptions_G[18];
                    Style = Strong;
                    StyleExpr = "Field 18Emphasize";
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 19.';
                    CaptionClass = SizeCaptions_G[19];
                    Style = Strong;
                    StyleExpr = "Field 19Emphasize";
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field 20.';
                    CaptionClass = SizeCaptions_G[20];
                    Style = Strong;
                    StyleExpr = "Field 20Emphasize";
                }
            }
        }
        area(factboxes)
        {
            part(Control1907416307; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Calculate Availability")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Availability';
                    Tooltip = 'Calculate Availability';
                    Image = Refresh;

                    trigger OnAction()
                    var
                        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                        RecalculateValuesQst: Label 'Would you like to recalculate the values?';
                    begin
                        if not Confirm(RecalculateValuesQst) then
                            exit;

                        Clear(AvailabilityCalcMgt_LC);
                        AvailabilityCalcMgt_LC.Run();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Calculate Availability_Promoted"; "Calculate Availability")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetCWText();
        CheckAvailability();
        ItemNoC1140000OnFormat();
        DescriptionC1140015OnFormat();
        MainWaregroupOnFormat();
        MainWaregroupDescriptionOnForm();
        ItemCategoryCodeOnFormat();
        ItemCategoryDescriptionOnForma();
        ColourC1140004OnFormat();
        Description2C1140017OnFormat();
        SizeRunC1140002OnFormat();
        UnitPriceOnFormat();
        SuggestedretailpriceOnFormat();
        DateOnFormat();
        StartDateOnFormat();
        EndDateOnFormat();
        CWTextGOnFormat();
        TextOnFormat();
        TotalQuantityOnFormat(Format(Rec."Total Quantity"));
        Field1OnFormat(Format(Rec."Field 1"));
        Field2OnFormat(Format(Rec."Field 2"));
        Field3OnFormat(Format(Rec."Field 3"));
        Field4OnFormat(Format(Rec."Field 4"));
        Field5OnFormat(Format(Rec."Field 5"));
        Field6OnFormat(Format(Rec."Field 6"));
        Field7OnFormat(Format(Rec."Field 7"));
        Field8OnFormat(Format(Rec."Field 8"));
        Field9OnFormat(Format(Rec."Field 9"));
        Field10OnFormat(Format(Rec."Field 10"));
        Field11OnFormat(Format(Rec."Field 11"));
        Field12OnFormat(Format(Rec."Field 12"));
        Field13OnFormat(Format(Rec."Field 13"));
        Field14OnFormat(Format(Rec."Field 14"));
        Field15OnFormat(Format(Rec."Field 15"));
        Field16OnFormat(Format(Rec."Field 16"));
        Field17OnFormat(Format(Rec."Field 17"));
        Field18OnFormat(Format(Rec."Field 18"));
        Field19OnFormat(Format(Rec."Field 19"));
        Field20OnFormat(Format(Rec."Field 20"));
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        CheckAvailability();
    end;

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        SetupMatrixForm();
        MainWareGroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Availability List");
    end;

    var
        AvailabilityCalcMgt_GC: Codeunit "BET FN Availability Calc Mgt";
        CWText_G: Text[30];
        SizeCaptions_G: array[40] of Code[30];
        ShowSizes_G: Boolean;
        ShowOnlyNegatives_G: Boolean;
        [InDataSet]
        "Item No.Attention": Boolean;
        [InDataSet]
        DescriptionAttention: Boolean;
        [InDataSet]
        "Main WaregroupAttention": Boolean;
        [InDataSet]
        MainWaregroupDescriptionAttent: Boolean;
        [InDataSet]
        "Item Category CodeAttention": Boolean;
        [InDataSet]
        ItemCategoryDescriptionAttenti: Boolean;
        [InDataSet]
        ColourAttention: Boolean;
        [InDataSet]
        "Description 2Attention": Boolean;
        [InDataSet]
        "Size RunAttention": Boolean;
        [InDataSet]
        "Unit PriceAttention": Boolean;
        [InDataSet]
        SuggestedretailpriceAttention: Boolean;
        [InDataSet]
        DateAttention: Boolean;
        [InDataSet]
        "Start DateAttention": Boolean;
        [InDataSet]
        "End DateAttention": Boolean;
        [InDataSet]
        CWAttention: Boolean;
        [InDataSet]
        TextAttention: Boolean;
        [InDataSet]
        "Total QuantityAttention": Boolean;
        [InDataSet]
        "Field 1Attention": Boolean;
        [InDataSet]
        "Field 1Emphasize": Boolean;
        [InDataSet]
        "Field 2Attention": Boolean;
        [InDataSet]
        "Field 2Emphasize": Boolean;
        [InDataSet]
        "Field 3Attention": Boolean;
        [InDataSet]
        "Field 3Emphasize": Boolean;
        [InDataSet]
        "Field 4Attention": Boolean;
        [InDataSet]
        "Field 4Emphasize": Boolean;
        [InDataSet]
        "Field 5Attention": Boolean;
        [InDataSet]
        "Field 5Emphasize": Boolean;
        [InDataSet]
        "Field 6Attention": Boolean;
        [InDataSet]
        "Field 6Emphasize": Boolean;
        [InDataSet]
        "Field 7Attention": Boolean;
        [InDataSet]
        "Field 7Emphasize": Boolean;
        [InDataSet]
        "Field 8Attention": Boolean;
        [InDataSet]
        "Field 8Emphasize": Boolean;
        [InDataSet]
        "Field 9Attention": Boolean;
        [InDataSet]
        "Field 9Emphasize": Boolean;
        [InDataSet]
        "Field 10Attention": Boolean;
        [InDataSet]
        "Field 10Emphasize": Boolean;
        [InDataSet]
        "Field 11Attention": Boolean;
        [InDataSet]
        "Field 11Emphasize": Boolean;
        [InDataSet]
        "Field 12Attention": Boolean;
        [InDataSet]
        "Field 12Emphasize": Boolean;
        [InDataSet]
        "Field 13Attention": Boolean;
        [InDataSet]
        "Field 13Emphasize": Boolean;
        [InDataSet]
        "Field 14Attention": Boolean;
        [InDataSet]
        "Field 14Emphasize": Boolean;
        [InDataSet]
        "Field 15Attention": Boolean;
        [InDataSet]
        "Field 15Emphasize": Boolean;
        [InDataSet]
        "Field 16Attention": Boolean;
        [InDataSet]
        "Field 16Emphasize": Boolean;
        [InDataSet]
        "Field 17Attention": Boolean;
        [InDataSet]
        "Field 17Emphasize": Boolean;
        [InDataSet]
        "Field 18Attention": Boolean;
        [InDataSet]
        "Field 18Emphasize": Boolean;
        [InDataSet]
        "Field 19Attention": Boolean;
        [InDataSet]
        "Field 19Emphasize": Boolean;
        [InDataSet]
        "Field 20Attention": Boolean;
        [InDataSet]
        "Field 20Emphasize": Boolean;
        MainWareGroupVisible: Boolean;

    procedure UpdateSizeCaptions(var SizeCaptions_P: array[20] of Code[30]; AvailMatrixLine_PT: Record "BET FN Availability Matrix Ln")
    var
        RecRef_L: RecordRef;
        I_L: Integer;
    begin
        Clear(SizeCaptions_P);
        RecRef_L.GetTable(AvailMatrixLine_PT);
        for I_L := 1 to 40 do
            SizeCaptions_P[I_L] := '11,' + ConvertStr(AvailMatrixLine_PT."Size Run", ',', '.') + ',' + Format(I_L) + ',' + Format(RecRef_L.Field(199 + I_L));
    end;

    procedure SetCWText()
    var
        CurrWeekLbl: Label 'CW %1', Comment = '%1';
    begin
        if Rec.Date = 0D then
            CWText_G := ''
        else
            CWText_G := StrSubstNo(CurrWeekLbl, Date2DWY(Rec.Date, 2));
    end;

    procedure SetupMatrixForm()
    begin
        Rec.FilterGroup(2);
        if not ShowSizes_G then
            Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size)
        else
            Rec.SetRange("Line Type");
        if ShowOnlyNegatives_G then
            Rec.SetRange(Negative, true)
        else
            Rec.SetRange(Negative);
        Rec.FilterGroup(0);
    end;

    procedure IsBold(AvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"): Boolean
    begin
        exit(AvailMatrixLine_PT."Line Type" = AvailMatrixLine_PT."Line Type"::Size);
    end;

    local procedure CheckAvailability()
    var
        AvailabilityMatrixLine_LT: Record "BET FN Availability Matrix Ln";
    begin
        xRec := Rec;
        AvailabilityMatrixLine_LT.Reset();
        AvailabilityMatrixLine_LT.SetCurrentKey("Item No.");
        AvailabilityMatrixLine_LT.SetRange("Item No.", Rec."Item No.");
        AvailabilityMatrixLine_LT.SetRange("Size Run", Rec."Size Run");
        AvailabilityMatrixLine_LT.SetRange("Line Type", AvailabilityMatrixLine_LT."Line Type"::Size);
        if AvailabilityMatrixLine_LT.FindFirst() then
            UpdateSizeCaptions(SizeCaptions_G, AvailabilityMatrixLine_LT);
    end;

    local procedure ShowSizesGOnPush()
    begin
        SetupMatrixForm();
        CurrPage.Update(false);
    end;

    local procedure ShowOnlyNegativesGOnPush()
    begin
        SetupMatrixForm();
        CurrPage.Update(false);
    end;

    local procedure ItemNoC1140000OnFormat()
    begin
        if Rec.Negative then
            "Item No.Attention" := true
        else
            "Item No.Attention" := false;
    end;

    local procedure DescriptionC1140015OnFormat()
    begin
        if Rec.Negative then
            DescriptionAttention := true
        else
            DescriptionAttention := false;
    end;

    local procedure MainWaregroupOnFormat()
    begin
        if Rec.Negative then
            "Main WaregroupAttention" := true
        else
            "Main WaregroupAttention" := false;
    end;

    local procedure MainWaregroupDescriptionOnForm()
    begin
        if Rec.Negative then
            MainWaregroupDescriptionAttent := true
        else
            MainWaregroupDescriptionAttent := false;
    end;

    local procedure ItemCategoryCodeOnFormat()
    begin
        if Rec.Negative then
            "Item Category CodeAttention" := true
        else
            "Item Category CodeAttention" := false;
    end;

    local procedure ItemCategoryDescriptionOnForma()
    begin
        if Rec.Negative then
            ItemCategoryDescriptionAttenti := true
        else
            ItemCategoryDescriptionAttenti := false;
    end;

    local procedure ColourC1140004OnFormat()
    begin
        if Rec.Negative then
            ColourAttention := true
        else
            ColourAttention := false;
    end;

    local procedure Description2C1140017OnFormat()
    begin
        if Rec.Negative then
            "Description 2Attention" := true
        else
            "Description 2Attention" := false;
    end;

    local procedure SizeRunC1140002OnFormat()
    begin
        if Rec.Negative then
            "Size RunAttention" := true
        else
            "Size RunAttention" := false;
    end;

    local procedure UnitPriceOnFormat()
    begin
        if Rec.Negative then
            "Unit PriceAttention" := true
        else
            "Unit PriceAttention" := false;
    end;

    local procedure SuggestedretailpriceOnFormat()
    begin
        if Rec.Negative then
            SuggestedretailpriceAttention := true
        else
            SuggestedretailpriceAttention := false;
    end;

    local procedure DateOnFormat()
    begin
        if Rec.Negative then
            DateAttention := true
        else
            DateAttention := false;
    end;

    local procedure StartDateOnFormat()
    begin
        if Rec.Negative then
            "Start DateAttention" := true
        else
            "Start DateAttention" := false;
    end;

    local procedure EndDateOnFormat()
    begin
        if Rec.Negative then
            "End DateAttention" := true
        else
            "End DateAttention" := false;
    end;

    local procedure CWTextGOnFormat()
    begin
        if Rec.Negative then
            CWAttention := true
        else
            CWAttention := false;
    end;

    local procedure TextOnFormat()
    begin
        if Rec.Negative then
            TextAttention := true
        else
            TextAttention := false;
    end;

    local procedure TotalQuantityOnFormat(TextParam: Text[1024])
    begin
        if Rec.Negative then
            "Total QuantityAttention" := true
        else
            "Total QuantityAttention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field1OnFormat(TextParam: Text[1024])
    begin
        "Field 1Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 1Attention" := true
        else
            "Field 1Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field2OnFormat(TextParam: Text[1024])
    begin
        "Field 2Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 2Attention" := true
        else
            "Field 2Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field3OnFormat(TextParam: Text[1024])
    begin
        "Field 3Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 3Attention" := true
        else
            "Field 3Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field4OnFormat(TextParam: Text[1024])
    begin
        "Field 4Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 4Attention" := true
        else
            "Field 4Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field5OnFormat(TextParam: Text[1024])
    begin
        "Field 5Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 5Attention" := true
        else
            "Field 5Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field6OnFormat(TextParam: Text[1024])
    begin
        "Field 6Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 6Attention" := true
        else
            "Field 6Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field7OnFormat(TextParam: Text[1024])
    begin
        "Field 7Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 7Attention" := true
        else
            "Field 7Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field8OnFormat(TextParam: Text[1024])
    begin
        "Field 8Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 8Attention" := true
        else
            "Field 8Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field9OnFormat(TextParam: Text[1024])
    begin
        "Field 9Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 9Attention" := true
        else
            "Field 9Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field10OnFormat(TextParam: Text[1024])
    begin
        "Field 10Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 10Attention" := true
        else
            "Field 10Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field11OnFormat(TextParam: Text[1024])
    begin
        "Field 11Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 11Attention" := true
        else
            "Field 11Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field12OnFormat(TextParam: Text[1024])
    begin
        "Field 12Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 12Attention" := true
        else
            "Field 12Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field13OnFormat(TextParam: Text[1024])
    begin
        "Field 13Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 13Attention" := true
        else
            "Field 13Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field14OnFormat(TextParam: Text[1024])
    begin
        "Field 14Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 14Attention" := true
        else
            "Field 14Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field15OnFormat(TextParam: Text[1024])
    begin
        "Field 15Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 15Attention" := true
        else
            "Field 15Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field16OnFormat(TextParam: Text[1024])
    begin
        "Field 16Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 16Attention" := true
        else
            "Field 16Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field17OnFormat(TextParam: Text[1024])
    begin
        "Field 17Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 17Attention" := true
        else
            "Field 17Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field18OnFormat(TextParam: Text[1024])
    begin
        "Field 18Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 18Attention" := true
        else
            "Field 18Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field19OnFormat(TextParam: Text[1024])
    begin
        "Field 19Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 19Attention" := true
        else
            "Field 19Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;

    local procedure Field20OnFormat(TextParam: Text[1024])
    begin
        "Field 20Emphasize" := IsBold(Rec);

        if Rec.Negative then
            "Field 20Attention" := true
        else
            "Field 20Attention" := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            AvailabilityCalcMgt_GC.SetFullAvail(TextParam);
    end;
}

