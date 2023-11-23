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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Task Code"; Rec."Task Code")
                {
                    ToolTip = 'Specifies the Task Code.';
                    Style = Strong;
                    StyleExpr = "Task CodeEmphasize";
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field(Dependency; Rec.Dependency)
                {
                    ToolTip = 'Specifies the Dependency.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                    Style = Strong;
                    StyleExpr = "Start DateEmphasize";
                }
                field(Duration; Rec.Duration)
                {
                    ToolTip = 'Specifies the Duration.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    ToolTip = 'Specifies the Due Date.';
                    Style = Strong;
                    StyleExpr = "Due DateEmphasize";
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ToolTip = 'Specifies the Sample Type.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Visible = false;

                    trigger OnAssistEdit()
                    begin
                        if Rec."Document No." <> '' then
                            Rec.OpenDocument(Rec);
                    end;
                }
                field("Kind of receiver"; Rec."Kind of receiver")
                {
                    ToolTip = 'Specifies the Kind of receiver.';
                }
                field(Receiver; Rec.Receiver)
                {
                    ToolTip = 'Specifies the Receiver.';
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ToolTip = 'Specifies the Receiver Name.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Task")
            {
                Caption = 'Task';
                Visible = true;
                action("Employee Card")
                {
                    Caption = 'Employee Card';
                    ToolTip = 'Employee Card';
                    Image = Employee;
                    RunObject = page "Salesperson/Purchaser Card";
                    RunPageLink = Code = field(Responsibility);
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Use Template")
                {
                    Caption = 'Use Template';
                    ToolTip = 'Use Template';
                    Image = ApplyTemplate;

                    trigger OnAction()
                    var
                        ModProcTempl_LT: Record "BET FN Model Procedure Tmplt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        GettemplateForItemQst: Label 'Get Template %1 for Item %2 (Existing lines will be deleted)?', Comment = '%1 %2';
                    begin
                        ModProcTempl_LT.Reset();
                        if Page.RunModal(Page::"BET FN Model Procedure Tmplt", ModProcTempl_LT) = Action::LookupOK then begin
                            if not ConfirmManagement.GetResponse(StrSubstNo(GettemplateForItemQst, ModProcTempl_LT.Code, Rec.GetFilter("Item No.")), false) then
                                exit;
                            Rec.GetTemplate(ModProcTempl_LT, Rec.GetFilter("Item No."));
                        end;
                    end;
                }
                group("&Date calculation")
                {
                    Caption = 'Date calculation';
                    Image = CalculateCalendar;
                    action("&Delete Startdate and Due Date")
                    {
                        Caption = 'Delete Startdate and Due Date';
                        ToolTip = 'Delete Startdate and Due Date';
                        Image = Delete;

                        trigger OnAction()
                        begin
                            Rec.CLearDates(Rec);
                        end;
                    }
                    action("Calc &forward from Start Date")
                    {
                        Caption = 'Calc forward from Start Date';
                        ToolTip = 'Calc forward from Start Date';
                        Image = CalculateCalendar;

                        trigger OnAction()
                        var
                            ConfirmManagement: Codeunit "Confirm Management";
                            CalcForwardFromStartDateQst: Label 'Calc forward from Start Date ("previous task" controls sequence)';
                        begin
                            if ConfirmManagement.GetResponse(CalcForwardFromStartDateQst, false) then
                                Rec.CalcDueDate(Rec, 0);
                        end;
                    }
                    action("Calc backward from Due Date")
                    {
                        Caption = 'Calc backward from Due Date';
                        ToolTip = 'Calc backward from Due Date';
                        Image = CalculateCalendar;

                        trigger OnAction()
                        var
                            ConfirmManagement: Codeunit "Confirm Management";
                            CalcBackwardFromDueDateQst: Label 'Calc backward from Due Date ("previous task" controls sequence)';
                        begin
                            if ConfirmManagement.GetResponse(CalcBackwardFromDueDateQst, false) then
                                Rec.CalcDueDate(Rec, 1);
                        end;
                    }
                }
                action("Create &Order")
                {
                    Caption = 'Create Order';
                    ToolTip = 'Create Order';
                    Image = CreateDocument;
                    RunObject = page "BET FN Model Procedure Card";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Line No." = field("Line No.");
                    RunPageView = sorting("Item No.", "Line No.");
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
        DescriptionAttention: Boolean;
        DescriptionEmphasize: Boolean;
        "Due DateAttention": Boolean;
        "Due DateEmphasize": Boolean;
        "Start DateAttention": Boolean;
        "Start DateEmphasize": Boolean;
        "Task CodeAttention": Boolean;
        "Task CodeEmphasize": Boolean;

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

