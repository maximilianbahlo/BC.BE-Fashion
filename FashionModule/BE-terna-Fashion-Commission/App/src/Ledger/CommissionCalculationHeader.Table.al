namespace BeTerna.Fashion.Commission.Ledger;

using Microsoft.Finance.Currency;
using Microsoft.Foundation.Navigate;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Ledger;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using System.Utilities;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Settlement;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5595063 CommissionCalculationHeader
{
    Caption = 'Commission Calculation Header';
    DrillDownPageId = CommissionCalculationList;
    LookupPageId = CommissionCalculationList;
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    DataPerCompany = true;
    Permissions = tabledata "BET FN Agent" = r,
        tabledata CommissionCalculationLine = rmd,
        tabledata CommissionSetup = r,
        tabledata "Currency" = r,
        tabledata "Customer" = r,
        tabledata "Purch. Inv. Header" = r,
        tabledata "Purchase Header" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Header" = r,
        tabledata "Vendor" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';

            trigger OnValidate()
            var
                CommissionSetup: Record CommissionSetup;
                NoSeries: Codeunit "No. Series";
            begin
                if "No." = xRec."No." then
                    exit;
                if not CommissionSetup.Get() then
                    CommissionSetup.Init();
                NoSeries.TestManual(CommissionSetup."Commission Nos.");
                Validate("No. Series", '');
            end;
        }
        field(2; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            Editable = false;
            ToolTip = 'Specifies the Creation Date.';
        }
        field(4; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            Editable = false;
            ToolTip = 'Specifies the creating user.';
        }
        field(5; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent".Code;
            ToolTip = 'Specifies the Agent No.';
            trigger OnValidate()
            var
                CommisionLine: Record CommissionCalculationLine;
                IsHandled: Boolean;
            begin
                TestField(Status, Status::open);

                if xRec."Agent No." <> "Agent No." then begin
                    CommisionLine.Reset();
                    CommisionLine.SetRange("Document No.", "No.");
                    if not CommisionLine.IsEmpty() then
                        Error(ProvisionLinesExistingErr, xRec."Agent No.");
                end;

                IsHandled := false;
                OnAfterCheckLinesExisting_ValidateAgentNo(Rec, IsHandled);
                if IsHandled then
                    exit;

                CommissionHelper.ApplyAgentConfiguration(Rec);
            end;
        }
        field(6; "Payment Status"; Enum CommissionPaymentStatus)
        {
            BlankZero = true;
            Caption = 'Payment Status';
            Editable = false;
            ToolTip = 'Specifies the Payment Status.';
        }
        field(7; Status; Enum DocCommissionCalcStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the Status.';
            trigger OnValidate()
            begin
                TestField("Agent No.");
                CommissionHelper.ValidateCommissionStatusChange(Rec, xRec.Status);
            end;
        }
        field(8; "Applies to Document Type"; Enum "Item Ledger Document Type")
        {
            BlankZero = true;
            Caption = 'Applies to Document Type';
            ToolTip = 'Specifies the Applies to Document Type.';
        }
        field(9; "Applies to Document No."; Code[20])
        {
            Caption = 'Applies to Document No.';
            ToolTip = 'Specifies the Applies to Document No.';
            trigger OnLookup()
            begin
                if "Applies to Document No." <> '' then
                    CommissionHelper.ShowAppliedDocument(Rec);
            end;

            trigger OnValidate()
            var
                CommissionLine: Record CommissionCalculationLine;
            begin

                if "Applies to Document No." = '' then begin
                    CommissionLine.Reset();
                    CommissionLine.SetRange("Document No.", "No.");
                    if CommissionLine.FindSet() then begin
                        CommissionLine.ModifyAll("Applies to Document Type", "Applies to Document Type", false);
                        CommissionLine.ModifyAll("Applies to Document No.", '', false);
                        CommissionLine.ModifyAll("Applies to Document Line No.", 0, false);
                    end;
                end;
            end;
        }
        field(11; "Personal Accounting"; Boolean)
        {
            Caption = 'Personal Accounting';
            ToolTip = 'Specifies if Personal Accounting.';
            trigger OnValidate()
            begin
                TestField(Status, Status::open);
            end;
        }
        field(12; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agent Name.';
        }
        field(14; "Currency Code (Agent)"; Code[10])
        {
            Caption = 'Currency Code (Agent)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code of the Agent.';
            trigger OnValidate()
            var
                CommissionLine: Record CommissionCalculationLine;
                Currency: Record Currency;
                CurrencyExchangeRate: Record "Currency Exchange Rate";
                CommissionErrorHelper: Codeunit CommissionErrorHelper;
                ConfirmManagement: Codeunit "Confirm Management";
                DoYouWantToChangeQst: Label 'Do you really want to change the %1 from %2 to %3?', Comment = '%1, %2, %3';
            begin

                TestField(Status, Status::open);

                if not ConfirmManagement.GetResponse(StrSubstNo(DoYouWantToChangeQst, FieldCaption("Currency Code (Agent)"), xRec."Currency Code (Agent)", "Currency Code (Agent)"), false) then
                    Error('');

                CommissionLine.Reset();
                CommissionLine.SetRange("Document No.", "No.");
                if CommissionLine.FindSet() then
                    repeat
                        CommissionLine.Validate("Currency Factor (Agent)", CurrencyExchangeRate.ExchangeRate(CommissionLine."Source Doc. Posting Date", "Currency Code (Agent)"));

                        if "Currency Code (Agent)" <> '' then begin
                            Currency.SetLoadFields("Unit-Amount Rounding Precision");
                            if not Currency.Get("Currency Code (Agent)") then
                                CommissionErrorHelper.ThrowErrorRecordNotFound(Currency.TableCaption(), "Currency Code (Agent)");
                            Currency.TestField("Unit-Amount Rounding Precision");
                            CommissionLine.Validate("Commission (Agent)", Round(
                                  CurrencyExchangeRate.ExchangeAmtLCYToFCY(CommissionLine."Source Doc. Posting Date",
                                                                              "Currency Code (Agent)",
                                                                              CommissionLine."Commission (LCY)",
                                                                              CommissionLine."Currency Factor (Agent)"),
                                                                              Currency."Unit-Amount Rounding Precision"));
                        end else
                            CommissionLine.Validate("Commission (Agent)", CommissionLine."Commission (LCY)");

                        CommissionLine.Modify(true);
                    until CommissionLine.Next() = 0;
            end;
        }
        field(20; "Calculation Period"; Text[30])
        {
            Caption = 'Calculation Period';
            ToolTip = 'Specifies the Calculation Period.';
            trigger OnValidate()
            var
                TextMgtFunctions: Codeunit "BET FN Text Mgt Functions";
            begin
                TestField(Status, Status::open);

#pragma warning disable AA0139
                TextMgtFunctions.CreateDateFilter_FN("Calculation Period");
#pragma warning restore AA0139
            end;
        }
        field(21; "Calculated Automatically"; Boolean)
        {
            Caption = 'Calculated Automatically';
            ToolTip = 'Specifies if the document was calculated automatically.';
        }
        field(22; "Only Paid Documents"; Boolean)
        {
            Caption = 'Only Payed Documents';
            ToolTip = 'Specifies if Only Paid Documents are used.';
        }
