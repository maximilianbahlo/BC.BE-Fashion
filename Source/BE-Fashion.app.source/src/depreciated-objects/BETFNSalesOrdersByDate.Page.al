/// <summary>
/// [depreciated-objects]
/// Modules: 
/// </summary>
page 5079319 "BET FN Sales Orders By Date"
{
    ApplicationArea = All;
    Caption = 'Sales Orders by Date';
    PageType = Card;
    SaveValues = true;
    SourceTable = Customer;
    SourceTableView = sorting("No.");
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                label(Control2)
                {
                    ApplicationArea = All;
                    Caption = 'New Orders Booked';
                }
                field("Date Option"; DateOption_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Date Option.';
                    OptionCaption = 'Outst. Orders Amount (by Shipment Date),New Orders booked (by Order Date)';
                }
                field("Only Moved"; OnlyMoved_G)
                {
                    ApplicationArea = All;
                    OptionCaption = 'All,Only with Values';
                    ToolTip = 'Specifies the Only Moved.';

                    trigger OnValidate()
                    begin
                        if OnlyMoved_G = OnlyMoved_G::Moved then
                            MovedOnlyMovedGOnValidate();
                        if OnlyMoved_G = OnlyMoved_G::All then
                            AllOnlyMovedGOnValidate();
                    end;
                }
            }
            group("Matrix Options")
            {
                Caption = 'Matrix Options';
                field("MATRIX Caption Range"; MATRIX_CaptionRange)
                {
                    ApplicationArea = All;
                    Caption = 'Column Set';
                    ToolTip = 'Specifies the Column Set.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Previous Set")
            {
                ApplicationArea = All;
                Caption = 'Previous Set';
                Image = PreviousSet;
                ToolTip = 'Previous Set';

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Previous);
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
                    SetColumns(MATRIX_SetWanted::Next);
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
                actionref("Next Set_Promoted"; "Next Set")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetFilter("Customer Posting Group", '<>ZAMI');
    end;

    var
        MatrixRecord: Record Date;
        MatrixRecords: Record Date;
        MatrixRecordRef: RecordRef;
        DateOption_G: Option "Shipping Date","Order Date";
        OnlyMoved_G: Option All,Moved;
        MATRIX_CaptionSet: array[32] of Text[1024];
        MATRIX_CaptionRange: Text[100];
        MATRIX_PKFirstRecInCurrSet: Text[100];
        MATRIX_CurrSetLength: Integer;
        MATRIX_SetWanted: Option Initial,Previous,Same,Next;

    procedure SetColumns(SetWanted: Option Initial,Previous,Same,Next)
    var
        MatrixMgt: Codeunit "Matrix Management";
        CaptionFieldNo: Integer;
        CurrentMatrixRecordOrdinal: Integer;
    begin
        // MatrixRecord.SetRange("Use As In-Transit",ShowInTransit);

        Clear(MATRIX_CaptionSet);
        Clear(MatrixRecords);
        CurrentMatrixRecordOrdinal := 1;

        MatrixRecordRef.GetTable(MatrixRecord);
        MatrixRecordRef.SetTable(MatrixRecord);

        CaptionFieldNo := MatrixRecord.FieldNo("Period Name");

        MatrixMgt.GenerateMatrixData(MatrixRecordRef, SetWanted, MatrixRecords.Count(), CaptionFieldNo, MATRIX_PKFirstRecInCurrSet,
          MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrSetLength);

        if MATRIX_CurrSetLength > 0 then begin
            MatrixRecord.SetPosition(MATRIX_PKFirstRecInCurrSet);
            MatrixRecord.Find();
            repeat
                MatrixRecords.Copy(MatrixRecord);
                CurrentMatrixRecordOrdinal := CurrentMatrixRecordOrdinal + 1;
            until (CurrentMatrixRecordOrdinal > MATRIX_CurrSetLength) or (MatrixRecord.Next() <> 1);
        end;
    end;

    local procedure AllOnlyMovedGOnPush()
    begin
        Rec.SetRange("Outstanding Orders (LCY)");
    end;

    local procedure MovedOnlyMovedGOnPush()
    begin
        Rec.SetFilter("Outstanding Orders (LCY)", '<>0');
    end;

    local procedure AllOnlyMovedGOnValidate()
    begin
        AllOnlyMovedGOnPush();
    end;

    local procedure MovedOnlyMovedGOnValidate()
    begin
        MovedOnlyMovedGOnPush();
    end;
}

