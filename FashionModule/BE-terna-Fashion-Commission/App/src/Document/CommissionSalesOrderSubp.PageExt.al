namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Extends Sales Order Subform with the "Change Commission %" action,
/// moved from the Base "BET FN Sales Order Subpage Ext" page extension.
/// </summary>
pageextension 5595127 CommissionSalesOrderSubp extends "Sales Order Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("BETFN Commission Code"; Rec."BETFN Commission Code")
            {
                ApplicationArea = All;
            }
            field("BETFN No. of Commission Lines"; Rec."BETFN No. of Commission Lines")
            {
                ApplicationArea = All;
            }
        }

        modify("Item Reference No.")
        {
            trigger OnBeforeValidate()
            begin
                ItemReferenceNoOnAfterValidate();
            end;
        }
    }

    actions
    {
        addafter("BET FN Deactivate Cancel")
        {
            action(BETFNChangeCommissionPct)
            {
                ApplicationArea = All;
                Caption = 'Change Commission %';
                ToolTip = 'Prompts for a new commission percentage and applies it to the selected sales lines.';
                Image = Percentage;

                trigger OnAction()
                begin
                    LicenseCheckMgt.CheckLicense();
                    ChangeCommission();
                end;
            }
        }
        addafter(SelectItemSubstitution)
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines for the current sales order line.';
                Image = WageLines;
                RunObject = page DocumentCommissionLines;
                RunPageLink = Type = const(Sale),
                                    "Source Document Type" = field("Document Type"),
                                    "Source Document No." = field("Document No."),
                                    "Source Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }

    var
        LicenseCheckMgt: Codeunit "BET FN License Check Mgt";

    local procedure ItemReferenceNoOnAfterValidate()
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        DocumentLine: RecordRef;
    begin
        if Rec."BET FN Agent No" <> '' then begin
            CurrPage.SaveRecord();
            DocumentLine.GetTable(Rec);
            CommissionLineMgrResolver.GetSalesLineMgr().CreateLines(DocumentLine);
        end;
    end;

    local procedure ChangeCommission()
    var
        SalesLine: Record "Sales Line";
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        DocumentLine: RecordRef;
        CommissionValue: Decimal;
        Changed: Integer;
        Skipped: Integer;
        EnterNewCommissionValueTxt: Label 'Please, give an new Commission Value (No of. Lines %1):', Comment = '%1';
        FinishMsg: Label 'The new commission rate %1% has been applied to the marked sale lines.\\Modified: %2\Skipped: %3', Comment = '%1,%2,%3';
    begin
        CurrPage.SetSelectionFilter(SalesLine);

        if (not Evaluate(CommissionValue, InputDialog(StrSubstNo(EnterNewCommissionValueTxt, SalesLine.Count())))) and
           (CommissionValue <= 0)
        then
            exit;

        if SalesLine.FindSet() then
            repeat
                DocumentLine.GetTable(SalesLine);
                if CommissionLineMgrResolver.GetSalesLineMgr().ChangeRate(DocumentLine, CommissionValue) then
                    Changed += 1
                else
                    Skipped += 1;
            until SalesLine.Next() = 0;
        Message(FinishMsg, CommissionValue, Changed, Skipped);
    end;

    local procedure InputDialog(LabelCaption: Text) RetVal: Text
    var
        StandardDialog: Page "BET FN Standard Dialog";
    begin
        Clear(StandardDialog);
        StandardDialog.LookupMode(true);
        StandardDialog.SetUpTextValue(true, LabelCaption, '');
        if not (StandardDialog.RunModal() = Action::LookupOK) then
            exit;
        RetVal := StandardDialog.GetValueText();
    end;
}
