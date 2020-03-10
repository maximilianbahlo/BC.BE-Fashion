page 5138686 "Model Procedure Line"
{
    AutoSplitKey = true;
    Caption = 'Model Procedure Line';
    DataCaptionFields = "Item No.";
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Model Procedure Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Task Code"; "Task Code")
                {
                    Style = Strong;
                    StyleExpr = "Task CodeEmphasize";
                }
                field(Description; Description)
                {
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field(Dependency; Dependency)
                {
                }
                field("Start Date"; "Start Date")
                {
                    Style = Strong;
                    StyleExpr = "Start DateEmphasize";
                }
                field(Duration; Duration)
                {
                }
                field("Due Date"; "Due Date")
                {
                    Style = Strong;
                    StyleExpr = "Due DateEmphasize";
                }
                field(Responsibility; Responsibility)
                {
                }
                field(Status; Status)
                {
                }
                field("Sample Type"; "Sample Type")
                {
                }
                field("Document Type"; "Document Type")
                {
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    Visible = false;

                    trigger OnAssistEdit()
                    begin
                        if "Document No." <> '' then
                            OpenDocument(Rec);
                    end;
                }
                field("Kind of receiver"; "Kind of receiver")
                {
                }
                field(Receiver; Receiver)
                {
                }
                field("Receiver Name"; "Receiver Name")
                {
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("&Task")
            {
                Caption = '&Task';
                Visible = true;
                action("Employee Card")
                {
                    Caption = 'Employee Card';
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
                    Caption = 'Use Template';
                    Image = ApplyTemplate;

                    trigger OnAction()
                    var
                        ModProcTempl_LT: Record "Model Procedure Template";
                        GettemplateForItemQst: Label 'Get Template %1 for Item %2 (Existing lines will be deleted)?', Comment = '%1 %2';
                    begin
                        ModProcTempl_LT.Reset();
                        if Page.RunModal(Page::"Model Procedure Template", ModProcTempl_LT) = Action::LookupOK then begin
                            if not Confirm(GettemplateForItemQst, false, ModProcTempl_LT.Code, GetFilter("Item No.")) then
                                exit;
                            GetTemplate(ModProcTempl_LT, GetFilter("Item No."));
                        end;
                    end;
                }
                group("&Date calculation")
                {
                    Caption = '&Date calculation';
                    Image = CalculateCalendar;
                    action("&Delete Startdate and Due Date")
                    {
                        Caption = '&Delete Startdate and Due Date';
                        Image = Delete;

                        trigger OnAction()
                        begin
                            CLearDates(Rec);
                        end;
                    }
                    action("Calc &forward from Start Date")
                    {
                        Caption = 'Calc &forward from Start Date';
                        Image = CalculateCalendar;

                        trigger OnAction()
                        var
                            CalcForwardFromStartDateQst: Label 'Calc forward from Start Date ("previous task" controls sequence)';
                        begin
                            if Confirm(CalcForwardFromStartDateQst) then
                                CalcDueDate(Rec, 0);
                        end;
                    }
                    action("Calc backward from Due Date")
                    {
                        Caption = 'Calc backward from Due Date';
                        Image = CalculateCalendar;

                        trigger OnAction()
                        var
                            CalcBackwardFromDueDateQst: Label 'Calc backward from Due Date ("previous task" controls sequence)';
                        begin
                            if Confirm(CalcBackwardFromDueDateQst) then
                                CalcDueDate(Rec, 1);
                        end;
                    }
                }
                action("Create &Order")
                {
                    Caption = 'Create &Order';
                    Image = CreateDocument;
                    RunObject = Page "Model Procedure Card";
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
        if "Manual Start Date" or "Manual Due Date" then
            "Task CodeEmphasize" := true
        else
            "Task CodeEmphasize" := false;

        if SuccessorExists(Rec) then
            "Task CodeAttention" := false
        else
            ;
    end;

    local procedure DescriptionOnFormat()
    begin
        if "Manual Start Date" or "Manual Due Date" then
            DescriptionEmphasize := true
        else
            DescriptionEmphasize := false;

        if SuccessorExists(Rec) then
            DescriptionAttention := false
        else
            ;
    end;

    local procedure StartDateOnFormat()
    begin
        if ("Start Date" < WorkDate()) and (Status = Status::Open) then
            "Start DateAttention" := true
        else
            "Start DateAttention" := false;

        if "Manual Start Date" then
            "Start DateEmphasize" := true
        else
            "Start DateEmphasize" := false;
    end;

    local procedure DueDateOnFormat()
    begin
        if ("Due Date" < WorkDate()) and (Status = Status::Open) then
            "Due DateAttention" := true
        else
            "Due DateAttention" := false;

        if "Manual Due Date" then
            "Due DateEmphasize" := true
        else
            "Due DateEmphasize" := false;
    end;
}

