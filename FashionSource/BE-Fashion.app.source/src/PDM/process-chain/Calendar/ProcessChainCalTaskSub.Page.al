namespace BeTerna.PDM.ProcessChain.Calendar;
using System.Utilities;
using BeTerna.PDM.ProcessChain.Matrix;
using Microsoft.Foundation.Enums;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407801 "Process Chain Cal Task Sub"
{
    ApplicationArea = All;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = Date;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Period Start"; Rec."Period Start")
                {
                    ToolTip = 'Specifies the Date.';
                    Caption = 'Date';
                    Editable = false;
                }
                field("Period Name"; Rec."Period Name")
                {
                    ToolTip = 'Specifies the Day.';
                    Caption = 'Name';
                    Editable = false;
                }
                field("No of Process Chain Tasks"; NoOfProcessChainTasks)
                {
                    Caption = 'No of Process Chain Tasks';
                    ToolTip = 'Specifies the number of Process Chain Tasks.';
                    BlankZero = true;
                    Editable = false;
                    trigger OnAssistEdit()
                    begin
                        ShowProcessChainTasks(ProcessChainResponsibilityFilter, Rec."Period Start");
                    end;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        NoOfProcessChainTasks := GetNoOfAndDescriptionProcessChainTasks(ProcessChainResponsibilityFilter, Rec."Period Start");
    end;

    var
        ProcessChainResponsibilityFilter: Text;
        NoOfProcessChainTasks: Integer;


    procedure SetFilterToLines(AnalysisPeriodType: Enum "Analysis Period Type"; ProcessChainResponsibilityFilterSet: Text; ProcessChainDateFilter: Text)
    begin
        case AnalysisPeriodType of
            AnalysisPeriodType::Day:
                Rec.SetRange("Period Type", Rec."Period Type"::Date);
            AnalysisPeriodType::Week:
                Rec.SetRange("Period Type", Rec."Period Type"::Week);
            AnalysisPeriodType::Month:
                Rec.SetRange("Period Type", Rec."Period Type"::Month);
            AnalysisPeriodType::Quarter:
                Rec.SetRange("Period Type", Rec."Period Type"::Quarter);
            AnalysisPeriodType::Year:
                Rec.SetRange("Period Type", Rec."Period Type"::Year);
        end;
        Rec.SetFilter("Period Start", ProcessChainDateFilter);
        ProcessChainResponsibilityFilter := ProcessChainResponsibilityFilterSet;
        CurrPage.Update(false);
    end;

    local procedure GetNoOfAndDescriptionProcessChainTasks(ResposibilityFilter: Text; StartDate: Date): Integer
    var
        ProcessChainMatrix: Codeunit "Process Chain Matrix";
        DateFilterToSet: Text;
    begin
        case true of
            Rec."Period Start" = Rec."Period End":
                DateFilterToSet := StrSubstNo('%1', StartDate);
            else
                DateFilterToSet := StrSubstNo('%1..%2', Rec."Period Start", Rec."Period End");
        end;
        exit(ProcessChainMatrix.GetNoOfTaskForResponsibilityAndDateFilter(ResposibilityFilter, DateFilterToSet));
    end;

    local procedure ShowProcessChainTasks(ResposibilityFilter: Text; StartDate: Date)
    var
        ProcessChainMatrix: Codeunit "Process Chain Matrix";
        DateFilterToSet: Text;
    begin
        case true of
            Rec."Period Start" = Rec."Period End":
                DateFilterToSet := StrSubstNo('%1', StartDate);
            else
                DateFilterToSet := StrSubstNo('%1..%2', Rec."Period Start", Rec."Period End");
        end;
        ProcessChainMatrix.ShowTaskForResponsibilityAndDateFilter(ResposibilityFilter, DateFilterToSet);
    end;

}
