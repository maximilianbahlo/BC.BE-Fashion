#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594450 "BET FD Create Deficiency"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateDeficiencyTasks();
        CreateDeficiencyTemplates();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo deficiency tasks
    /// </summary>
    /// <param name="BETFNDeficiencyTask"></param>
    /// <param name="DeficiencyCode"></param>
    /// <param name="Description"></param>
    /// <param name="BaseQuantity"></param>
    /// <param name="Price"></param>
    local procedure CreateDeficiencyTasks(var BETFNDeficiencyTask: Record "BET FN Deficiency Task"; DeficiencyCode: Code[10]; Description: Text[80]; BaseQuantity: Decimal; Price: Decimal)
    begin
        BETFNDeficiencyTask.Init();
        BETFNDeficiencyTask.Code := DeficiencyCode;
        BETFNDeficiencyTask.Description := Description;
        BETFNDeficiencyTask."Base Quantity" := BaseQuantity;
        BETFNDeficiencyTask."Price (LCY)" := Price;
        BETFNDeficiencyTask.Insert();
    end;


    /// <summary>
    /// Creates fashion deficiency tasks
    /// </summary>
    local procedure CreateDeficiencyTasks()
    var
        BETFNDeficiencyTask: Record "BET FN Deficiency Task";
    begin
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '01', 'Cartons were not numbered consecutively', 1, 50);
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '02', 'Receiver was not printed on the carton', 1, 50);
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '03', 'Consignor was not printed on the carton', 1, 50);
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '30', 'Administration effort (debit note amount less € 200,00)', 1, 40);
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '31', 'Administration effort (debit note amount more than € 200,00)', 1, 75);
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '32', 'Expenses per Branch / Article ( € 2,50 x Number of Branches )', 0, 2.50);
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '33', 'Morework at discharge because of goods for other consignees', 1, 32);
        Clear(BETFNDeficiencyTask);
        CreateDeficiencyTasks(BETFNDeficiencyTask, '36', 'Other', 0, 32);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo deficiency template headers
    /// </summary>
    /// <param name="BETFNDeficiencyTmpltHdr"></param>
    /// <param name="DeficiencyTmpltCode"></param>
    /// <param name="Description"></param>
    local procedure CreateDeficiencyTmpltHeaders(var BETFNDeficiencyTmpltHeader: Record "BET FN Deficiency Tmplt Header"; DeficiencyTmpltCode: Code[20]; Description: Text[50])
    begin
        BETFNDeficiencyTmpltHeader.Init();
        BETFNDeficiencyTmpltHeader.Validate("No.", DeficiencyTmpltCode);
        BETFNDeficiencyTmpltHeader.Description := Description;
        BETFNDeficiencyTmpltHeader.Insert(true);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo deficiency template lines
    /// </summary>
    /// <param name="BETFNDeficiencyTmpltLine"></param>
    /// <param name="Type"></param>
    /// <param name="TaskNo"></param>
    /// <param name="DeficiencyTmpltCode"></param>
    /// <param name="LineNo"></param>
    /// <param name="Description"></param>
    local procedure CreateDeficiencyTmpltLines(var BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line"; Type: Option; TaskNo: Code[10]; DeficiencyTmpltCode: Code[20]; LineNo: Integer; Description: Text[50])
    begin
        BETFNDeficiencyTmpltLine.Init();
        BETFNDeficiencyTmpltLine.Type := Type;
        BETFNDeficiencyTmpltLine."Document No." := DeficiencyTmpltCode;
        BETFNDeficiencyTmpltLine."Line No." := LineNo;

        if Type = BETFNDeficiencyTmpltLine.Type::Task then
            BETFNDeficiencyTmpltLine.Validate("Task No.", TaskNo);
        if Type = BETFNDeficiencyTmpltLine.Type::Headline then
            BETFNDeficiencyTmpltLine.Description := Description;
        BETFNDeficiencyTmpltLine.Insert(true);
    end;

    /// <summary>
    /// Creates fashion deficiency templates
    /// </summary>
    local procedure CreateDeficiencyTemplates()
    var
        BETFNDeficiencyTmpltHeader: Record "BET FN Deficiency Tmplt Header";
        BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line";
    begin
        // 1. Header
        Clear(BETFNDeficiencyTmpltHeader);
        CreateDeficiencyTmpltHeaders(BETFNDeficiencyTmpltHeader, 'MLV0002', 'Small tests');
        Clear(BETFNDeficiencyTmpltHeader);
        CreateDeficiencyTmpltHeaders(BETFNDeficiencyTmpltHeader, 'MLV0003', 'Expenses');

        // 2. Lines
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Headline, '', 'MLV0002', 5000, 'Cartons');
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Task, '01', 'MLV0002', 10000, '');
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Task, '02', 'MLV0002', 20000, '');
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Task, '03', 'MLV0002', 30000, '');

        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Headline, '', 'MLV0003', 10000, 'Additional expenses');
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Task, '30', 'MLV0003', 20000, '');
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Task, '31', 'MLV0003', 30000, '');
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Task, '33', 'MLV0003', 40000, '');
        Clear(BETFNDeficiencyTmpltLine);
        CreateDeficiencyTmpltLines(BETFNDeficiencyTmpltLine, BETFNDeficiencyTmpltLine.Type::Task, '36', 'MLV0003', 50000, '');
    end;
}