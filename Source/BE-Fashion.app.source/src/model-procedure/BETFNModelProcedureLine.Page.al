/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138686 "BET FN Model Procedure Line"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Model Procedure Line';
    DataCaptionFields = "Item No.";
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Model Procedure Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Task Code"; Rec."Task Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Code.';
                    Style = Strong;
                    StyleExpr = "Task CodeEmphasize";
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field(Dependency; Rec.Dependency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dependency.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Style = Strong;
                    StyleExpr = "Start DateEmphasize";
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duration.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Due Date.';
                    Style = Strong;
                    StyleExpr = "Due DateEmphasize";
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Type.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;

                    trigger OnAssistEdit()
                    begin
                        if Rec."Document No." <> '' then
                            Rec.OpenDocument(Rec);
                    end;
                }
                field("Kind of receiver"; Rec."Kind of receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Kind of receiver.';
                }
                field(Receiver; Rec.Receiver)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver.';
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Name.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Task")
            {
                Caption = '&Task';
                Visible = true;
                action("Employee Card")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Card';
                    Tooltip = 'Employee Card';
                    Image = Employee;
                    RunObject = Page "Salesperson/Purchaser Card";
                    RunPageLink = Code = FIELD(Responsibility);
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Use Template")
                {
                    ApplicationArea = All;
                    Caption = 'Use Template';
                    Tooltip = 'Use Template';
                    Image = ApplyTemplate;

                    trigger OnAction()
                    var
                        ModProcTempl_LT: Record "BET FN Model Procedure Tmplt";
                        GettemplateForItemQst: Label 'Get Template %1 for Item %2 (Existing lines will be deleted)?', Comment = '%1 %2';
                    begin
                        ModProcTempl_LT.Reset();
                        if Page.RunModal(Page::"BET FN Model Procedure Tmplt", ModProcTempl_LT) = Action::LookupOK then begin
                            if not Confirm(GettemplateForItemQst, false, ModProcTempl_LT.Code, Rec.GetFilter("Item No.")) then
                                exit;
                            Rec.GetTemplate(ModProcTempl_LT, Rec.GetFilter("Item No."));
                        end;
                    end;
                }
                group("&Date calculation")
                {
                    Caption = '&Date calculation';
                    Image = CalculateCalendar;
                    action("&Delete Startdate and Due Date")
                    {
                        ApplicationArea = All;
                        Caption = '&Delete Startdate and Due Date';
                        Tooltip = '&Delete Startdate and Due Date';
                        Image = Delete;

                        trigger OnAction()
                        begin
                            Rec.CLearDates(Rec);
                        end;
                    }
                    action("Calc &forward from Start Date")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc &forward from Start Date';
                        Tooltip = 'Calc &forward from Start Date';
                        Image = CalculateCalendar;

                        trigger OnAction()
                        var
                            CalcForwardFromStartDateQst: Label 'Calc forward from Start Date ("previous task" controls sequence)';
                        begin
                            if Confirm(CalcForwardFromStartDateQst) then
                                Rec.CalcDueDate(Rec, 0);
                        end;
                    }
                    action("Calc backward from Due Date")
                    {
                        ApplicationArea = All;
                        Caption = 'Calc backward from Due Date';
                        Tooltip = 'Calc backward from Due Date';
                        Image = CalculateCalendar;

                        trigger OnAction()
                        var
                            CalcBackwardFromDueDateQst: Label 'Calc backward from Due Date ("previous task" controls sequence)';
                        begin
                            if Confirm(CalcBackwardFromDueDateQst) then
                                Rec.CalcDueDate(Rec, 1);
                        end;
                    }
                }
                action("Create &Order")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Order';
                    Tooltip = 'Create &Order';
                    Image = CreateDocument;
                    RunObject = Page "BET FN Model Procedure Card";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Line No." = FIELD("Line No.");
                    RunPageView = SORTING("Item No.", "Line No.");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        TaskCodeOnFormat();
        DescriptionOnFormat();
        StartDateOnFormat();
        DueDateOnFormat();
    end;

    var
        [InDataSet]
        "Task CodeAttention": Boolean;
        [InDataSet]
        "Task CodeEmphasize": Boolean;
        [InDataSet]
        DescriptionAttention: Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        "Start DateAttention": Boolean;
        [InDataSet]
        "Start DateEmphasize": Boolean;
        [InDataSet]
        "Due DateAttention": Boolean;
        [InDataSet]
        "Due DateEmphasize": Boolean;

    local procedure TaskCodeOnFormat()
    begin
        if Rec."Manual Start Date" or Rec."Manual Due Date" then
            "Task CodeEmphasize" := true
        else
            "Task CodeEmphasize" := false;

        if Rec.SuccessorExists(Rec) then
            "Task CodeAttention" := false
        else
            ;
    end;

    local procedure DescriptionOnFormat()
    begin
        if Rec."Manual Start Date" or Rec."Manual Due Date" then
            DescriptionEmphasize := true
        else
            DescriptionEmphasize := false;

        if Rec.SuccessorExists(Rec) then
            DescriptionAttention := false
        else
            ;
    end;

    local procedure StartDateOnFormat()
    begin
        if (Rec."Start Date" < WorkDate()) and (Rec.Status = Rec.Status::Open) then
            "Start DateAttention" := true
        else
            "Start DateAttention" := false;

        if Rec."Manual Start Date" then
            "Start DateEmphasize" := true
        else
            "Start DateEmphasize" := false;
    end;

    local procedure DueDateOnFormat()
    begin
        if (Rec."Due Date" < WorkDate()) and (Rec.Status = Rec.Status::Open) then
            "Due DateAttention" := true
        else
            "Due DateAttention" := false;

        if Rec."Manual Due Date" then
            "Due DateEmphasize" := true
        else
            "Due DateEmphasize" := false;
    end;
}

