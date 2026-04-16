namespace BeTerna.PDM.ProcessChain.Calendar;
using Microsoft.CRM.Team;
using Microsoft.Foundation.Company;
using Microsoft.Foundation.Enums;
using System.Text;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407800 "Process Chain Cal Task Card"
{
    ApplicationArea = All;
    Caption = 'Process Chain Calender Task';
    PageType = Card;
    SourceTable = "Company Information";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    UsageCategory = Tasks;
    Extensible = true;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                    Editable = false;
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the City.';
                    Editable = false;
                }
                field("Period Type"; AnalysisPeriodType)
                {
                    ToolTip = 'Specifies the Period Type.';
                    Caption = 'View by';

                    trigger OnValidate()
                    begin
                        SetFilterToProcessChainCalenderLines();

                    end;
                }

                field(ProcessChainResponsibilityFilter; ProcessChainResponsibilityFilter)
                {
                    Caption = 'Responsibility Filter';
                    ToolTip = 'Specifies the Responsibility Filter.';
                    TableRelation = "Salesperson/Purchaser" where("BET FN Process Chain Person" = const(true));
                    Editable = true;

                    trigger OnValidate()
                    begin
                        SetFilterToProcessChainCalenderLines();
                    end;
                }

                field(ProcessChainDateFilter; ProcessChainDateFilter)
                {
                    Caption = 'Date Filter';
                    ToolTip = 'Specifies the Date Filter.';
                    Editable = true;
                    trigger OnValidate()
                    var
                        FilterTokens: Codeunit "Filter Tokens";
                    begin
                        FilterTokens.MakeDateFilter(ProcessChainDateFilter);
                        SetFilterToProcessChainCalenderLines();
                    end;
                }
            }
            part(ProcessChainCalenderSubPage; "Process Chain Cal Task Sub")
            {
                SubPageView = sorting("Period Type", "Period Start");
            }

        }
    }


    trigger OnOpenPage()
    begin
        ProcessChainDateFilter := StrSubstNo('%1..%2', CalcDate('<-6M>', WorkDate()), CalcDate('<1Y>', WorkDate()));
        SetFilterToProcessChainCalenderLines();
    end;

    var
        AnalysisPeriodType: Enum "Analysis Period Type";
        ProcessChainResponsibilityFilter: Text;
        ProcessChainDateFilter: Text;


    local procedure SetFilterToProcessChainCalenderLines()

    begin
        CurrPage.ProcessChainCalenderSubPage.Page.SetFilterToLines(AnalysisPeriodType, ProcessChainResponsibilityFilter, ProcessChainDateFilter);
    end;

    /// <summary>
    /// [Process Chain] Set the filter for the Process Chain Responsibility.
    /// </summary>
    /// <param name="SalesPersonPurchaserFilter"></param>
    procedure SetProcessChainResponsibilityFilter(SalesPersonPurchaserFilter: Text)
    begin
        ProcessChainResponsibilityFilter := SalesPersonPurchaserFilter;
    end;
}

