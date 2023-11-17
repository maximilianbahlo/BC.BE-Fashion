/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
page 5079412 "BET FN Sales Per Loc And Prd"
{
    // BEDAV USC 01.07.14 Übernahme aus Hagemeyer
    // BEDAV USC 13.07.16 Netto-Werte nicht negativ darstellen (Ticket 720)
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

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
    SourceTableView = where("BET FN Active" = const(true));
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("Branch Filter"; BranchFilter_G)
                {
                    ToolTip = 'Specifies the Branch Filter.';
                    Caption = 'Branch Filter';
                    TableRelation = Location where("BET FN Active" = const(true));

                    trigger OnValidate()
                    begin
                        SetBranchFilter();
                        CurrPage.Update(false);
                    end;
                }
                field("Item Category Filter"; ItemCategoryFilter_G)
                {
                    ToolTip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';
                    TableRelation = "Item Category";

                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field("Item No. Filter"; ItemNoFilter_G)
                {
                    ToolTip = 'Specifies the Item No. Filter.';
                    Caption = 'Item No. Filter';
                    TableRelation = Item;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field("Date Filter"; DateFilter_G)
                {
                    ToolTip = 'Specifies the Date Filter.';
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
                    ToolTip = 'Specifies the Period Type.';
                    Caption = 'View by';

                    trigger OnValidate()
                    begin
                        SetColumns(SetWanted_G::First);
                    end;
                }
                field("Qty. Type"; QtyType_G)
                {
                    ToolTip = 'Specifies the Quantity Type.';
                    Caption = 'View as';
                    OptionCaption = 'Net Change,Balance at Date';

                    trigger OnValidate()
                    begin
                        QtyTypeOnAfterValidate();
                    end;
                }
                field("Value Type"; ValueType_G)
                {
                    ToolTip = 'Specifies the Value Type.';
                    Caption = 'Umsatz anzeigen als';
                    OptionCaption = 'Gross,Net';

                    trigger OnValidate()
                    begin
                        ValueTypeOnAfterValidate();
                    end;
                }
                field("Show Column Name"; ShowColumnName_G)
                {
                    ToolTip = 'Specifies the Show Column Name.';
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
                    field("Code"; Rec.Code)
                    {
                        ToolTip = 'Specifies the Code.';
                    }
                    field(Name; Rec.Name)
                    {
                        ToolTip = 'Specifies the Name.';
                    }
                    field(Address; Rec.Address)
                    {
                        ToolTip = 'Specifies the Address.';
                        Visible = false;
                    }
                    field(City; Rec.City)
                    {
                        ToolTip = 'Specifies the City.';
                        Visible = false;
                    }
                    field(Field1; MATRIX_CellData_G[1])
                    {
                        ToolTip = 'Specifies the Field 1.';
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
                        ToolTip = 'Specifies the Field 2.';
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
                        ToolTip = 'Specifies the Field 3.';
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
                        ToolTip = 'Specifies the Field 4.';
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
                        ToolTip = 'Specifies the Field 5.';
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
                        ToolTip = 'Specifies the Field 6.';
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
                        ToolTip = 'Specifies the Field 7.';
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
                        ToolTip = 'Specifies the Field 8.';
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
                        ToolTip = 'Specifies the Field 9.';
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
                        ToolTip = 'Specifies the Field 10.';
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
                        ToolTip = 'Specifies the Field 11.';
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
                        ToolTip = 'Specifies the Field 12.';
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
            }
            action("Previous Set")
            {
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
                Caption = 'Previous Column';
                ToolTip = 'Previous Column';
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                Caption = 'Next Column';
                ToolTip = 'Next Column';
                Image = NextRecord;

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::NextColumn);
                end;
            }
            action("Next Set")
            {
                Caption = 'Next Set';
                Image = NextSet;
                ToolTip = 'Next Set';

                trigger OnAction()
                begin
                    SetColumns(SetWanted_G::Next);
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
        for Index_L := 1 to CurrSetLength_G do
            MATRIXOnAfterGetRecord(Index_L);
    end;

    trigger OnOpenPage()
    begin
        SetColumns(SetWanted_G::First);
        Rec.SetFilter(Code, BranchFilter_G);
    end;

    var
        MatrixRecords_GT: array[12] of Record Date;
        Field1Visible_G: Boolean;
        Field2Visible_G: Boolean;
        Field3Visible_G: Boolean;
        Field4Visible_G: Boolean;
        Field5Visible_G: Boolean;
        Field6Visible_G: Boolean;
        Field7Visible_G: Boolean;
        Field8Visible_G: Boolean;
        Field9Visible_G: Boolean;
        Field10Visible_G: Boolean;
        Field11Visible_G: Boolean;
        Field12Visible_G: Boolean;
        ShowColumnName_G: Boolean;
        MATRIX_CellData_G: array[12] of Decimal;
        AnalysisPeriodType: Enum "Analysis Period Type";
        CurrSetLength_G: Integer;
        SalesPerLocationAndPeriodLbl: Label 'Sales per Location an Period ML';
        SetWanted_G: Option First,Previous,Same,Next,PreviousColumn,NextColumn;
        ValueType_G: Option Gross,Net;
        QtyType_G: Option "Net Change","Balance at Date";
        DateFilter_G: Text[30];
        BranchFilter_G: Text[100];
        ItemCategoryFilter_G: Text[100];
        ItemNoFilter_G: Text[100];
        PKFirstRecInCurrSet_G: Text[100];
        ColumnSet_G: Text[1024];
        MatrixColumnCaptions_G: array[12] of Text[1024];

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

    local procedure MatrixOnDrillDown(ColumnID_P: Integer)
    var
        ValueEntry_LT: Record "Value Entry";
    begin
        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Location Code", "Item Ledger Entry Type", "Posting Date", "Item No.", "BET FN Item Category Code");
        ValueEntry_LT.SetRange("Location Code", Rec.Code);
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
        ValueEntry_LT.SetRange("Location Code", Rec.Code);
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

    procedure SetBranchFilter()
    begin
        Rec.SetFilter(Code, BranchFilter_G);
    end;
}

