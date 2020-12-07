/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
page 5079412 "BET FN Sales Per Loc And Prd"
{
    // BEDAV USC 01.07.14 Übernahme aus Hagemeyer
    // BEDAV USC 13.07.16 Netto-Werte nicht negativ darstellen (Ticket 720)
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Sales per Location an Period';
    DataCaptionExpression = SalesPerLocationAndPeriodLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SaveValues = true;
    ShowFilter = true;
    SourceTable = Location;
    SourceTableView = WHERE("BET FN Active" = CONST(true));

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
                field("Value Type"; ValueType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value Type.';
                    Caption = 'Umsatz anzeigen als';
                    OptionCaption = 'Gross,Net';

                    trigger OnValidate()
                    begin
                        ValueTypeOnAfterValidate();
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
            }
            group(Zeilen)
            {
                Caption = 'Zeilen';
                repeater(Control1117300010)
                {
                    ShowCaption = false;
                    field("Code"; Code)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Code.';
                    }
                    field(Name; Name)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Name.';
                    }
                    field(Address; Address)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Address.';
                        Visible = false;
                    }
                    field(City; City)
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
                        Tooltip = 'Specifies the Field 2.';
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
                        Tooltip = 'Specifies the Field 3.';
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
                        Tooltip = 'Specifies the Field 4.';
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
                        Tooltip = 'Specifies the Field 5.';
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
                        Tooltip = 'Specifies the Field 6.';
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
                        Tooltip = 'Specifies the Field 7.';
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
                        Tooltip = 'Specifies the Field 8.';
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
                        Tooltip = 'Specifies the Field 9.';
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
                        Tooltip = 'Specifies the Field 10.';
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
                        Tooltip = 'Specifies the Field 11.';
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
                        Tooltip = 'Specifies the Field 12.';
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
                Image = PreviousSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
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
                Image = NextSet;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Next Set';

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
        for Index_L := 1 to CurrSetLength_G do
            MATRIXOnAfterGetRecord(Index_L);
    end;

    trigger OnOpenPage()
    begin
        SetColumns(SetWanted_G::First);
        SetFilter(Code, BranchFilter_G);
    end;

    var
        MatrixRecords_GT: array[12] of Record Date;
        PeriodType_G: Option Day,Week,Month,Quarter,Year,"Accounting Period";
        QtyType_G: Option "Net Change","Balance at Date";
        ValueType_G: Option Gross,Net;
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
        SalesPerLocationAndPeriodLbl: Label 'Sales per Location an Period ML';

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
        ValueEntry_LT: Record "Value Entry";
    begin
        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Location Code", "Item Ledger Entry Type", "Posting Date", "Item No.", "BET FN Item Category Code");
        ValueEntry_LT.SetRange("Location Code", Code);
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
        SetDateFilter(ColumnID_P, ValueEntry_LT);
        ValueEntry_LT.SetFilter("Item No.", ItemNoFilter_G);
        ValueEntry_LT.SetFilter("BET FN Item Category Code", ItemCategoryFilter_G);
        Page.Run(0, ValueEntry_LT);
    end;

    local procedure MATRIXOnAfterGetRecord(ColumnOrdinal_P: Integer)
    var
        ValueEntry_LT: Record "Value Entry";
    begin
        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Location Code", "Item Ledger Entry Type", "Posting Date", "Item No.", "BET FN Item Category Code");
        ValueEntry_LT.SetRange("Location Code", Code);
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
        SetDateFilter(ColumnOrdinal_P, ValueEntry_LT);
        ValueEntry_LT.SetFilter("Item No.", ItemNoFilter_G);
        ValueEntry_LT.SetFilter("BET FN Item Category Code", ItemCategoryFilter_G);
        if not ValueEntry_LT.IsEmpty() then begin
            if ValueType_G = ValueType_G::Gross then begin
                ValueEntry_LT.CalcSums("BET FN Realized Gs Sales Amt");
                MATRIX_CellData_G[ColumnOrdinal_P] := -ValueEntry_LT."BET FN Realized Gs Sales Amt";
            end else begin
                ValueEntry_LT.CalcSums("Sales Amount (Actual)", "Sales Amount (Expected)");

                // BEDAV USC 13.07.16...
                // statt:
                // MATRIX_CellData_G[ColumnOrdinal_P] := - ValueEntry_LT."Sales Amount (Actual)" +
                //                                       - ValueEntry_LT."Sales Amount (Expected)";
                MATRIX_CellData_G[ColumnOrdinal_P] := ValueEntry_LT."Sales Amount (Actual)" +
                                                       ValueEntry_LT."Sales Amount (Expected)";
                // ...BEDAV USC 13.07.16
            end;
        end else
            MATRIX_CellData_G[ColumnOrdinal_P] := 0;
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

    [Scope('OnPrem')]
    procedure SetBranchFilter()
    begin
        SetFilter(Code, BranchFilter_G);
    end;
}