#pragma warning disable AA0232 // warning already fixed but still appears bc of MS bug https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/analyzers/codecop-aa0232?wt.mc_id=d365bc_inproduct_alextension#reason-for-the-rule
        field(23; "Commission (Agent)"; Decimal)
#pragma warning restore AA0232
        {
            AutoFormatExpression = "Currency Code (Agent)";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum(CommissionCalculationLine."Commission (Agent)" where("Document No." = field("No."),
                                                                                        Indentation = const(1)));
            Caption = 'Commission (Agent)';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Applies to Document No.", "Applies to Document Type")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        CommissionHelper: Codeunit CommissionHelper;
        ProvisionLinesExistingErr: Label 'Commission lines already exist for Agent "%1".', Comment = '%1';

    trigger OnDelete()
    var
        CommissionLine: Record CommissionCalculationLine;
    begin
        TestField(Status, Status::open);

        CommissionLine.Reset();
        CommissionLine.SetRange("Document No.", "No.");
        if not CommissionLine.IsEmpty() then
            CommissionLine.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        CommissionSetup: Record CommissionSetup;
        NoSeries: Codeunit "No. Series";
        SetupSubscriber: Codeunit CommHelpersSetupSubscriber;
    begin
        if "No." = '' then begin
            SetupSubscriber.GetCommissionSetup(CommissionSetup);
            CommissionSetup.TestField("Commission Nos.");
            if NoSeries.AreRelated(CommissionSetup."Commission Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := CommissionSetup."Commission Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    trigger OnRename()
    begin
        TestField(Status, Status::open);
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckLinesExisting_ValidateAgentNo(var CommissionCalcuHdr: Record CommissionCalculationHeader; var IsHandled: Boolean)
    begin
    end;
}

