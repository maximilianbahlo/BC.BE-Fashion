/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
page 5232730 "BET FN Sales Per Loc And Prd2"
{
    // #347 BEDAV FL 01.12.16 Objekt NEU
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    Caption = 'Sales per Location an Period';
    DataCaptionExpression = SalesPerLocAndPeriodLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    ShowFilter = true;
    SourceTable = Location;
    SourceTableView = WHERE("BET FN Active" = CONST(true),
                            "BET FN Shop" = CONST(true));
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
                    Tooltip = 'Specifies the Branch Filter.';
                    Caption = 'Branch Filter';
                    TableRelation = Location WHERE("BET FN Active" = CONST(true));

                    trigger OnValidate()
                    begin
                        SetBranchFilter();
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
                field("Period Type"; AnalysisPeriodType)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Period Type.';
                    Caption = 'View by';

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
                    Visible = false;

                    trigger OnValidate()
                    begin
                        QtyTypeOnAfterValidate();
                    end;
                }
                field("Type Col"; Type_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                    Caption = 'Type';
                    OptionCaption = 'Sales,Purchase,Positive Adjt.,Negative Adjt.,Inventory';

                    trigger OnValidate()
                    begin
                        if Type_G = 4 then
                            QtyType_G := 1
                        else
                            QtyType_G := 0;

                        CurrPage.Update(false);
                    end;
                }
                field("Value Type"; ValueType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value Type.';
                    Caption = 'Show As';
                    OptionCaption = 'Real. Gross Sales Amount,Net Sales Amount,Purchase Amount,Exp. Sales Value,Menge';

                    trigger OnValidate()
                    begin
                        ValueTypeOnAfterValidate();
                    end;
                }
                field("Show Column Name"; ShowColumnName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the column name will be shown.';
                    Caption = 'Show Column Name';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        ShowColumnNameOnPush();
                    end;
                }
                field("Start Calculation"; StartCalculation_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Calculation is started.';
                    Caption = 'Calculate';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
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
                    field(Name; Rec.Name)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Name.';
                    }
                    field(Address; Rec.Address)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Address.';
                        Visible = false;
                    }
                    field(City; Rec.City)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the City.';
                        Visible = false;
                    }
                    field(Field1; MATRIX_CellData_G[1])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 1.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[1];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field1Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(1);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(1);
                        end;
                    }
                    field(Field2; MATRIX_CellData_G[2])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 2.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[2];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field2Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(2);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(2);
                        end;
                    }
                    field(Field3; MATRIX_CellData_G[3])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 3.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[3];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field3Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(3);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(3);
                        end;
                    }
                    field(Field4; MATRIX_CellData_G[4])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 4.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[4];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field4Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(4);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(4);
                        end;
                    }
                    field(Field5; MATRIX_CellData_G[5])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 5.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[5];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field5Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(5);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(5);
                        end;
                    }
                    field(Field6; MATRIX_CellData_G[6])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 6.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[6];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field6Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(6);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(6);
                        end;
                    }
                    field(Field7; MATRIX_CellData_G[7])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 7.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[7];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field7Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(7);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(7);
                        end;
                    }
                    field(Field8; MATRIX_CellData_G[8])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 8.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[8];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field8Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(8);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(8);
                        end;
                    }
                    field(Field9; MATRIX_CellData_G[9])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 9.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[9];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field9Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(9);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(9);
                        end;
                    }
                    field(Field10; MATRIX_CellData_G[10])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 10.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[10];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field10Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(10);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(10);
                        end;
                    }
                    field(Field11; MATRIX_CellData_G[11])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 11.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[11];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field11Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(11);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(11);
                        end;
                    }
                    field(Field12; MATRIX_CellData_G[12])
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Field 12.';
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[12];
                        DecimalPlaces = 0 : 0;
                        Editable = false;
                        Visible = Field12Visible_G;

                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(12);
                        end;

                        trigger OnValidate()
                        begin
                            QtyValidate(12);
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
                Image = PreviousSet;
                ToolTip = 'Previous Set';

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

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::NextColumn);
                end;
            }
            action("Next Set")
            {
                ApplicationArea = All;
                Caption = 'Next Set';
                Image = NextSet;
                ToolTip = 'Next Set';

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::Next);
                end;
            }
            action("Berechne Werte")
            {
                ApplicationArea = All;
                Caption = 'Calculate Values';
                Tooltip = 'Calculate Values';
                Image = CalculateCost;
                ShortCutKey = 'F7';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Calculate Values';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                begin
                    StartCalculation_G := true;
                    CurrPage.Update(true);
                    StartCalculation_G := false;

                    //StartCalculation;
                end;
            }
            action("Calculate Values")
            {
                ApplicationArea = All;
                Caption = 'Calculate Values';
                Tooltip = 'Calculate Values.';
                Image = CalculateCost;
                ShortCutKey = 'F7';

                trigger OnAction()
                begin
                    StartCalculation_G := true;
                    CurrPage.Update(true);
                    StartCalculation_G := false;

                    //StartCalculation;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Previous Set_Promoted"; "Previous Set")
                {
                }
                actionref("Previous Column_Promoted"; "Previous Column")
                {
                }
                actionref("Next Column_Promoted"; "Next Column")
                {
                }
                actionref("Next Set_Promoted"; "Next Set")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Index_L: Integer;
    begin
        Clear(MATRIX_CellData_G);
        for Index_L := 1 to CurrSetLength_G do
            MATRIXOnAfterGetRecord(Index_L);
    end;

    trigger OnOpenPage()
    var
        FirstMonth_L: Date;
        LastMonth_L: Date;
    begin
        FirstMonth_L := CalcDate('<-CM>', WorkDate());
        LastMonth_L := CalcDate('<CM>', WorkDate());
        DateFilter_G := Format(FirstMonth_L) + '..' + Format(LastMonth_L);

        SetColumns(SetWanted_G::First);
        Rec.SetFilter(Code, BranchFilter_G);

        AnalysisPeriodType := AnalysisPeriodType::Day;
        SetColumns(SetWanted_G::First);
        Type_G := 0;
        ValueType_G := ValueType_G::Gross;
        QtyType_G := 0;

        // AttachedToCompany_G := CompanyName();
        // SetFilter("Attached to Company",AttachedToCompany_G);

        StartCalculation_G := false;
    end;

    var
        MatrixRecords_GT: array[12] of Record Date;
        AnalysisPeriodType: Enum "Analysis Period Type";
        QtyType_G: Option "Net Change","Balance at Date";
        ValueType_G: Option Gross,Net,Purchase,"Sales Value",Quantity;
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
        Type_G: Option "0","1","2","3","4","5","6","7","8","9","10";
        StartCalculation_G: Boolean;

    procedure StartCalculation()
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalcValuesLbl: Label 'Calc. Values: ';
        Index_L: Integer;
    begin
        if Rec.FindSet() then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(Rec.Count(), CalcValuesLbl);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                for Index_L := 1 to CurrSetLength_G do
                    MATRIXOnAfterGetRecord(Index_L);
            until Rec.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        if Rec.FindFirst() then;
    end;

    procedure SetColumns(SetWanted_P: Option Initial,Previous,Same,Next,PreviousSet,NextSet)
    var
        MatrixMgt_LC: Codeunit "Matrix Management";
    begin
        MatrixMgt_LC.GeneratePeriodMatrixData(SetWanted_P, ArrayLen(MatrixRecords_GT), ShowColumnName_G, AnalysisPeriodType, DateFilter_G, PKFirstRecInCurrSet_G,
          MatrixColumnCaptions_G, ColumnSet_G, CurrSetLength_G, MatrixRecords_GT);
        SetMatrix();
    end;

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

    local procedure MatrixOnDrillDown(ColumnID: Integer)
    var
        ValueEntry_LT: Record "Value Entry";
        Location_LT: Record Location;
    begin
        Location_LT.Get(Rec.Code);

        Location_LT.TestField("BET FN Attached To Company", CompanyName());

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Location Code", "Item Ledger Entry Type", "Posting Date", "Item No.", "BET FN Item Category Code");
        ValueEntry_LT.SetRange("Location Code", Rec.Code);
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
        SetDateFilter(ColumnID, ValueEntry_LT);
        ValueEntry_LT.SetFilter("Item No.", ItemNoFilter_G);
        ValueEntry_LT.SetFilter("BET FN Item Category Code", ItemCategoryFilter_G);
        Page.Run(0, ValueEntry_LT);
    end;

    local procedure MATRIXOnAfterGetRecord(ColumnOrdinal_P: Integer)
    var
        ValueEntry_LT: Record "Value Entry";
        Location_LT: Record Location;
        StockValueEntry_LT: Record "BET FN Stock Value Entry";
    begin
        Location_LT.Get(Rec.Code);

        MATRIX_CellData_G[ColumnOrdinal_P] := 0;
        if not StartCalculation_G then
            exit;
        //SetDateFilter(ColumnOrdinal_P,ValueEntry_LT);

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Location Code", "Item Ledger Entry Type", "Posting Date", "Item No.", "BET FN Item Category Code");
        ValueEntry_LT.ChangeCompany(Location_LT."BET FN Attached To Company");
        ValueEntry_LT.SetRange("Location Code", Rec.Code);
        if Type_G in [0] then
            ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale)
        else
            if Type_G in [1] then
                ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Purchase)
            else
                if Type_G in [2] then
                    ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::"Positive Adjmt.")
                else
                    if Type_G in [3] then
                        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::"Negative Adjmt.");
        SetDateFilter(ColumnOrdinal_P, ValueEntry_LT);
        ValueEntry_LT.SetFilter("Item No.", ItemNoFilter_G);
        ValueEntry_LT.SetFilter("BET FN Item Category Code", ItemCategoryFilter_G);
        if not ValueEntry_LT.IsEmpty() then
            case Type_G of
                0:        // Verkäufe
                          // begin
                          // if ValueType_G = ValueType_G::Gross then begin
                          //     ValueEntry_LT.CalcSums("Realized Gross Sales Amount");
                          //     MATRIX_CellData_G[ColumnOrdinal_P] := -ValueEntry_LT."Realized Gross Sales Amount";
                          // end else
                          //     if ValueType_G = ValueType_G::Net then begin
                          //         ValueEntry_LT.CalcSums("Sales Amount (Actual)", "Sales Amount (Expected)");
                          //         MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Sales Amount (Actual)" +
                          //                                                ValueEntry_LT."Sales Amount (Expected)";
                          //     end else
                          //         if ValueType_G = ValueType_G::Quantity then begin
                          //             ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                          //             MATRIX_CellData_G[ColumnOrdinal_P] := -ValueEntry_LT."Item Ledger Entry Quantity";
                          //         end else
                          //             if ValueType_G = ValueType_G::Purchase then begin
                          //                 ValueEntry_LT.CalcSums("Cost Amount (Expected)", "Cost Amount (Actual)");
                          //                 MATRIX_CellData_G[ColumnOrdinal_P] := -ValueEntry_LT."Cost Amount (Actual)" +
                          //                                                       -ValueEntry_LT."Cost Amount (Expected)";
                          //             end;
                    case ValueType_G of
                        ValueType_G::Gross:
                            begin
                                ValueEntry_LT.CalcSums("BET FN Realized Gs Sales Amt");
                                MATRIX_CellData_G[ColumnOrdinal_P] := -ValueEntry_LT."BET FN Realized Gs Sales Amt";
                            end;
                        ValueType_G::Net:
                            begin
                                ValueEntry_LT.CalcSums("Sales Amount (Actual)", "Sales Amount (Expected)");
                                MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Sales Amount (Actual)" +
                                                                    ValueEntry_LT."Sales Amount (Expected)";
                            end;
                        ValueType_G::Quantity:
                            begin
                                ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                                MATRIX_CellData_G[ColumnOrdinal_P] := -ValueEntry_LT."Item Ledger Entry Quantity";
                            end;
                        ValueType_G::Purchase:
                            begin
                                ValueEntry_LT.CalcSums("Cost Amount (Expected)", "Cost Amount (Actual)");
                                MATRIX_CellData_G[ColumnOrdinal_P] := -ValueEntry_LT."Cost Amount (Actual)" +
                                                                    -ValueEntry_LT."Cost Amount (Expected)";
                            end;
                    end;
                1:        // Einkauf
                    if ValueType_G = ValueType_G::Quantity then begin
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Item Ledger Entry Quantity";
                    end else
                        if ValueType_G = ValueType_G::Purchase then begin
                            ValueEntry_LT.CalcSums("Cost Amount (Expected)", "Cost Amount (Actual)");
                            MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Cost Amount (Actual)" +
                                                                    ValueEntry_LT."Cost Amount (Expected)";
                        end;
                2:        // Zugänge
                    if ValueType_G = ValueType_G::Quantity then begin
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Item Ledger Entry Quantity";
                    end else
                        if ValueType_G = ValueType_G::Purchase then begin
                            ValueEntry_LT.CalcSums("Cost Amount (Expected)", "Cost Amount (Actual)");
                            MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Cost Amount (Actual)" +
                                                                    ValueEntry_LT."Cost Amount (Expected)";
                        end;
                3:        // Abgänge
                    if ValueType_G = ValueType_G::Quantity then begin
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Item Ledger Entry Quantity";
                    end else
                        if ValueType_G = ValueType_G::Purchase then begin
                            ValueEntry_LT.CalcSums("Cost Amount (Expected)", "Cost Amount (Actual)");
                            MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Cost Amount (Actual)" +
                                                                    ValueEntry_LT."Cost Amount (Expected)";
                        end;
                4:      // Bestand
                    if ValueType_G = ValueType_G::Quantity then begin
                        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                        MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Item Ledger Entry Quantity";
                    end else
                        if ValueType_G = ValueType_G::Purchase then begin
                            ValueEntry_LT.CalcSums("Cost Amount (Expected)", "Cost Amount (Actual)");
                            MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Cost Amount (Actual)" +
                                                                    ValueEntry_LT."Cost Amount (Expected)";
                        end;
            end else
            MATRIX_CellData_G[ColumnOrdinal_P] := 0;

        // VK - Lagerwert
        StockValueEntry_LT.Reset();
        StockValueEntry_LT.SetRange("Location Code", Rec.Code);
        StockValueEntry_LT.ChangeCompany(Location_LT."BET FN Attached To Company");
        StockValueEntry_LT.SetFilter("Posting Date", ValueEntry_LT.GetFilter("Posting Date"));
        if Type_G in [0] then
            StockValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale)
        else
            if Type_G in [1] then
                StockValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Purchase)
            else
                if Type_G in [2] then
                    StockValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::"Positive Adjmt.")
                else
                    if Type_G in [3] then
                        StockValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::"Negative Adjmt.");
        if not StockValueEntry_LT.IsEmpty() then
            if ValueType_G = ValueType_G::"Sales Value" then begin
                StockValueEntry_LT.CalcSums("Sales Stock Value");
                if Type_G = 0 then
                    MATRIX_CellData_G[ColumnOrdinal_P] := -StockValueEntry_LT."Sales Stock Value"
                else
                    MATRIX_CellData_G[ColumnOrdinal_P] := StockValueEntry_LT."Sales Stock Value";

            end;
    end;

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

    local procedure QtyValidate(ColumnID: Integer)
    begin
    end;

    local procedure ShowColumnNameOnPush()
    begin
        SetColumns(SetWanted_G::Same);

        //SetMatrix();
    end;

    local procedure SetDateFilter(ColumnID_P: Integer; var ValueEntry_PT: Record "Value Entry")
    begin
        if DateFilter_G <> '' then
            MatrixRecords_GT[ColumnID_P].SetFilter("Period Start", DateFilter_G)
        else
            MatrixRecords_GT[ColumnID_P].SetRange("Period Start");

        if QtyType_G = QtyType_G::"Net Change" then
            if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
                ValueEntry_PT.SetRange("Posting Date", MatrixRecords_GT[ColumnID_P]."Period Start")
            else
                ValueEntry_PT.SetRange("Posting Date", MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
        else
            ValueEntry_PT.SetRange("Posting Date", 0D, MatrixRecords_GT[ColumnID_P]."Period End");
    end;

    procedure SetBranchFilter()
    begin
        Rec.SetFilter(Code, BranchFilter_G);
    end;
}

