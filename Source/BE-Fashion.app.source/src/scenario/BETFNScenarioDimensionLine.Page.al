/// <summary>
/// [scenario]
/// Modules: 
/// </summary>
page 5138656 "BET FN Scenario Dimension Line"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Scenario Dimension Line';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Scenario Dimension Line";
    SourceTableView = SORTING("Sorting No.");

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Dimension Code"; Rec."Dimension Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dimension Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Editable = false;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active flag.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                    Editable = WeightEditable;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Percentage; Rec.Percentage)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Percentage.';
                    Editable = PercentageEditable;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Avg. Price"; Rec."Avg. Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Avg. Price.';
                    Editable = "Avg. PriceEditable";
                    Visible = "Avg. PriceVisible";
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(SelectAllLines)
            {
                ApplicationArea = All;
                Caption = 'Select all lines';
                Tooltip = 'Select all lines';
                Image = AllLines;

                trigger OnAction()
                begin
                    SetAllActive();
                end;
            }
            action(SelectMarkedLines)
            {
                ApplicationArea = All;
                Caption = 'Select marked lines';
                Tooltip = 'Select marked lines';
                Image = Allocations;

                trigger OnAction()
                begin
                    SetMarkedActive();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(SelectAllLines_Promoted; SelectAllLines)
                {
                }
                actionref(SelectMarkedLines_Promoted; SelectMarkedLines)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Editable_L: Boolean;
    begin
        xRec := Rec;
        Editable_L := Rec.Active and not DateLine_G;
        WeightEditable := Editable_L;
        CalcSumPercent();
    end;

    trigger OnInit()
    begin
        "Avg. PriceEditable" := true;
        "Avg. PriceVisible" := true;
        WeightEditable := true;
    end;

    trigger OnOpenPage()
    var
        ScenarioDimension_LT: Record "BET FN Scenario Dimension";
        FilterText: Text[250];
    begin
        // ### wenn Datum, dann Wichtung nicht editierbar (da <> 12 Monate möglich); Prozente editierbar
        ScenarioDimension_LT.Reset();
        ScenarioDimension_LT.SetFilter("Scenario Code", Rec.GetFilter("Scenario Code"));
        ScenarioDimension_LT.SetFilter(Code, Rec.GetFilter("Dimension Code"));
        ScenarioDimension_LT.FindFirst();

        // ### bei Verwendung von WG/HWG/Abteilung DS-Preis-Spalte anzeigen:
        case ScenarioDimension_LT."Table No." of
            Database::"Item Category", Database::"BET FN Division", Database::"BET FN Main Waregroup":
                begin
                    "Avg. PriceEditable" := true;
                    "Avg. PriceVisible" := true;
                end;

            else begin
                "Avg. PriceEditable" := false;
                "Avg. PriceVisible" := false;
            end;
        end;

        DateLine_G := ScenarioDimension_LT.Dateline;
        PercentageEditable := DateLine_G;

        // ### Filter dürfen nicht aufgehoben werden:
        FilterText := Rec.GetView();
        Rec.FilterGroup(2);
        Rec.SetView(FilterText);
        Rec.FilterGroup(0);
    end;

    var
        DateLine_G: Boolean;
        SumPercent_G: Decimal;
        [InDataSet]
        WeightEditable: Boolean;
        [InDataSet]
        "Avg. PriceVisible": Boolean;
        [InDataSet]
        "Avg. PriceEditable": Boolean;
        [InDataSet]
        PercentageEditable: Boolean;

    procedure CalcSumPercent()
    var
        ScenarioDimLine_LT: Record "BET FN Scenario Dimension Line";
    begin
        ScenarioDimLine_LT.Reset();
        ScenarioDimLine_LT.SetRange("Scenario Code", Rec."Scenario Code");
        ScenarioDimLine_LT.SetRange("Dimension Code", Rec."Dimension Code");
        ScenarioDimLine_LT.CalcSums(Percentage);
        SumPercent_G := ScenarioDimLine_LT.Percentage;
    end;

    procedure SetAllActive()
    var
        ScenarioDimensionLine_LT: Record "BET FN Scenario Dimension Line";
        WeightTotal_L: Decimal;
    begin
        ScenarioDimensionLine_LT.Reset();
        ScenarioDimensionLine_LT.SetCurrentKey(Active);
        ScenarioDimensionLine_LT.SetRange("Scenario Code", Rec."Scenario Code");
        ScenarioDimensionLine_LT.SetRange("Dimension Code", Rec."Dimension Code");
        ScenarioDimensionLine_LT.SetRange(Active, false);
        if ScenarioDimensionLine_LT.IsEmpty() then begin
            //### es sind bereits alle Zeilen aktiv: alle inaktiv schalten
            ScenarioDimensionLine_LT.SetRange(Active);
            ScenarioDimensionLine_LT.ModifyAll(Percentage, 0);
            ScenarioDimensionLine_LT.ModifyAll(Active, false);
        end else begin
            //### es sind noch nicht alle Zeilen aktiv: alle Zeilen aktiv schalten
            ScenarioDimensionLine_LT.SetRange(Active);
            ScenarioDimensionLine_LT.ModifyAll(Active, true);

            //### Prozente neu berechnen:
            ScenarioDimensionLine_LT.CalcSums(Weight);
            WeightTotal_L := ScenarioDimensionLine_LT.Weight;
            if ScenarioDimensionLine_LT.Find('-') then
                repeat
                    if WeightTotal_L = 0 then
                        ScenarioDimensionLine_LT.Percentage := 0
                    else
                        ScenarioDimensionLine_LT.Percentage := ScenarioDimensionLine_LT.Weight / WeightTotal_L * 100;
                    ScenarioDimensionLine_LT.Modify();
                until ScenarioDimensionLine_LT.Next() = 0;
        end;

        CalcSumPercent();
    end;

    procedure SetMarkedActive()
    var
        ScenarioDimensionLine_LT: Record "BET FN Scenario Dimension Line";
        WeightTotal_L: Decimal;
    begin
        /*
        CurrForm.SetSelectionFilter(Rec);
        MarkedOnly(true);
        Message('markiert: \%1', COUNT);
        MarkedOnly(false);
        ClearMarks();
        */

        ScenarioDimensionLine_LT.Reset();
        CurrPage.SetSelectionFilter(ScenarioDimensionLine_LT);
        ScenarioDimensionLine_LT.CopyFilters(Rec);
        ScenarioDimensionLine_LT.MarkedOnly(true);
        //Message('markiert: \%1', ScenarioDimensionLine_LT.COUNT);

        ScenarioDimensionLine_LT.SetRange(Active, false);
        if ScenarioDimensionLine_LT.IsEmpty() then begin
            //### es sind bereits alle markierten Zeilen aktiv: alle markierten inaktiv schalten
            ScenarioDimensionLine_LT.SetRange(Active);
            ScenarioDimensionLine_LT.ModifyAll(Percentage, 0);
            ScenarioDimensionLine_LT.ModifyAll(Active, false);
        end else begin
            //### es sind noch nicht alle markierten Zeilen aktiv: alle markierten Zeilen aktiv schalten
            ScenarioDimensionLine_LT.SetRange(Active);
            ScenarioDimensionLine_LT.ModifyAll(Active, true);
        end;

        ScenarioDimensionLine_LT.MarkedOnly(false);
        ScenarioDimensionLine_LT.ClearMarks();

        //### Prozente neu berechnen:
        ScenarioDimensionLine_LT.SetCurrentKey(Active);
        ScenarioDimensionLine_LT.SetRange(Active, true);
        ScenarioDimensionLine_LT.CalcSums(Weight);
        WeightTotal_L := ScenarioDimensionLine_LT.Weight;
        if ScenarioDimensionLine_LT.Find('-') then
            repeat
                if WeightTotal_L = 0 then
                    ScenarioDimensionLine_LT.Percentage := 0
                else
                    ScenarioDimensionLine_LT.Percentage := ScenarioDimensionLine_LT.Weight / WeightTotal_L * 100;
                ScenarioDimensionLine_LT.Modify();
            until ScenarioDimensionLine_LT.Next() = 0;

    end;
}

