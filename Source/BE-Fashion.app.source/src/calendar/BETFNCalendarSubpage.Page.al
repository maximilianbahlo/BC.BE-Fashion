/// <summary>
/// [calendar]
/// Modules: 
/// </summary>
page 5079448 "BET FN Calendar Subpage"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = Date;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(CurrentCalendarCode; CurrCalendarCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Calendar Code.';
                    Caption = 'Base Calendar Code';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = CurrentCalendarCodeAttention;
                    Visible = false;
                }
                field("Period Start"; Rec."Period Start")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                    Caption = 'Date';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Period StartAttention";
                }
                field("Period Name"; Rec."Period Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Day.';
                    Caption = 'Day';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Period NameAttention";
                }
                field("Week No."; WeekNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Week No.';
                    Caption = 'Week No.';
                    Editable = false;
                    Visible = false;
                }
                field("Nos Tasks"; NosTasks_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Tasks.';
                    BlankZero = true;
                    Caption = 'Nos. Tasks';
                    DrillDown = true;
                    Editable = false;

                    trigger OnDrillDown()
                    var
                        ModProcLine_LT: Record "BET FN Model Procedure Line";
                    begin
                        ModProcLine_LT.Reset();
                        ModProcLine_LT.SetCurrentKey(Status);
                        ModProcLine_LT.SetRange(Status, ModProcLine_LT.Status::Open);
                        ModProcLine_LT.SetRange("Due Date", Rec."Period Start");


                        if CalendarPersonFilter_G <> '' then
                            ModProcLine_LT.SetFilter(Responsibility, '=%1', CalendarPersonFilter_G);

                        NosTasks_G := 0;
                        if ModProcLine_LT.FindFirst() then
                            Page.RunModal(Page::"BET FN Model Procedure Cal", ModProcLine_LT);
                    end;
                }
                field(Description; DescriptionText)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                    Style = Attention;
                    StyleExpr = DescriptionAttention;

                    trigger OnValidate()
                    begin
                        UpdateBaseCalendarChanges();
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        ManyTasksLbl: Label 'Many tasks';
    begin
        // Nonworking := CalendarMgmt.CheckDateStatus(CurrentCalendarCode, "Period Start", Description); temp fix for AL
        WeekNo := Date2DWY(Rec."Period Start", 2);

        ModProcLine_GT.Reset();
        ModProcLine_GT.SetCurrentKey(Status);
        ModProcLine_GT.SetRange(Status, ModProcLine_GT.Status::Open);
        ModProcLine_GT.SetRange("Due Date", Rec."Period Start");

        if CalendarPersonFilter_G <> '' then
            ModProcLine_GT.SetFilter(Responsibility, '=%1', CalendarPersonFilter_G);

        NosTasks_G := 0;
        if ModProcLine_GT.Find('-') then
            NosTasks_G := ModProcLine_GT.Count();
        if NosTasks_G = 1 then
            DescriptionText := ModProcLine_GT."Item No." + ' ' + ModProcLine_GT.Description;
        if NosTasks_G > 1 then
            DescriptionText := ManyTasksLbl;
        CurrentCalendarCodeOnFormat();
        PeriodStartOnFormat();
        PeriodNameOnFormat();
        DescriptionOnFormat();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(PeriodFormMgt.FindDate(Which, Rec, ItemPeriodLength));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(PeriodFormMgt.NextDate(Steps, Rec, ItemPeriodLength));
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        // USC SetFilter("Period Start",'>%1',31120000D);
    end;

    var
        BaseCalendarChange: Record "Base Calendar Change";
        ModProcLine_GT: Record "BET FN Model Procedure Line";
        PeriodFormMgt: Codeunit PeriodFormManagement;
        ItemPeriodLength: Option Day,Week,Month,Quarter,Year,Period;
        Nonworking: Boolean;
        DescriptionText: Text[50];
        CurrCalendarCode: Code[10];
        WeekNo: Integer;
        NosTasks_G: Integer;
        CalendarPersonFilter_G: Text[80];
        [InDataSet]
        CurrentCalendarCodeAttention: Boolean;
        [InDataSet]
        "Period StartAttention": Boolean;
        [InDataSet]
        "Period NameAttention": Boolean;
        [InDataSet]
        DescriptionAttention: Boolean;

    [Scope('OnPrem')]
    procedure SetCalendarCode(CalendarCode: Code[10])
    begin
        CurrCalendarCode := CalendarCode;
        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure UpdateBaseCalendarChanges()
    begin
        BaseCalendarChange.Reset();
        BaseCalendarChange.SetRange("Base Calendar Code", CurrCalendarCode);
        BaseCalendarChange.SetRange(Date, Rec."Period Start");
        if BaseCalendarChange.Find('-') then
            BaseCalendarChange.Delete();
        BaseCalendarChange.Init();
        BaseCalendarChange."Base Calendar Code" := CurrCalendarCode;
        BaseCalendarChange.Date := Rec."Period Start";
        BaseCalendarChange.Description := DescriptionText;
        BaseCalendarChange.Nonworking := Nonworking;
        BaseCalendarChange.Day := Rec."Period No.";
        BaseCalendarChange.Insert();
    end;

    [Scope('OnPrem')]
    procedure GetCurrentDate(): Date
    begin
        exit(Rec."Period Start");
    end;

    [Scope('OnPrem')]
    procedure FashionSetCalendarCodeFilter(CalendarCode_P: Code[10]; CalendarPersonFilter_P: Text[250])
    begin
        CurrCalendarCode := CalendarCode_P;
        CalendarPersonFilter_G := CalendarPersonFilter_P;
        CurrPage.Update();
    end;

    local procedure CurrentCalendarCodeOnFormat()
    begin
        if Nonworking then
            CurrentCalendarCodeAttention := true;
    end;

    local procedure PeriodStartOnFormat()
    begin
        if Nonworking then
            "Period StartAttention" := true;
    end;

    local procedure PeriodNameOnFormat()
    begin
        if Nonworking then
            "Period NameAttention" := true;
    end;

    local procedure DescriptionOnFormat()
    begin
        if Nonworking then
            DescriptionAttention := true;
    end;
}

