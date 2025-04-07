/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407620 "BET FN Curr Plan Requirements"
{
    Caption = 'Currency Requirements';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SaveValues = true;
    ShowFilter = true;
    SourceTable = Vendor;
    ApplicationArea = All;
    UsageCategory = Documents;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(CurrencyFilter_G2; CurrencyFilter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Currency Filter';
                    TableRelation = Currency;
                    ToolTip = 'Specifies the value of the Currency Filter field.';
                    trigger OnValidate()
                    begin
                        ValueTypeOnAfterValidate();
                        CurrPage.Update(false);
                    end;
                }
                field(PeriodType_G2; PeriodType_G)
                {
                    ApplicationArea = All;
                    Caption = 'View by';
                    ToolTip = 'Specifies the value of the View by field.';
                    trigger OnValidate()
                    begin
                        SetColumns(SetWanted_G::First);
                    end;
                }
                field(ValueType_G2; ValueType_G)
                {
                    ApplicationArea = All;
                    Caption = 'Type of Display';
                    ToolTip = 'Specifies the value of the Type of Display field.';
                    trigger OnValidate()
                    begin
                        ValueTypeOnAfterValidate();
                    end;
                }
                field(ShowColumnName_G2; ShowColumnName_G)
                {
                    ApplicationArea = All;
                    Caption = 'Show Column Name';
                    ToolTip = 'Specifies the value of the Show Column Name field.';
                    trigger OnValidate()
                    begin
                        ShowColumnNameOnPush();
                    end;
                }
                field(ShowJustMovement_G2; ShowJustMovement_G)
                {
                    ApplicationArea = All;
                    Caption = 'Just Movement';
                    ToolTip = 'Specifies the value of the Just Movement field.';
                    trigger OnValidate()
                    begin
                        ValueTypeOnAfterValidate();
                        CurrPage.Update();
                    end;
                }
            }
            group(Control73315)
            {
                Caption = 'Zeilen';
                repeater(Control73314)
                {
                    field(No; Rec."No.")
                    {
                        ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                    }
                    field(Name; Rec.Name)
                    {
                        ToolTip = 'Specifies the vendor''s name. You can enter a maximum of 30 characters, both numbers and letters.';
                    }
                    field(NoOfOrders; Rec."No. of Orders")
                    {
                        Editable = false;
                        Visible = false;
                        ToolTip = 'Specifies the number of purchase orders that exist for the vendor.';
                    }
                    field(Field1; MATRIX_CellData_G[1])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[1];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field1Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[1] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(1);
                        end;
                    }
                    field(Field2; MATRIX_CellData_G[2])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[2];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field2Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[2] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(2);
                        end;
                    }
                    field(Field3; MATRIX_CellData_G[3])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[3];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field3Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[3] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(3);
                        end;
                    }
                    field(Field4; MATRIX_CellData_G[4])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[4];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field4Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[4] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(4);
                        end;
                    }
                    field(Field5; MATRIX_CellData_G[5])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[5];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field5Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[5] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(5);
                        end;
                    }
                    field(Field6; MATRIX_CellData_G[6])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[6];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field6Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[6] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(6);
                        end;
                    }
                    field(Field7; MATRIX_CellData_G[7])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[7];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field7Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[7] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(7);
                        end;
                    }
                    field(Field8; MATRIX_CellData_G[8])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[8];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field8Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[8] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(8);
                        end;
                    }
                    field(Field9; MATRIX_CellData_G[9])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[9];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field9Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[9] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(9);
                        end;
                    }
                    field(Field10; MATRIX_CellData_G[10])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[10];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field10Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[10] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(10);
                        end;
                    }
                    field(Field11; MATRIX_CellData_G[11])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[11];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field11Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[11] field.';
                        trigger OnDrillDown()
                        begin
                            MatrixOnDrillDown(11);
                        end;
                    }
                    field(Field12; MATRIX_CellData_G[12])
                    {
                        BlankZero = true;
                        CaptionClass = '3,' + MatrixColumnCaptions_G[12];
                        DecimalPlaces = 0 : 5;
                        Editable = false;
                        Visible = Field12Visible_G;
                        ToolTip = 'Specifies the value of the MATRIX_CellData_G[12] field.';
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
            group(Functions)
            {
                Caption = 'F&unctions';
                action(PreviousSet)
                {
                    Caption = 'Previous Set';
                    Image = PreviousSet;
                    ToolTip = 'Previous Set.';

                    trigger OnAction()
                    begin
                        SetColumns(SetWanted_G::Previous);
                    end;
                }
                action(PreviousColumn)
                {
                    Caption = 'Previous Column';
                    Image = PreviousRecord;
                    ToolTip = 'Previous Column.';
                    trigger OnAction()
                    begin
                        SetColumns(SetWanted_G::PreviousColumn);
                    end;
                }
                action(NextColumn)
                {
                    Caption = 'Next Column';
                    Image = NextRecord;
                    ToolTip = 'Next Column.';
                    trigger OnAction()
                    begin
                        SetColumns(SetWanted_G::NextColumn);
                    end;
                }
                action(NextSet)
                {
                    Caption = 'Next Set';
                    Image = NextSet;
                    ToolTip = 'Next Set.';

                    trigger OnAction()
                    begin
                        SetColumns(SetWanted_G::Next);
                    end;
                }
            }
        }
        area(Promoted)
        {
            actionref(PreviousSet_Promoted; PreviousSet)
            {
            }
            actionref(PreviousColumn_Promoted; PreviousColumn)
            {
            }
            actionref(NextColumn_Promoted; NextColumn)
            {
            }
            actionref(NextSet_Promoted; NextSet)
            {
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
        PeriodType_G := PeriodType_G::Month;
        SetColumns(SetWanted_G::First);
    end;

    var
        MatrixRecords_GT: array[12] of Record Date;
        CurrencyFilter_G: Text[100];
        MatrixColumnCaptions_G: array[12] of Text[1024];
        MATRIX_CellData_G: array[12] of Decimal;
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
        CurrSetLength_G: Integer;
        ValueType_G: Enum "BET FN Curr Plan Value Type";
        ShowColumnName_G: Boolean;
        PeriodType_G: Enum "Analysis Period Type";
        DateFilter_G: Text[30];
        PKFirstRecInCurrSet_G: Text;
        ColumnSet_G: Text;
        SetWanted_G: Option First,Previous,Same,Next,PreviousColumn,NextColumn;
        ShowJustMovement_G: Boolean;

    /// <summary>
    /// SetColumns.
    /// </summary>
    /// <param name="SetWanted_P">Option Initial,Previous,Same,Next,PreviousSet,NextSet.</param>
    procedure SetColumns(SetWanted_P: Option Initial,Previous,Same,Next,PreviousSet,NextSet)
    var
        MatrixManagement: Codeunit "Matrix Management";
    begin
        MatrixManagement.GeneratePeriodMatrixData(SetWanted_P, ArrayLen(MatrixRecords_GT), ShowColumnName_G, PeriodType_G, DateFilter_G, PKFirstRecInCurrSet_G,
            MatrixColumnCaptions_G, ColumnSet_G, CurrSetLength_G, MatrixRecords_GT);
        SetMatrix();
        SetJustMovement();
    end;

    /// <summary>
    /// Ensures correct format of matrix structure: sets whitespaces, updates visibility settings and refreshes page.
    /// </summary>
    procedure SetMatrix()
    var
        Index_L: Integer;
    begin
        for Index_L := 1 to ArrayLen(MatrixRecords_GT) do
            if MatrixColumnCaptions_G[Index_L] = '' then
                MatrixColumnCaptions_G[Index_L] := ' ';

        SetVisible();
        SetJustMovement();
        CurrPage.Update(false);
    end;

    local procedure MatrixOnDrillDown(ColumnID_P: Integer)
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PageManagement: Codeunit "Page Management";
    begin
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Order);
        PurchaseHeader_LT.SetRange("Buy-from Vendor No.", Rec."No.");
        PurchaseHeader_LT.SetFilter("Currency Code", CurrencyFilter_G);
        PurchaseHeader_LT.SetRange(Status, PurchaseHeader_LT.Status::Released);
        SetDateFilterOrder(ColumnID_P, PurchaseHeader_LT);
        if not PurchaseHeader_LT.IsEmpty() then
            Page.Run(PageManagement.GetDefaultLookupPageIDByVar(PurchaseHeader_LT), PurchaseHeader_LT);
    end;

    local procedure MATRIXOnAfterGetRecord(ColumnOrdinal_P: Integer)
    var
        BETFNCurrPlanGetOutstPrchAmt: Query "BET FN CurrPlanGetOutstPrchAmt";
        PurchaseDocumentType: Enum "Purchase Document Type";
        PurchaseLineType: Enum "Purchase Line Type";
        PurchaseDocumentStatus: Enum "Purchase Document Status";
    begin
        Clear(BETFNCurrPlanGetOutstPrchAmt);
        BETFNCurrPlanGetOutstPrchAmt.SetRange(Document_Typ_Filter, PurchaseDocumentType::Order);
        BETFNCurrPlanGetOutstPrchAmt.SetRange(Buy_from_Vendor_No_Filter, Rec."No.");
        BETFNCurrPlanGetOutstPrchAmt.SetRange(Type_Filter, PurchaseLineType::Item);
        BETFNCurrPlanGetOutstPrchAmt.SetFilter(Currency_Code_Filter, CurrencyFilter_G);
        BETFNCurrPlanGetOutstPrchAmt.SetRange(Status_Filter, PurchaseDocumentStatus::Released);
        BETFNCurrPlanGetOutstPrchAmt.SetFilter(Source_No_Filter, '=%1', '');
        SetDateFilter(ColumnOrdinal_P, BETFNCurrPlanGetOutstPrchAmt);

        MATRIX_CellData_G[ColumnOrdinal_P] := 0;
        if BETFNCurrPlanGetOutstPrchAmt.Open() then
            while BETFNCurrPlanGetOutstPrchAmt.Read() do
                case ValueType_G of
                    ValueType_G::Amount:
                        MATRIX_CellData_G[ColumnOrdinal_P] += BETFNCurrPlanGetOutstPrchAmt.Sum_Amount_Including_VAT;
                    ValueType_G::Quantity:
                        MATRIX_CellData_G[ColumnOrdinal_P] += BETFNCurrPlanGetOutstPrchAmt.Sum_Quantity;
                end;
        BETFNCurrPlanGetOutstPrchAmt.Close();
    end;

    local procedure SetDateFilter(ColumnID_P: Integer; var BETFNCurrPlanGetOutstPrchAmt: Query "BET FN CurrPlanGetOutstPrchAmt")
    begin
        if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
            BETFNCurrPlanGetOutstPrchAmt.SetRange(Due_Date_Filter, MatrixRecords_GT[ColumnID_P]."Period Start")
        else
            BETFNCurrPlanGetOutstPrchAmt.SetRange(Due_Date_Filter, MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
    end;

    local procedure SetDateFilterOrder(ColumnID_P: Integer; var PurchaseHeader_PT: Record "Purchase Header")
    begin
        if DateFilter_G <> '' then
            MatrixRecords_GT[ColumnID_P].SetFilter("Period Start", DateFilter_G)
        else
            MatrixRecords_GT[ColumnID_P].SetRange("Period Start");

        if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
            PurchaseHeader_PT.SetRange("Due Date", MatrixRecords_GT[ColumnID_P]."Period Start")
        else
            PurchaseHeader_PT.SetRange("Due Date", MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
    end;

    /// <summary>
    /// Updates the visibility of fields based on the presence of column captions.
    /// </summary>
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

    local procedure ValueTypeOnAfterValidate()
    begin
        SetMatrix();
    end;

    local procedure SetJustMovement()
    begin
        if ShowJustMovement_G then begin
            Rec.SetFilter("Currency Filter", CurrencyFilter_G);
            if MatrixRecords_GT[1]."Period Start" = MatrixRecords_GT[CurrSetLength_G]."Period End" then
                Rec.SetRange("Date Filter", MatrixRecords_GT[1]."Period Start")
            else
                Rec.SetRange("Date Filter", MatrixRecords_GT[1]."Period Start", MatrixRecords_GT[CurrSetLength_G]."Period End");

            Rec.SetFilter("No. of Orders", '>%1', 0);
        end else begin
            Rec.SetRange("Currency Filter");
            Rec.SetRange("Date Filter");
            Rec.SetRange("No. of Orders");
        end;
    end;
}

