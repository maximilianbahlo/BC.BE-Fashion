namespace BeTerna.Fashion.Commission.Setup;

using BeTerna.Fashion.Commission;
using Microsoft.Sales.Customer;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595067 CommissionLine
{
    // [commission]
    //TODO Rename to Commission Line
    Caption = 'Commission Code Line';
    DrillDownPageId = CommissionLines;
    LookupPageId = CommissionLines;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;
    Permissions = tabledata Commission = r, tabledata CommissionLine = r;
    fields
    {
        field(1; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            NotBlank = true;
            TableRelation = "Commission".Code;
            ToolTip = 'Specifies the Commission Code.';
        }
        field(8; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the number that identifies the rate within the commission code.';
        }
        field(7; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the sell-to customer for this rate. A blank customer defines the general fallback rate.';
        }
        field(5; "Start Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the first date on which the commission rate applies. A blank date means no starting limit.';

            trigger OnValidate()
            begin
                CheckDateOrder();
            end;
        }
        field(6; "End Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the last date on which the commission rate applies. A blank date means no ending limit.';

            trigger OnValidate()
            begin
                if ("Start Date" <> 0D) and ("End Date" <> 0D) and ("Start Date" > "End Date") then
                    FieldError("End Date", EndDateBeforeStartDateErr);
            end;
        }
        field(2; "Minimum Amount (Document)"; Decimal)
        {
            Caption = 'Minimum Amount';
            ToolTip = 'Specifies the Minimum Amount.';
            AutoFormatType = 0;
        }
        field(4; "Maximum Line Discount Rate"; Decimal)
        {
            Caption = 'Maximum Discount %';
            ToolTip = 'Specifies the Maximum Line Discount.';
            AutoFormatType = 0;
        }
        field(3; "Commission Rate"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission.';
            AutoFormatType = 0;
        }
    }

    keys
    {
        key(Key1; "Commission Code", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Commission Code", "Minimum Amount (Document)", "Maximum Line Discount Rate", "Customer No.", "Start Date", "End Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        LockCommission();
        if "Line No." = 0 then
            AssignLineNo();
        CheckValidity();
    end;

    trigger OnModify()
    begin
        LockCommission();
        CheckValidity();
    end;

    trigger OnRename()
    begin
        LockCommission();
        CheckValidity();
    end;

    var
        StartDateAfterEndDateErr: Label 'must not be later than the end date';
        EndDateBeforeStartDateErr: Label 'must not be earlier than the start date';
        LineNoErr: Label 'The line number must be greater than zero.';
        OverlapErr: Label 'Commission rate %1 overlaps another rate for the same commission code, minimum amount, maximum discount, and customer.', Comment = '%1 = commission rate record';
        OverlapTitleLbl: Label 'Overlapping commission line';
        OverlapDetailLbl: Label 'Commission line already exists for commission code %1, customer %2, minimum amount %3, and maximum line discount %4 in an overlapping validity period.', Comment = '%1 = commission code, %2 = customer number, %3 = minimum amount, %4 = maximum line discount';
        ShowCommissionLineLbl: Label 'Show commission line';

    local procedure CheckDateOrder()
    begin
        if ("Start Date" <> 0D) and ("End Date" <> 0D) and ("Start Date" > "End Date") then
            FieldError("Start Date", StartDateAfterEndDateErr);
    end;

    local procedure LockCommission()
    var
        CommissionHeader: Record Commission;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
    begin
        TestField("Commission Code");
        if IsTemporary() then
            exit;
        CommissionHeader.ReadIsolation(IsolationLevel::UpdLock);
        CommissionHeader.SetLoadFields(Code);
        if not CommissionHeader.Get("Commission Code") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), "Commission Code");
    end;

    local procedure AssignLineNo()
    var
        CommissionLine: Record CommissionLine;
    begin
        if IsTemporary() then
            CommissionLine.Copy(Rec, true);
        CommissionLine.Reset();
        CommissionLine.SetRange("Commission Code", "Commission Code");
        CommissionLine.SetLoadFields("Line No.");
        if CommissionLine.FindLast() then
            "Line No." := CommissionLine."Line No." + 10000
        else
            "Line No." := 10000;
    end;

    internal procedure CheckValidity()
    var
        CommissionLine: Record CommissionLine;
        OverlapErrorInfo: ErrorInfo;
    begin
        CheckDateOrder();
        if "Line No." <= 0 then
            Error(LineNoErr);
        if IsTemporary() then
            CommissionLine.Copy(Rec, true);
        CommissionLine.Reset();
        CommissionLine.SetRange("Commission Code", "Commission Code");
        CommissionLine.SetRange("Minimum Amount (Document)", "Minimum Amount (Document)");
        CommissionLine.SetRange("Maximum Line Discount Rate", "Maximum Line Discount Rate");
        CommissionLine.SetRange("Customer No.", "Customer No.");
        CommissionLine.SetFilter(SystemId, '<>%1', SystemId);
        SetValidityOverlapFilters(CommissionLine);
        CommissionLine.SetLoadFields("Commission Code", "Line No.");
        if not CommissionLine.FindFirst() then
            exit;

        OverlapErrorInfo.Title(OverlapTitleLbl);
        OverlapErrorInfo.Message(StrSubstNo(OverlapErr, RecordId()));
        OverlapErrorInfo.DetailedMessage(StrSubstNo(OverlapDetailLbl, "Commission Code", "Customer No.", "Minimum Amount (Document)", "Maximum Line Discount Rate"));
        OverlapErrorInfo.PageNo(Page::CommissionLines);
        OverlapErrorInfo.RecordId(CommissionLine.RecordId());
        OverlapErrorInfo.AddNavigationAction(ShowCommissionLineLbl);
        Error(OverlapErrorInfo);
    end;

    local procedure SetValidityOverlapFilters(var CommissionLine: Record CommissionLine)
    begin
        if ("Start Date" = 0D) and ("End Date" = 0D) then begin
            CommissionLine.SetRange("Start Date", 0D);
            CommissionLine.SetRange("End Date", 0D);
        end else begin
            CommissionLine.FilterGroup(-1);
            CommissionLine.SetFilter("Start Date", '<>%1', 0D);
            CommissionLine.SetFilter("End Date", '<>%1', 0D);
            CommissionLine.FilterGroup(0);
            if "End Date" <> 0D then
                CommissionLine.SetFilter("Start Date", '%1|<=%2', 0D, "End Date");
            if "Start Date" <> 0D then
                CommissionLine.SetFilter("End Date", '%1|>=%2', 0D, "Start Date");
        end;
    end;
}

