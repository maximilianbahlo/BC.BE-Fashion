/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079327 "BET FN Commission Calcu Hdr"
{
    // [commission]

    Caption = 'Commission Calculation Header';
    DrillDownPageId = "BET FN Commission Calcu Lt";
    LookupPageId = "BET FN Commission Calcu Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Agent" = r,
                      tabledata "BET FN Commission Calcu Ln" = rmd,
                      tabledata "BET FN Commission Setup" = r,
                      tabledata "Currency" = r,
                      tabledata "Currency Exchange Rate" = r,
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
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(4; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = '#29179 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
        }
        field(5; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent".Code;
            ToolTip = 'Specifies the Agent No.';
            trigger OnValidate()
            var
                Agent_LT: Record "BET FN Agent";
                CommisionLine_LT: Record "BET FN Commission Calcu Ln";
                Customer_LT: Record Customer;
                Vendor_LT: Record Vendor;
                ProvisionLinesExistingErr: Label 'Commission lines already exist for Agent "%1".', Comment = '%1';
                IsHandled: Boolean;
            begin
                TestField(Status, Status::open);

                if xRec."Agent No." <> "Agent No." then begin
                    CommisionLine_LT.Reset();
                    CommisionLine_LT.SetRange("Document No.", "No.");
                    if not CommisionLine_LT.IsEmpty() then
                        Error(ProvisionLinesExistingErr, xRec."Agent No.");
                end;

                IsHandled := false;
                OnAfterCheckLinesExisting_ValidateAgentNo(Rec, IsHandled);
                if IsHandled then
                    exit;

                if "Agent No." <> '' then begin
                    Agent_LT.Get("Agent No.");
                    Agent_LT.TestField("No Commission", false);
                    "Only Paid Documents" := Agent_LT."Only Paid Documents";
                    "Personal Accounting" := Agent_LT."Personal Accounting";
                    if "Personal Accounting" then
                        "Currency Code (Agent)" := ''
                    else
                        case Agent_LT."Accounting Type" of
                            Agent_LT."Accounting Type"::"Sales Credit Memo":
                                begin
                                    Customer_LT.Get(Agent_LT."Assigned No.");
                                    "Currency Code (Agent)" := Customer_LT."Currency Code";
                                end;
                            Agent_LT."Accounting Type"::"Purchase Invoice":
                                begin
                                    Vendor_LT.Get(Agent_LT."Assigned No.");
                                    "Currency Code (Agent)" := Vendor_LT."Currency Code";
                                end;
                            else
                                Agent_LT.TestField("Accounting Type");
                        end;
                end;
            end;
        }
        field(6; "Payment Status"; Option)
        {
            BlankZero = true;
            Caption = 'Payment Status';
            Editable = false;
            OptionCaption = ' ,partially paid,full paid';
            OptionMembers = " ","partially paid","full paid";
            ToolTip = 'Specifies the Payment Status.';
        }
        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'open,closed,in Invoice/Credit Memo,posted';
            OptionMembers = open,closed,"in Invoice/Credit Memo",posted;
            ToolTip = 'Specifies the Status.';
            trigger OnValidate()
            var
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
                ConfirmManagement: Codeunit "Confirm Management";
                CloseCommissionQst: Label 'Do you really want to close the commission document?';
                CommissionCannotBeEditedErr: Label 'The commission document can no longer be edited.';
                CommissionCanOnlyBeClosedErr: Label 'The commission document can only be closed. ';
                NoCommissionLinesErr: Label 'No commission lines recorded.';
            begin
                TestField("Agent No.");

                case xRec.Status of
                    Status::open:
                        if (Status = Status::closed) then begin
                            CommissionLine_LT.Reset();
                            CommissionLine_LT.SetRange("Document No.", "No.");
                            if CommissionLine_LT.IsEmpty() then
                                Error(NoCommissionLinesErr);

                            if not ConfirmManagement.GetResponse(CloseCommissionQst, false) then
                                Error('');
                        end else
                            if not (Status = Status::open) then
                                Error(CommissionCanOnlyBeClosedErr);
                    Status::closed:
                        if not (Status in [Status::open, Status::closed]) then
                            Error(CommissionCannotBeEditedErr);
                //else
                //  Error(Text005_L);
                end;
            end;
        }
        field(8; "Applies to Document Type"; Option)
        {
            BlankZero = true;
            Caption = 'Applies to Document Type';
            OptionCaption = ' ,Purchase Invoice,Sales Credit Memo,Purchase Credit Memo,Sales Invoice';
            OptionMembers = " ","Purchase Invoice","Sales Credit Memo","Purchase Credit Memo","Sales Invoice";
            ToolTip = 'Specifies the Applies to Document Type.';
        }
        field(9; "Applies to Document No."; Code[20])
        {
            Caption = 'Applies to Document No.';
            ToolTip = 'Specifies the Applies to Document No.';
            trigger OnLookup()
            var
                PurchInvHeader_LT: Record "Purch. Inv. Header";
                PurchaseHeader_LT: Record "Purchase Header";
                SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
                SalesHeader_LT: Record "Sales Header";
                PostedPurchaseInvoice_LP: Page "Posted Purchase Invoice";
                PostedSalesCreditMemo_LP: Page "Posted Sales Credit Memo";
                FashionPurchaseInvoice_LP: Page "Purchase Invoice";
                SalesCreditMemo_LP: Page "Sales Credit Memo";
            begin

                if "Applies to Document No." <> '' then begin
                    if Status = Status::"in Invoice/Credit Memo" then
                        case "Applies to Document Type" of
                            "Applies to Document Type"::"Sales Credit Memo":
                                begin
                                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::"Credit Memo", "Applies to Document No.");
                                    Clear(SalesCreditMemo_LP);
                                    SalesCreditMemo_LP.SetRecord(SalesHeader_LT);
                                    SalesCreditMemo_LP.Run();
                                end;
                            "Applies to Document Type"::"Purchase Invoice":
                                begin
                                    PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Invoice, "Applies to Document No.");
                                    Clear(FashionPurchaseInvoice_LP);
                                    FashionPurchaseInvoice_LP.SetRecord(PurchaseHeader_LT);
                                    FashionPurchaseInvoice_LP.Run();
                                end;
                        end;
                    if Status > Status::"in Invoice/Credit Memo" then
                        case "Applies to Document Type" of
                            "Applies to Document Type"::"Sales Credit Memo":
                                begin
                                    SalesCrMemoHeader_LT.Get("Applies to Document No.");
                                    Clear(PostedSalesCreditMemo_LP);
                                    PostedSalesCreditMemo_LP.SetRecord(SalesCrMemoHeader_LT);
                                    PostedSalesCreditMemo_LP.Run();
                                end;
                            "Applies to Document Type"::"Purchase Invoice":
                                begin
                                    PurchInvHeader_LT.Get("Applies to Document No.");
                                    Clear(PostedPurchaseInvoice_LP);
                                    PostedPurchaseInvoice_LP.SetRecord(PurchInvHeader_LT);
                                    PostedPurchaseInvoice_LP.Run();
                                end;
                        end;
                end;
            end;

            trigger OnValidate()
            var
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
            begin

                if "Applies to Document No." = '' then begin
                    CommissionLine_LT.Reset();
                    CommissionLine_LT.SetRange("Document No.", "No.");
                    if CommissionLine_LT.FindSet() then begin
                        CommissionLine_LT.ModifyAll("Applies to Document Type", "Applies to Document Type");
                        CommissionLine_LT.ModifyAll("Applies to Document No.", '');
                        CommissionLine_LT.ModifyAll("Applies to Document Line No.", 0);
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
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
                Currency_LT: Record Currency;
                CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
                ConfirmManagement: Codeunit "Confirm Management";
                DoYouWantToChangeQst: Label 'Do you really want to change the %1 from %2 to %3?', Comment = '%1, %2, %3';
            begin

                TestField(Status, Status::open);

                if not ConfirmManagement.GetResponse(StrSubstNo(DoYouWantToChangeQst, FieldCaption("Currency Code (Agent)"), xRec."Currency Code (Agent)", "Currency Code (Agent)"), false) then
                    Error('');

                CommissionLine_LT.Reset();
                CommissionLine_LT.SetRange("Document No.", "No.");
                if CommissionLine_LT.FindSet() then
                    repeat
                        CommissionLine_LT."Currency Factor (Agent)" := CurrencyExchangeRate_LT.ExchangeRate(CommissionLine_LT."Source Doc. Posting Date", "Currency Code (Agent)");

                        if "Currency Code (Agent)" <> '' then begin
                            Currency_LT.Get("Currency Code (Agent)");
                            Currency_LT.TestField("Unit-Amount Rounding Precision");
                            CommissionLine_LT."Commission (Agent)" := Round(
                                  CurrencyExchangeRate_LT.ExchangeAmtLCYToFCY(CommissionLine_LT."Source Doc. Posting Date",
                                                                              "Currency Code (Agent)",
                                                                              CommissionLine_LT."Commission (LCY)",
                                                                              CommissionLine_LT."Currency Factor (Agent)"),
                                                                              Currency_LT."Unit-Amount Rounding Precision")
                        end else
                            CommissionLine_LT."Commission (Agent)" := CommissionLine_LT."Commission (LCY)";

                        CommissionLine_LT.Modify();
                    until CommissionLine_LT.Next() = 0;
            end;
        }
        field(20; "Calculation Period"; Text[30])
        {
            Caption = 'Calculation Period';
            ToolTip = 'Specifies the Calculation Period.';
            trigger OnValidate()
            var
                TextManagement_LC: Codeunit "BET FN Text Mgt Functions";
            begin
                TestField(Status, Status::open);

#pragma warning disable AA0139
                TextManagement_LC.CreateDateFilter_FN("Calculation Period");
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
        field(23; "Commission (Agent)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("BET FN Commission Calcu Ln"."Commission (Agent)" where("Document No." = field("No."),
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

    trigger OnDelete()
    var
        CommissionLine_LT: Record "BET FN Commission Calcu Ln";
    begin
        TestField(Status, Status::open);

        CommissionLine_LT.Reset();
        CommissionLine_LT.SetRange("Document No.", "No.");
        if not CommissionLine_LT.IsEmpty() then
            CommissionLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        CommissionSetup_LT: Record "BET FN Commission Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            CommissionSetup_LT.Get();
            if CommissionSetup_LT."Commission Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Commission Setup", CommissionSetup_LT.FieldNo("Commission Nos."));
            if NoSeries.AreRelated(CommissionSetup_LT."Commission Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := CommissionSetup_LT."Commission Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    trigger OnRename()
    begin
        TestField(Status, Status::open);
    end;

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="CommisionHeader_PT">Record "BET FN Commission Calcu Hdr".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(CommisionHeader_PT: Record "BET FN Commission Calcu Hdr"): Boolean
    var
        CommissionSetup_LT: Record "BET FN Commission Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        CommissionSetup_LT.Get();
        if CommissionSetup_LT."Commission Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Commission Setup", CommissionSetup_LT.FieldNo("Commission Nos."));
        if NoSeries.LookupRelatedNoSeries(CommissionSetup_LT."Commission Nos.",
                                              CommisionHeader_PT."No. Series",
                                              "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckLinesExisting_ValidateAgentNo(var CommissionCalcuHdr: Record "BET FN Commission Calcu Hdr"; var IsHandled: Boolean)
    begin
    end;
}

