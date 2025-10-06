
namespace BeTerna.PDM.ProcessChain.Matrix;
using Microsoft.Inventory.Item;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Task;
using BeTerna.PDM.ProcessChain.Template;
using microsoft.Foundation.Company;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407808 "Proc Chain Tasks by Item Crd"
{
    ApplicationArea = All;
    Caption = 'Process Chain Tasks by Item';
    PageType = Card;
    SourceTable = "Company Information";
    DeleteAllowed = false;
    InsertAllowed = false;
    Extensible = true;
    UsageCategory = Tasks;
    Permissions = tabledata "Process Chain Hdr" = r;

    layout
    {
        area(Content)
        {

            group("Item Filters")
            {
                Caption = 'Item Filters';
                Editable = true;
                field("Collection Filter"; CollectionFilter)
                {
                    ToolTip = 'Specifies the Collection Filter.';
                    Caption = 'Collection Filter';
                    TableRelation = "BET FN Collection Header";

                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;

                }
                field("Item Filter"; ItemFilter)
                {
                    ToolTip = 'Specifies the Item Filter.';
                    Caption = 'Item Filter';
                    TableRelation = Item where("BET FN Item Type" = filter(<> 0));
                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
                field("Season Filter"; SeasonFilter)
                {
                    ToolTip = 'Specifies the Season Filter.';
                    Caption = 'Season Filter';
                    TableRelation = "BET FN Season";
                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
                field("Template Filter"; TemplateFilter)
                {
                    ToolTip = 'Specifies the Template Filter.';
                    Caption = 'Template Filter';
                    TableRelation = "Process Chain Templ Hdr";
                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
                field("Task Filter"; TaskFilter)
                {
                    ToolTip = 'Specifies the Task Filter.';
                    Caption = 'Task Filter';
                    TableRelation = "Process Chain Task";
                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
            }
            part(MatrixForm; "Proc Chain Tasks by Item Sub")
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Previous Set")
            {
                Caption = 'Previous Set';
                ToolTip = 'Previous Set';
                Image = PreviousSet;
                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Previous);
                end;
            }
            action("Previous Column")
            {
                Caption = 'Previous Column';
                ToolTip = 'Previous Column';
                Image = PreviousRecord;
                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                Caption = 'Next Column';
                ToolTip = 'Next Column';
                Image = NextRecord;
                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::NextColumn);
                end;
            }
            action("Next Set")
            {
                Caption = 'Next Set';
                ToolTip = 'Next Set';
                Image = NextSet;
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
            }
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
    trigger OnOpenPage()
    begin
        SetColumns(MATRIX_SetWanted::Initial);
    end;

    var
        MatrixRecord: Record "Process Chain Hdr";
        MatrixRecords: array[32] of Record "Process Chain Hdr";
        MATRIX_SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn;
        ItemFilter: Code[250];
        TemplateFilter: Code[250];
        CollectionFilter: Code[250];
        SeasonFilter: Code[250];
        TaskFilter: Code[250];
        MATRIX_CaptionSet: array[32] of Text[100];
        MATRIX_CurrSetLength: Integer;
        MATRIX_CaptionRange: Text[1024];
        MATRIX_PKFirstRecInCurrSet: Text[1024];

    procedure SetColumns(SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn)
    var
        BETFNMatrixMgt: Codeunit "BET FN Matrix Mgt";
        MatrixRecordRef: RecordRef;
        CurrentMatrixRecordOrdinal: Integer;
    begin
        Clear(MATRIX_CaptionSet);
        Clear(MatrixRecords);
        CurrentMatrixRecordOrdinal := 1;


        // Filter for the Matrix Record...
        MatrixRecord.Reset();
        //MatrixRecord.SetCurrentKey("Source Type");
        MatrixRecord.SetRange("Source Type", Database::Item);
        MatrixRecord.SetFilter("Source No.", ItemFilter);
        MatrixRecord.SetAutoCalcFields("Item Season", "Item Collection");
        MatrixRecord.SetFilter("Item Season", SeasonFilter);
        MatrixRecord.SetFilter("Item Collection", CollectionFilter);

        MatrixRecordRef.GetTable(MatrixRecord);
        MatrixRecordRef.SetTable(MatrixRecord);

        BETFNMatrixMgt.GenerateMatrixData_FN(MatrixRecordRef, SetWanted, ArrayLen(MatrixRecords),
          MatrixRecord.FieldNo("Source No."), MatrixRecord.FieldNo(Description),
          MATRIX_PKFirstRecInCurrSet, MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrSetLength);

        if MATRIX_CurrSetLength > 0 then begin
            MatrixRecord.SetPosition(MATRIX_PKFirstRecInCurrSet);
            MatrixRecord.Find();
            repeat
                MatrixRecords[CurrentMatrixRecordOrdinal].Copy(MatrixRecord);
                CurrentMatrixRecordOrdinal := CurrentMatrixRecordOrdinal + 1;
            until (CurrentMatrixRecordOrdinal > MATRIX_CurrSetLength) or (MatrixRecord.Next() <> 1);
        end;
        CurrPage.MatrixForm.Page.SetFilterToMatrixBaseRecord(TemplateFilter, TaskFilter);
        CurrPage.MatrixForm.Page.LoadMatrix(MATRIX_CaptionSet, MatrixRecords, MATRIX_CurrSetLength);
        CurrPage.Update(false);
    end;

    /// <summary>
    /// [ProcessChain] Set Collection Filter
    /// </summary>
    /// <param name="CollectionFilterToSet"></param>
    procedure SetCollectionAsFilter(CollectionFilterToSet: Code[250])
    var
    begin
        CollectionFilter := CollectionFilterToSet;
    end;
}
