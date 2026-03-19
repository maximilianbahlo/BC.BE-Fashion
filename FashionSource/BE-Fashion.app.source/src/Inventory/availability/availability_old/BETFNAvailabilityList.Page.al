/// <summary>
/// 
/// 
/// Modules: [availability]
/// </summary>
page 5232537 "BET FN Availability List"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Availability List';
    PageType = List;
    SourceTable = "BET FN Availability Matrix Ln";
    SourceTableView = sorting("Line No.");
    UsageCategory = ReportsAndAnalysis;
    Extensible = true;
    Permissions = tabledata "BET FN Availability Matrix Ln" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Creation Date"; Rec."Creation Date")
                {
                    Editable = false;
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    Editable = false;
                }
                field("Show Sizes"; ShowSizesGlobal)
                {
                    ToolTip = 'Specifies the Show Sizes.';
                    Caption = 'Show Size Lines';

                    trigger OnValidate()
                    begin
                        ShowSizesGOnPush();
                    end;
                }
                field("Show Only Negatives"; ShowOnlyNegatives)
                {
                    ToolTip = 'Specifies if only negatives will be shown.';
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
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = ItemNoAttention;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Style = Attention;
                    StyleExpr = DescriptionAttention;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Style = Attention;
                    StyleExpr = MainWaregroupAttention;
                    Visible = MainWareGroupVisible;
                }
                field("Main Waregroup Description"; Rec."Main Waregroup Description")
                {
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                    Style = Attention;
                    StyleExpr = MainWaregroupDescriptionAttention;
                    Visible = MainWareGroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Style = Attention;
                    StyleExpr = ItemCategoryCodeAttention;
                    Visible = ItemCategoryCodeVisible;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    DrillDown = false;
                    Lookup = false;
                    Style = Attention;
                    StyleExpr = ItemCategoryDescriptionAttention;
                    Visible = ItemCategoryCodeVisible;
                }
                field(Colour; Rec.Colour)
                {
                    Style = Attention;
                    StyleExpr = ColourAttention;
                }
                field("Description 2"; Rec."Description 2")
                {
                    Style = Attention;
                    StyleExpr = Description2Attention;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Style = Attention;
                    StyleExpr = SizeRunAttention;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Style = Attention;
                    StyleExpr = UnitPriceAttention;
                    Visible = false;
                }
                field("Suggested retail price"; Rec."Suggested retail price")
                {
                    Style = Attention;
                    StyleExpr = SuggestedretailpriceAttention;
                    Visible = false;
                }
                field("Date"; Rec.Date)
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = DateAttention;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = StartDateAttention;
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = EndDateAttention;
                    Visible = false;
                }
                field(CW; CWText)
                {
                    ToolTip = 'Specifies the CW.';
                    Caption = 'Week';
                    Style = Attention;
                    StyleExpr = CWAttention;
                }
                field("Text"; Rec.Text)
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = TextAttention;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    BlankZero = true;
                    Style = Attention;
                    StyleExpr = TotalQuantityAttention;
                }
                field("Field 1"; Rec."Field 1")
                {
                    CaptionClass = SizeCaptionsGlobal[1];
                    Style = Strong;
                    StyleExpr = Field1Emphasize;
                }
                field("Field 2"; Rec."Field 2")
                {
                    CaptionClass = SizeCaptionsGlobal[2];
                    Style = Strong;
                    StyleExpr = Field2Emphasize;
                }
                field("Field 3"; Rec."Field 3")
                {
                    CaptionClass = SizeCaptionsGlobal[3];
                    Style = Strong;
                    StyleExpr = Field3Emphasize;
                }
                field("Field 4"; Rec."Field 4")
                {
                    CaptionClass = SizeCaptionsGlobal[4];
                    Style = Strong;
                    StyleExpr = Field4Emphasize;
                }
                field("Field 5"; Rec."Field 5")
                {
                    CaptionClass = SizeCaptionsGlobal[5];
                    Style = Strong;
                    StyleExpr = Field5Emphasize;
                }
                field("Field 6"; Rec."Field 6")
                {
                    CaptionClass = SizeCaptionsGlobal[6];
                    Style = Strong;
                    StyleExpr = Field6Emphasize;
                }
                field("Field 7"; Rec."Field 7")
                {
                    CaptionClass = SizeCaptionsGlobal[7];
                    Style = Strong;
                    StyleExpr = Field7Emphasize;
                }
                field("Field 8"; Rec."Field 8")
                {
                    CaptionClass = SizeCaptionsGlobal[8];
                    Style = Strong;
                    StyleExpr = Field8Emphasize;
                }
                field("Field 9"; Rec."Field 9")
                {
                    CaptionClass = SizeCaptionsGlobal[9];
                    Style = Strong;
                    StyleExpr = Field9Emphasize;
                }
                field("Field 10"; Rec."Field 10")
                {
                    CaptionClass = SizeCaptionsGlobal[10];
                    Style = Strong;
                    StyleExpr = Field10Emphasize;
                }
                field("Field 11"; Rec."Field 11")
                {
                    CaptionClass = SizeCaptionsGlobal[11];
                    Style = Strong;
                    StyleExpr = Field11Emphasize;
                }
                field("Field 12"; Rec."Field 12")
                {
                    CaptionClass = SizeCaptionsGlobal[12];
                    Style = Strong;
                    StyleExpr = Field12Emphasize;
                }
                field("Field 13"; Rec."Field 13")
                {
                    CaptionClass = SizeCaptionsGlobal[13];
                    Style = Strong;
                    StyleExpr = Field13Emphasize;
                }
                field("Field 14"; Rec."Field 14")
                {
                    CaptionClass = SizeCaptionsGlobal[14];
                    Style = Strong;
                    StyleExpr = Field14Emphasize;
                }
                field("Field 15"; Rec."Field 15")
                {
                    CaptionClass = SizeCaptionsGlobal[15];
                    Style = Strong;
                    StyleExpr = Field15Emphasize;
                }
                field("Field 16"; Rec."Field 16")
                {
                    CaptionClass = SizeCaptionsGlobal[16];
                    Style = Strong;
                    StyleExpr = Field16Emphasize;
                }
                field("Field 17"; Rec."Field 17")
                {
                    CaptionClass = SizeCaptionsGlobal[17];
                    Style = Strong;
                    StyleExpr = Field17Emphasize;
                }
                field("Field 18"; Rec."Field 18")
                {
                    CaptionClass = SizeCaptionsGlobal[18];
                    Style = Strong;
                    StyleExpr = Field18Emphasize;
                }
                field("Field 19"; Rec."Field 19")
                {
                    CaptionClass = SizeCaptionsGlobal[19];
                    Style = Strong;
                    StyleExpr = Field19Emphasize;
                }
                field("Field 20"; Rec."Field 20")
                {
                    CaptionClass = SizeCaptionsGlobal[20];
                    Style = Strong;
                    StyleExpr = Field20Emphasize;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1907416307; "BET FN Fashion Item Dtl Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Calculate Availability")
                {
                    Caption = 'Calculate Availability';
                    ToolTip = 'Calculate Availability';
                    Image = Refresh;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        RecalculateValuesQst: Label 'Would you like to recalculate the values?';
                    begin
                        if not ConfirmManagement.GetResponse(RecalculateValuesQst, false) then
                            exit;

                        Clear(BETFNAvailabilityCalcMgt);
                        BETFNAvailabilityCalcMgt.Run();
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
        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN Availability List");
    end;

    var
        BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
        ColourAttention: Boolean;
        CWAttention: Boolean;
        DateAttention: Boolean;
        Description2Attention: Boolean;
        DescriptionAttention: Boolean;
        EndDateAttention: Boolean;
        Field1Emphasize: Boolean;
        Field2Emphasize: Boolean;
        Field3Emphasize: Boolean;
        Field4Emphasize: Boolean;
        Field5Emphasize: Boolean;
        Field6Emphasize: Boolean;
        Field7Emphasize: Boolean;
        Field8Emphasize: Boolean;
        Field9Emphasize: Boolean;
        Field10Emphasize: Boolean;
        Field11Emphasize: Boolean;
        Field12Emphasize: Boolean;
        Field13Emphasize: Boolean;
        Field14Emphasize: Boolean;
        Field15Emphasize: Boolean;
        Field16Emphasize: Boolean;
        Field17Emphasize: Boolean;
        Field18Emphasize: Boolean;
        Field19Emphasize: Boolean;
        Field20Emphasize: Boolean;
        ItemCategoryCodeAttention: Boolean;
        ItemCategoryDescriptionAttention: Boolean;
        ItemNoAttention: Boolean;
        MainWaregroupAttention: Boolean;
        MainWaregroupDescriptionAttention: Boolean;
        MainWareGroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
        ShowOnlyNegatives: Boolean;
        ShowSizesGlobal: Boolean;
        SizeRunAttention: Boolean;
        StartDateAttention: Boolean;
        SuggestedretailpriceAttention: Boolean;
        TextAttention: Boolean;
        TotalQuantityAttention: Boolean;
        UnitPriceAttention: Boolean;
        SizeCaptionsGlobal: array[40] of Code[30];
        CWText: Text[30];

    procedure UpdateSizeCaptions(var SizeCaptions: array[20] of Code[30]; BETFNAvailabilityMatrixLn: Record "BET FN Availability Matrix Ln")
    var
        RecordRef: RecordRef;
        i: Integer;
    begin
        Clear(SizeCaptions);
        RecordRef.GetTable(BETFNAvailabilityMatrixLn);
        for i := 1 to 40 do
            SizeCaptions[i] := '11,' + ConvertStr(BETFNAvailabilityMatrixLn."Size Run", ',', '.') + ',' + Format(i) + ',' + Format(RecordRef.Field(199 + i));
    end;

    procedure SetCWText()
    var
        CurrWeekLbl: Label 'CW %1', Comment = '%1';
    begin
        if Rec.Date = 0D then
            CWText := ''
        else
            CWText := StrSubstNo(CurrWeekLbl, Date2DWY(Rec.Date, 2));
    end;

    procedure SetupMatrixForm()
    begin
        Rec.FilterGroup(2);
        if not ShowSizesGlobal then
            Rec.SetFilter("Line Type", '<>%1', Rec."Line Type"::Size)
        else
            Rec.SetRange("Line Type");
        if ShowOnlyNegatives then
            Rec.SetRange(Negative, true)
        else
            Rec.SetRange(Negative);
        Rec.FilterGroup(0);
    end;

    procedure IsBold(BETFNAvailabilityMatrixLn: Record "BET FN Availability Matrix Ln"): Boolean
    begin
        exit(BETFNAvailabilityMatrixLn."Line Type" = BETFNAvailabilityMatrixLn."Line Type"::Size);
    end;

    local procedure CheckAvailability()
    var
        BETFNAvailabilityMatrixLn: Record "BET FN Availability Matrix Ln";
    begin
        xRec := Rec;
        BETFNAvailabilityMatrixLn.Reset();
        BETFNAvailabilityMatrixLn.SetCurrentKey("Item No.");
        BETFNAvailabilityMatrixLn.SetRange("Item No.", Rec."Item No.");
        BETFNAvailabilityMatrixLn.SetRange("Size Run", Rec."Size Run");
        BETFNAvailabilityMatrixLn.SetRange("Line Type", BETFNAvailabilityMatrixLn."Line Type"::Size);
        if BETFNAvailabilityMatrixLn.FindFirst() then
            UpdateSizeCaptions(SizeCaptionsGlobal, BETFNAvailabilityMatrixLn);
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
            ItemNoAttention := true
        else
            ItemNoAttention := false;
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
            MainWaregroupAttention := true
        else
            MainWaregroupAttention := false;
    end;

    local procedure MainWaregroupDescriptionOnForm()
    begin
        if Rec.Negative then
            MainWaregroupDescriptionAttention := true
        else
            MainWaregroupDescriptionAttention := false;
    end;

    local procedure ItemCategoryCodeOnFormat()
    begin
        if Rec.Negative then
            ItemCategoryCodeAttention := true
        else
            ItemCategoryCodeAttention := false;
    end;

    local procedure ItemCategoryDescriptionOnForma()
    begin
        if Rec.Negative then
            ItemCategoryDescriptionAttention := true
        else
            ItemCategoryDescriptionAttention := false;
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
            Description2Attention := true
        else
            Description2Attention := false;
    end;

    local procedure SizeRunC1140002OnFormat()
    begin
        if Rec.Negative then
            SizeRunAttention := true
        else
            SizeRunAttention := false;
    end;

    local procedure UnitPriceOnFormat()
    begin
        if Rec.Negative then
            UnitPriceAttention := true
        else
            UnitPriceAttention := false;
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
            StartDateAttention := true
        else
            StartDateAttention := false;
    end;

    local procedure EndDateOnFormat()
    begin
        if Rec.Negative then
            EndDateAttention := true
        else
            EndDateAttention := false;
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
            TotalQuantityAttention := true
        else
            TotalQuantityAttention := false;

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field1OnFormat(TextParam: Text[1024])
    begin
        Field1Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field2OnFormat(TextParam: Text[1024])
    begin
        Field2Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field3OnFormat(TextParam: Text[1024])
    begin
        Field3Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field4OnFormat(TextParam: Text[1024])
    begin
        Field4Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field5OnFormat(TextParam: Text[1024])
    begin
        Field5Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field6OnFormat(TextParam: Text[1024])
    begin
        Field6Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field7OnFormat(TextParam: Text[1024])
    begin
        Field7Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field8OnFormat(TextParam: Text[1024])
    begin
        Field8Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field9OnFormat(TextParam: Text[1024])
    begin
        Field9Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field10OnFormat(TextParam: Text[1024])
    begin
        Field10Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field11OnFormat(TextParam: Text[1024])
    begin
        Field11Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field12OnFormat(TextParam: Text[1024])
    begin
        Field12Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field13OnFormat(TextParam: Text[1024])
    begin
        Field13Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field14OnFormat(TextParam: Text[1024])
    begin
        Field14Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field15OnFormat(TextParam: Text[1024])
    begin
        Field15Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field16OnFormat(TextParam: Text[1024])
    begin
        Field16Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field17OnFormat(TextParam: Text[1024])
    begin
        Field17Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field18OnFormat(TextParam: Text[1024])
    begin
        Field18Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field19OnFormat(TextParam: Text[1024])
    begin
        Field19Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;

    local procedure Field20OnFormat(TextParam: Text[1024])
    begin
        Field20Emphasize := IsBold(Rec);

        if Rec."Line Type" = Rec."Line Type"::Available then
            BETFNAvailabilityCalcMgt.SetFullAvail(TextParam);
    end;
}

