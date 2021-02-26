/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407655 "BET FN Sales Per Chnl And Prd"
{
    // BEDAV USC 01.07.14 Übernahme aus Hagemeyer
    // BEDAV SF 14.03.16 Archiv mit berücksichtigen
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    Caption = 'Sales per Webshop Channel an Period';
    DataCaptionExpression = SalesPerLocAndPeriodLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SaveValues = true;
    ShowFilter = true;
    SourceTable = "BET FN WS Channel";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Branch Filter"; BranchFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';
                    TableRelation = Location WHERE("BET FN Active" = CONST(true));

                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field("Item Category Filter"; ItemCategoryFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';
                    TableRelation = "Item Category";
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field("Item No. Filter"; ItemNoFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. Filter.';
                    Caption = 'Item No. Filter';
                    TableRelation = Item;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field("Date Filter"; DateFilter_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Filter.';
                    Caption = 'Date Filter';

                    trigger OnValidate()
                    var
                        FilterTokens_LC: Codeunit "Filter Tokens";
                    begin
                        FilterTokens_LC.MakeDateFilter(DateFilter_G);
                        SetColumns(SetWanted_G::First);
                    end;
                }
                field("Period Type"; PeriodType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Period Type.';
                    Caption = 'View by';
                    OptionCaption = 'Day,Week,Month,Quarter,Year,Accounting Period';

                    trigger OnValidate()
                    begin
                        SetColumns(SetWanted_G::First);
                    end;
                }
                field("Qty. Type"; QtyType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Type.';
                    Caption = 'View as';
                    OptionCaption = 'Net Change,Balance at Date';

                    trigger OnValidate()
                    begin
                        QtyTypeOnAfterValidate();
                    end;
                }
                field("Show Column Name"; ShowColumnName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show Column Name.';
                    Caption = 'Show Column Name';

                    trigger OnValidate()
                    begin
                        ShowColumnNameOnPush();
                    end;
                }
                field("Value Type"; ValueType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of Display.';
                    Caption = 'Type of Display';
                    OptionCaption = 'Amount (LCY) Net (Items),Quantity (Items),Count Documents';

                    trigger OnValidate()
                    begin
                        ValueTypeOnAfterValidate();
                    end;
                }
            }
            group(Zeilen)
            {
                Caption = 'Zeilen';
                repeater(Control1117300010)
                {
                    ShowCaption = false;
                    field("Code"; Rec.Code)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Code.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field(Field1; MATRIX_CellData_G[1])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field1.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[1];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field1Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(1);
                        end;
                    }
                    field(Field2; MATRIX_CellData_G[2])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field2.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[2];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field2Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(2);
                        end;
                    }
                    field(Field3; MATRIX_CellData_G[3])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field3.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[3];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field3Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(3);
                        end;
                    }
                    field(Field4; MATRIX_CellData_G[4])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field4.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[4];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field4Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(4);
                        end;
                    }
                    field(Field5; MATRIX_CellData_G[5])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field5.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[5];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field5Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(5);
                        end;
                    }
                    field(Field6; MATRIX_CellData_G[6])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field6.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[6];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field6Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(6);
                        end;
                    }
                    field(Field7; MATRIX_CellData_G[7])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field7.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[7];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field7Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(7);
                        end;
                    }
                    field(Field8; MATRIX_CellData_G[8])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field8.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[8];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field8Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(8);
                        end;
                    }
                    field(Field9; MATRIX_CellData_G[9])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field9.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[9];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field9Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(9);
                        end;
                    }
                    field(Field10; MATRIX_CellData_G[10])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field10.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[10];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field10Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(10);
                        end;
                    }
                    field(Field11; MATRIX_CellData_G[11])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field11.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[11];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field11Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(11);
                        end;
                    }
                    field(Field12; MATRIX_CellData_G[12])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field12.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[12];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field12Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(12);
                        end;
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
            }
            action("Previous Set")
            {
                ApplicationArea = All;
                Caption = 'Previous Set';
                Tooltip = 'Previous Set';
                Image = PreviousSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::Previous);
                end;
            }
            action("Previous Column")
            {
                ApplicationArea = All;
                Caption = 'Previous Column';
                Tooltip = 'Previous Column';
                Image = PreviousRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                ApplicationArea = All;
                Caption = 'Next Column';
                Tooltip = 'Next Column';
                Image = NextRecord;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::NextColumn);
                end;
            }
            action("Next Set")
            {
                ApplicationArea = All;
                Caption = 'Next Set';
                Tooltip = 'Next Set';
                Image = NextSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::Next);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Index_L: Integer;
    begin
        for Index_L := 1 to CurrSetLength_G do begin
            MATRIXOnAfterGetRecord(Index_L);
            MATRIXArchiveOnAfterGetRecord(Index_L); //BEDAV SF 14.03.16
        end;
    end;

    trigger OnOpenPage()
    begin
        SetColumns(SetWanted_G::First);
        Rec.SetFilter(Code, BranchFilter_G);

        Rec.SetRange("Import deactivate", false);
    end;

    var
        MatrixRecords_GT: array[12] of Record Date;
        PeriodType_G: Option Day,Week,Month,Quarter,Year,"Accounting Period";
        QtyType_G: Option "Net Change","Balance at Date";
        DateFilter_G: Text[30];
        ShowColumnName_G: Boolean;
        MatrixColumnCaptions_G: array[12] of Text[1024];
        ColumnSet_G: Text[1024];
        SetWanted_G: Option First,Previous,Same,Next,PreviousColumn,NextColumn;
        PKFirstRecInCurrSet_G: Text[100];
        CurrSetLength_G: Integer;
        MATRIX_CellData_G: array[12] of Decimal;
        BranchFilter_G: Text[100];
        ItemNoFilter_G: Text[100];
        ItemCategoryFilter_G: Text[100];
        [InDataSet]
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
        SalesPerLocAndPeriodLbl: Label 'Sales per Location an Period ML';
        ValueType_G: Option Amount,Quantity,"Count Documents";

    [Scope('OnPrem')]
    procedure SetColumns(SetWanted_P: Option Initial,Previous,Same,Next,PreviousSet,NextSet)
    var
        MatrixMgt_LC: Codeunit "Matrix Management";
    begin
        MatrixMgt_LC.GeneratePeriodMatrixData(SetWanted_P, ArrayLen(MatrixRecords_GT), ShowColumnName_G, PeriodType_G, DateFilter_G, PKFirstRecInCurrSet_G,
          MatrixColumnCaptions_G, ColumnSet_G, CurrSetLength_G, MatrixRecords_GT);
        SetMatrix();
    end;

    [Scope('OnPrem')]
    procedure SetMatrix()
    var
        Index_L: Integer;
    begin
        for Index_L := 1 to ArrayLen(MatrixRecords_GT) do
            if MatrixColumnCaptions_G[Index_L] = '' then
                MatrixColumnCaptions_G[Index_L] := ' ';

        SetVisible();
        CurrPage.Update(false);
    end;

    local procedure QtyTypeOnAfterValidate()
    begin
        SetMatrix();
    end;

    local procedure ValueTypeOnAfterValidate()
    begin
        SetMatrix();
    end;

    local procedure MatrixOnDrillDown(ColumnID_P: Integer)
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetCurrentKey("BET FN WS Channel Code");
        SalesHeader_LT.SetRange("BET FN WS Channel Code", Rec.Code);
        SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SetDateFilterOrder(ColumnID_P, SalesHeader_LT);
        if not SalesHeader_LT.IsEmpty() then
            Page.Run(0, SalesHeader_LT);

        MatrixArchiveOnDrillDown(ColumnID_P);//BEDAV SF 14.03.16
    end;

    local procedure MATRIXOnAfterGetRecord(ColumnOrdinal_P: Integer)
    var
        SalesHeader_LT: Record "Sales Header";
        SalesperChannelStatistic_LQ: Query "BET FN Sales Per Channel Stats";
    begin
        Clear(SalesperChannelStatistic_LQ);
        SalesperChannelStatistic_LQ.SetRange(Document_Type_Filter, SalesperChannelStatistic_LQ.Document_Type_Filter::Order);
        SalesperChannelStatistic_LQ.SetRange(Webshop_Channel_Code_Filter, Rec.Code);
        SalesperChannelStatistic_LQ.SetRange(Type_Filter, SalesperChannelStatistic_LQ.Type_Filter::Item);
        if ItemNoFilter_G <> '' then
            SalesperChannelStatistic_LQ.SetFilter(No_Filter, ItemNoFilter_G);
        SalesperChannelStatistic_LQ.SetFilter(Item_Category_Code_Filter, ItemCategoryFilter_G);
        SalesperChannelStatistic_LQ.SetFilter(Location_Code_Filter, BranchFilter_G);
        SetDateFilter(ColumnOrdinal_P, SalesperChannelStatistic_LQ);

        MATRIX_CellData_G[ColumnOrdinal_P] := 0;
        if SalesperChannelStatistic_LQ.Open() then
            while SalesperChannelStatistic_LQ.Read() do
                case ValueType_G of
                    ValueType_G::Amount:
                        MATRIX_CellData_G[ColumnOrdinal_P] += SalesperChannelStatistic_LQ.Sum_Amount_LCY;
                    ValueType_G::Quantity:
                        MATRIX_CellData_G[ColumnOrdinal_P] += SalesperChannelStatistic_LQ.Sum_Quantity;
                    ValueType_G::"Count Documents":
                        begin
                            SalesHeader_LT.Reset();
                            SalesHeader_LT.SetCurrentKey("BET FN WS Channel Code");
                            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
                            SalesHeader_LT.SetRange("BET FN WS Channel Code", Rec.Code);
                            SetDateFilterOrder(ColumnOrdinal_P, SalesHeader_LT);

                            MATRIX_CellData_G[ColumnOrdinal_P] += SalesHeader_LT.Count();
                        end;
                end;
    end;

    [Scope('OnPrem')]
    procedure SetVisible()
    begin
        Field1Visible_G := MatrixColumnCaptions_G[1] <> '';
        Field2Visible_G := MatrixColumnCaptions_G[2] <> '';
        Field3Visible_G := MatrixColumnCaptions_G[3] <> '';
        Field4Visible_G := MatrixColumnCaptions_G[4] <> '';
        Field5Visible_G := MatrixColumnCaptions_G[5] <> '';
        Field6Visible_G := MatrixColumnCaptions_G[6] <> '';
        Field7Visible_G := MatrixColumnCaptions_G[7] <> '';
        Field8Visible_G := MatrixColumnCaptions_G[8] <> '';
        Field9Visible_G := MatrixColumnCaptions_G[9] <> '';
        Field10Visible_G := MatrixColumnCaptions_G[10] <> '';
        Field11Visible_G := MatrixColumnCaptions_G[11] <> '';
        Field12Visible_G := MatrixColumnCaptions_G[12] <> '';
    end;

    local procedure ShowColumnNameOnPush()
    begin
        SetColumns(SetWanted_G::Same);
    end;

    local procedure SetDateFilter(ColumnID_P: Integer; var SalesperChannelStatistic_LQ: Query "BET FN Sales Per Channel Stats")
    begin
        if DateFilter_G <> '' then
            MatrixRecords_GT[ColumnID_P].SetFilter("Period Start", DateFilter_G)
        else
            MatrixRecords_GT[ColumnID_P].SetRange("Period Start");

        if QtyType_G = QtyType_G::"Net Change" then
            if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
                SalesperChannelStatistic_LQ.SetRange(Order_Date_Filter, MatrixRecords_GT[ColumnID_P]."Period Start")
            else
                SalesperChannelStatistic_LQ.SetRange(Order_Date_Filter, MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
        else
            SalesperChannelStatistic_LQ.SetRange(Order_Date_Filter, 0D, MatrixRecords_GT[ColumnID_P]."Period End");
    end;

    local procedure SetDateFilterOrder(ColumnID_P: Integer; var SalesHeader_PT: Record "Sales Header")
    begin
        if DateFilter_G <> '' then
            MatrixRecords_GT[ColumnID_P].SetFilter("Period Start", DateFilter_G)
        else
            MatrixRecords_GT[ColumnID_P].SetRange("Period Start");

        if QtyType_G = QtyType_G::"Net Change" then
            if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
                SalesHeader_PT.SetRange("Order Date", MatrixRecords_GT[ColumnID_P]."Period Start")
            else
                SalesHeader_PT.SetRange("Order Date", MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
        else
            SalesHeader_PT.SetRange("Order Date", 0D, MatrixRecords_GT[ColumnID_P]."Period End");
    end;

    local procedure MATRIXArchiveOnAfterGetRecord(ColumnOrdinal_P: Integer)
    var
        SalesHeader_LT: Record "Sales Header";
        SalesArcperChannelStatistic_LQ: Query "BET FN Sales Arch Chnl Stats";
    begin
        //BEDAV SF 14.03.16 archiv mit berücksichtigen
        Clear(SalesArcperChannelStatistic_LQ);
        SalesArcperChannelStatistic_LQ.SetRange(Document_Type_Filter, SalesArcperChannelStatistic_LQ.Document_Type_Filter::Order);
        SalesArcperChannelStatistic_LQ.SetRange(Webshop_Channel_Code_Filter, Rec.Code);
        SalesArcperChannelStatistic_LQ.SetRange(Type_Filter, SalesArcperChannelStatistic_LQ.Type_Filter::Item);
        if ItemNoFilter_G <> '' then
            SalesArcperChannelStatistic_LQ.SetFilter(No_Filter, ItemNoFilter_G);
        SalesArcperChannelStatistic_LQ.SetFilter(Item_Category_Code_Filter, ItemCategoryFilter_G);
        SalesArcperChannelStatistic_LQ.SetFilter(Location_Code_Filter, BranchFilter_G);
        SetDateFilterArchive(ColumnOrdinal_P, SalesArcperChannelStatistic_LQ);

        //MATRIX_CellData_G[ColumnOrdinal_P] := 0;
        if SalesArcperChannelStatistic_LQ.Open() then
            while SalesArcperChannelStatistic_LQ.Read() do
                case ValueType_G of
                    ValueType_G::Amount:
                        MATRIX_CellData_G[ColumnOrdinal_P] += SalesArcperChannelStatistic_LQ.Sum_Amount_LCY;
                    ValueType_G::Quantity:
                        MATRIX_CellData_G[ColumnOrdinal_P] += SalesArcperChannelStatistic_LQ.Sum_Quantity;
                    ValueType_G::"Count Documents":
                        begin
                            SalesHeader_LT.Reset();
                            SalesHeader_LT.SetCurrentKey("BET FN WS Channel Code");
                            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
                            SalesHeader_LT.SetRange("BET FN WS Channel Code", Rec.Code);
                            SetDateFilterOrder(ColumnOrdinal_P, SalesHeader_LT);

                            MATRIX_CellData_G[ColumnOrdinal_P] += SalesHeader_LT.Count();
                        end;
                end;
    end;

    local procedure MatrixArchiveOnDrillDown(ColumnID_P: Integer)
    var
        SalesHeaderArchive_LT: Record "Sales Header Archive";
    begin
        //BEDAV SF 14.03.16
        SalesHeaderArchive_LT.Reset();
        SalesHeaderArchive_LT.SetCurrentKey("BET FN WS Channel Code");
        SalesHeaderArchive_LT.SetRange("BET FN WS Channel Code", Rec.Code);
        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
        SetDateFilterOrderArchive(ColumnID_P, SalesHeaderArchive_LT);
        if not SalesHeaderArchive_LT.IsEmpty() then
            Page.Run(0, SalesHeaderArchive_LT);
    end;

    local procedure SetDateFilterArchive(ColumnID_P: Integer; var SalesArcperChannelStatistic_LQ: Query "BET FN Sales Arch Chnl Stats")
    begin
        //BEDAV SF 14.03.16 archiv mit berücksichtigen
        if DateFilter_G <> '' then
            MatrixRecords_GT[ColumnID_P].SetFilter("Period Start", DateFilter_G)
        else
            MatrixRecords_GT[ColumnID_P].SetRange("Period Start");

        if QtyType_G = QtyType_G::"Net Change" then
            if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
                SalesArcperChannelStatistic_LQ.SetRange(Order_Date_Filter, MatrixRecords_GT[ColumnID_P]."Period Start")
            else
                SalesArcperChannelStatistic_LQ.SetRange(Order_Date_Filter, MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
        else
            SalesArcperChannelStatistic_LQ.SetRange(Order_Date_Filter, 0D, MatrixRecords_GT[ColumnID_P]."Period End");
    end;

    local procedure SetDateFilterOrderArchive(ColumnID_P: Integer; var SalesHeaderArchive_PT: Record "Sales Header Archive")
    begin
        if DateFilter_G <> '' then
            MatrixRecords_GT[ColumnID_P].SetFilter("Period Start", DateFilter_G)
        else
            MatrixRecords_GT[ColumnID_P].SetRange("Period Start");

        if QtyType_G = QtyType_G::"Net Change" then
            if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
                SalesHeaderArchive_PT.SetRange("Order Date", MatrixRecords_GT[ColumnID_P]."Period Start")
            else
                SalesHeaderArchive_PT.SetRange("Order Date", MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
        else
            SalesHeaderArchive_PT.SetRange("Order Date", 0D, MatrixRecords_GT[ColumnID_P]."Period End");
    end;
}

