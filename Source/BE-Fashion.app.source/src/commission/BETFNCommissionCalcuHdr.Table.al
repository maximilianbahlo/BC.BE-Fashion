/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079327 "BET FN Commission Calcu Hdr"
{
    // [commission]
    // BEDAV SF 22.04.15 new fields 20..23
    // beterna MTH 07.03.18 div. Optimierungen
    // beterna CLI 11.03.19 Code-Isolierung: Varibale in Trigger "Calculation Period - OnValidate" angepasst (COD41 -> COD5079428)
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series

    Caption = 'Commission Calculation Header';
    DrillDownPageID = "BET FN Commission Calcu Lt";
    LookupPageID = "BET FN Commission Calcu Lt";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            Editable = false;
        }
        field(4; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
            Editable = false;
        }
        field(5; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            TableRelation = "BET FN Agent".Code;

            trigger OnValidate()
            var
                CommisionLine_LT: Record "BET FN Commission Calcu Ln";
                Agent_LT: Record "BET FN Agent";
                Customer_LT: Record Customer;
                Vendor_LT: Record Vendor;
                ProvisionLinesExistingErr: Label 'Es existieren bereits Provsionszeilen zu dem Vertreter "%1".', Comment = '%1';
            begin
                TestField(Status, Status::open);

                if xRec."Agent No." <> "Agent No." then begin
                    CommisionLine_LT.Reset();
                    CommisionLine_LT.SetRange("Document No.", "No.");
                    if not CommisionLine_LT.IsEmpty() then begin
                        Error(ProvisionLinesExistingErr, xRec."Agent No.");
                    end;
                end;

                if "Agent No." <> '' then begin
                    Agent_LT.Get("Agent No.");
                    // beterna MTH 07.03.18...
                    Agent_LT.TestField("No Commission", false);
                    "Only Paid Documents" := Agent_LT."Only Paid Documents";
                    // ...beterna MTH 07.03.18
                    "Personal Accounting" := Agent_LT."Personal Accounting";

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
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Payment Status';
            Editable = false;
            OptionCaption = ' ,partially paid,full paid';
            OptionMembers = " ","partially paid","full paid";
        }
        field(7; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'open,closed,in Invoice/Credit Memo,posted';
            OptionMembers = open,closed,"in Invoice/Credit Memo",posted;

            trigger OnValidate()
            var
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
                CommissionCanOnlyBeClosedErr: Label 'Der Provisionsbeleg darf nur geschlossen werden. ';
                NoCommissionLinesErr: Label 'Keine Provisionszeilen erfasst.';
                CloseCommissionQst: Label 'Möchten Sie den Provisionsbeleg wirklich abschließen?';
                CommissionCannotBeEditedErr: Label 'Der Provisionsbeleg darf nicht mehr bearbeitet werden.';
            begin
                TestField("Agent No.");

                case xRec.Status of
                    Status::open:
                        begin
                            if (Status = Status::closed) then begin
                                CommissionLine_LT.Reset();
                                CommissionLine_LT.SetRange("Document No.", "No.");
                                if CommissionLine_LT.IsEmpty() then
                                    Error(NoCommissionLinesErr);

                                if not Confirm(CloseCommissionQst, false) then
                                    Error('');
                            end else
                                if not (Status = Status::open) then
                                    Error(CommissionCanOnlyBeClosedErr);
                        end;
                    Status::closed:
                        begin
                            if not (Status in [Status::open, Status::closed]) then
                                Error(CommissionCannotBeEditedErr);
                        end;
                //ELSE
                //  Error(Text005_L);
                end;
            end;
        }
        field(8; "Applies to Document Type"; Option)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Applies to Document Type';
            OptionCaption = ' ,Purchase Invoice,Sales Credit Memo';
            OptionMembers = " ","Purchase Invoice","Sales Credit Memo";
        }
        field(9; "Applies to Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Applies to Document No.';

            trigger OnLookup()
            var
                SalesHeader_LT: Record "Sales Header";
                PurchaseHeader_LT: Record "Purchase Header";
                SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
                PurchInvHeader_LT: Record "Purch. Inv. Header";
                FashionPurchaseInvoice_LP: Page "Purchase Invoice";
                SalesCreditMemo_LP: Page "Sales Credit Memo";
                PostedPurchaseInvoice_LP: Page "Posted Purchase Invoice";
                PostedSalesCreditMemo_LP: Page "Posted Sales Credit Memo";
            begin

                if "Applies to Document No." <> '' then begin
                    if Status = Status::"in Invoice/Credit Memo" then begin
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
                    end;
                    if Status > Status::"in Invoice/Credit Memo" then begin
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
            DataClassification = CustomerContent;
            Caption = 'Personal Accounting';

            trigger OnValidate()
            begin
                TestField(Status, Status::open);
            end;
        }
        field(12; "Agent Name"; Text[50])
        {

            CalcFormula = Lookup("BET FN Agent".Description WHERE(Code = FIELD("Agent No.")));
            Caption = 'Agent Name';
            Description = 'Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Currency Code (Agent)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (Agent)';
            TableRelation = Currency;

            trigger OnValidate()
            var
                CommissionLine_LT: Record "BET FN Commission Calcu Ln";
                CurrencyExchangeRate_LT: Record "Currency Exchange Rate";
                Currency_LT: Record Currency;
                DoYouWantToChangeQst: Label 'Do you really want to change the %1 from %2 to %3?', Comment = '%1, %2, %3';
            begin

                TestField(Status, Status::open);

                if not Confirm(DoYouWantToChangeQst, false, FieldCaption("Currency Code (Agent)"), xRec."Currency Code (Agent)", "Currency Code (Agent)") then
                    Error('');

                CommissionLine_LT.Reset();
                CommissionLine_LT.SetRange("Document No.", "No.");
                if CommissionLine_LT.FindSet() then begin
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
            end;
        }
        field(20; "Calculation Period"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Period';
            Description = 'BEDAV SF 22.04.15';

            trigger OnValidate()
            var
                TextManagement_LC: Codeunit "BET FN Text Mgt Functions";
            begin
                TestField(Status, Status::open);

                TextManagement_LC.CreateDateFilter_FN("Calculation Period");  // beterna CLI 11.03.19
            end;
        }
        field(21; "Calculated Automatically"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculated Automatically';
            Description = 'BEDAV SF 22.04.15';
        }
        field(22; "Only Paid Documents"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Only Payed Documents';
            Description = 'BEDAV SF 22.04.15';
        }
        field(23; "Commission (Agent)"; Decimal)
        {

            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("BET FN Commission Calcu Ln"."Commission (Agent)" WHERE("Document No." = FIELD("No."),
                                                                                        Indentation = CONST(1)));
            Caption = 'Commission (Agent)';
            Description = 'BEDAV SF 22.04.15';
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
            MaintainSIFTIndex = false;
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
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        "Creation Date" := WorkDate();
        "Created by User" := UserId();

        if "No." = '' then begin
            CommissionSetup_LT.Get();
            CommissionSetup_LT.TestField("Commission Nos.");
            NoSeriesManagement_LC.InitSeries(CommissionSetup_LT."Commission Nos.", xRec."No. Series", "Creation Date", "No.", "No. Series");
        end;
    end;

    trigger OnRename()
    begin
        TestField(Status, Status::open);
    end;

    [Scope('OnPrem')]
    procedure AssistEdit(CommisionHeader_PT: Record "BET FN Commission Calcu Hdr"): Boolean
    var
        CommissionSetup_LT: Record "BET FN Commission Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        CommissionSetup_LT.Get();
        CommissionSetup_LT.TestField("Commission Nos.");
        if NoSeriesManagement_LC.SelectSeries(CommissionSetup_LT."Commission Nos.",
                                              CommisionHeader_PT."No. Series",
                                              "No. Series") then begin
            NoSeriesManagement_LC.SetSeries("No.");
            exit(true);
        end;
    end;
}

