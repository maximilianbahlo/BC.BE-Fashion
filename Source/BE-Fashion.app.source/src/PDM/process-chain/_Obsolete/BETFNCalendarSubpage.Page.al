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
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Base Calendar Change" = rid,
                      tabledata "BET FN Model Procedure Line" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Pending - Moved to Process Chain';
    ObsoleteTag = '26.0';


    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(CurrentCalendarCode; CurrCalendarCode)
                {
                    ToolTip = 'Specifies the Base Calendar Code.';
                    Caption = 'Base Calendar Code';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = CurrentCalendarCodeAttention;
                    Visible = false;
                }
                field("Period Start"; Rec."Period Start")
                {
                    ToolTip = 'Specifies the Date.';
                    Caption = 'Date';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Period StartAttention";
                }
                field("Period Name"; Rec."Period Name")
                {
                    ToolTip = 'Specifies the Day.';
                    Caption = 'Day';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Period NameAttention";
                }
                field("Week No."; WeekNo)
                {
                    ToolTip = 'Specifies the Week No.';
                    Caption = 'Week No.';
                    Editable = false;
                    Visible = false;
                }
                field("Nos Tasks"; NosTasks_G)
                {
                    ToolTip = 'Specifies the number of Tasks.';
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


                        if CalendarPersonFilter <> '' then
                            ModProcLine_LT.SetFilter(Responsibility, '=%1', CalendarPersonFilter);

                        NosTasks_G := 0;
                        if ModProcLine_LT.FindFirst() then
                            Page.RunModal(Page::"BET FN Model Procedure Cal", ModProcLine_LT);
                    end;
                }
                field(Description; DescriptionText)
                {
                    ToolTip = 'Specifies the Description.';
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
        WeekNo := Date2DWY(Rec."Period Start", 2);

        ModProcLine_GT.Reset();
        ModProcLine_GT.SetCurrentKey(Status);
        ModProcLine_GT.SetRange(Status, ModProcLine_GT.Status::Open);
        ModProcLine_GT.SetRange("Due Date", Rec."Period Start");

        if CalendarPersonFilter <> '' then
            ModProcLine_GT.SetFilter(Responsibility, '=%1', CalendarPersonFilter);

        NosTasks_G := ModProcLine_GT.Count();
        if NosTasks_G > 0 then
            if NosTasks_G = 1 then begin
                ModProcLine_GT.FindFirst();
                DescriptionText := CopyStr(ModProcLine_GT."Item No." + ' ' + ModProcLine_GT.Description, 1, MaxStrLen(DescriptionText));
            end else
                DescriptionText := ManyTasksLbl;
        CurrentCalendarCodeOnFormat();
        PeriodStartOnFormat();
        PeriodNameOnFormat();
        DescriptionOnFormat();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(PeriodPageManagement.FindDate(CopyStr(Which, 1, 3), Rec, AnalysisPeriodType));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(PeriodPageManagement.NextDate(Steps, Rec, AnalysisPeriodType));
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
    end;

    var
        BaseCalendarChange: Record "Base Calendar Change";
        ModProcLine_GT: Record "BET FN Model Procedure Line";
        PeriodPageManagement: Codeunit PeriodPageManagement;
        CurrentCalendarCodeAttention: Boolean;
        DescriptionAttention: Boolean;
        Nonworking: Boolean;
        "Period NameAttention": Boolean;
        "Period StartAttention": Boolean;
        CurrCalendarCode: Code[10];
        AnalysisPeriodType: Enum "Analysis Period Type";
        NosTasks_G: Integer;
        WeekNo: Integer;
        DescriptionText: Text[50];
        CalendarPersonFilter: Text;

    procedure SetCalendarCode(CalendarCode: Code[10])
    begin
        CurrCalendarCode := CalendarCode;
        CurrPage.Update();
    end;

    procedure UpdateBaseCalendarChanges()
    begin
        BaseCalendarChange.Reset();
        BaseCalendarChange.SetRange("Base Calendar Code", CurrCalendarCode);
        BaseCalendarChange.SetRange(Date, Rec."Period Start");
        if BaseCalendarChange.FindFirst() then
            BaseCalendarChange.Delete();
        BaseCalendarChange.Init();
        BaseCalendarChange."Base Calendar Code" := CurrCalendarCode;
        BaseCalendarChange.Date := Rec."Period Start";
        BaseCalendarChange.Description := CopyStr(DescriptionText, 1, MaxStrLen(BaseCalendarChange.Description));
        BaseCalendarChange.Nonworking := Nonworking;
        BaseCalendarChange.Day := Rec."Period No.";
        BaseCalendarChange.Insert();
    end;

    procedure GetCurrentDate(): Date
    begin
        exit(Rec."Period Start");
    end;

    [Obsolete('#32249 Pending removal - Parameter length 250->Inf. ', '24.2')]
    procedure FashionSetCalendarCodeFilter(CalendarCode_P: Code[10]; CalendarPersonFilter_P: Text[250])
    begin
        CurrCalendarCode := CalendarCode_P;
        CalendarPersonFilter := CalendarPersonFilter_P;
        CurrPage.Update();
    end;

    procedure SetCalendarPersonFilter(CalendarPersonFilter2: Text; withUpdate: Boolean)
    begin
        CalendarPersonFilter := CalendarPersonFilter2;
        if withUpdate then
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

