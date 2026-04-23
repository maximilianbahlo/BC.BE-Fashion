/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
table 5079380 "BET FN Currency Plan Header"
{
    Caption = 'Currency Plan Header';
    DrillDownPageId = "BET FN Currency Plan Documents";
    LookupPageId = "BET FN Currency Plan Documents";
    DataClassification = CustomerContent;
    Access = Public;

    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Bank Account" = r,
                      tabledata "BET FN Currency Plan Line" = rd,
                      tabledata "BET FN CurrPlanPurchWithdr Ent" = rd,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the value of the Document No. field.';
        }
        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the value of the Vendor No. field.';
            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
            begin
                CalcFields(Name);
                if Vendor_LT.Get("Vendor No.") then begin
                    if "Currency Code" = '' then
                        "Currency Code" := Vendor_LT."Currency Code";

                    if "Shipment Method Code" = '' then
                        "Shipment Method Code" := Vendor_LT."Shipment Method Code";
                end;
            end;
        }
        field(3; Name; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Name field.';
        }
        field(4; "Shipment Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            TableRelation = "Shipment Method";
            ToolTip = 'Specifies the value of the Shipment Method Code field.';
        }
        field(5; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the value of the Currency Code field.';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(8; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
            ToolTip = 'Specifies the value of the Payment Terms Code field.';
        }
        field(9; Season; Code[10])
        {
            Caption = 'Season';
            TableRelation = "BET FN Season";
        }
        field(11; "Removal Position"; Integer)
        {
            CalcFormula = count("BET FN CurrPlanPurchWithdr Ent" where("Currency Plan No." = field("Document No.")));
            Caption = 'Removal Position';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Removal Position field.';
        }
        field(12; Amount; Decimal)
        {
            CalcFormula = sum("BET FN Currency Plan Line".Amount where("Document No." = field("Document No.")));
            Caption = 'Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Amount field.';
        }
        field(13; "Bank Account"; Code[20])
        {
            Caption = 'Bank Account';
            TableRelation = "Bank Account";
            ToolTip = 'Specifies the value of the Bank Account field.';
            trigger OnValidate()
            var
                BankAccount_LT: Record "Bank Account";
            begin
                if "Bank Account" <> '' then begin
                    BankAccount_LT.Get("Bank Account");
                    "Currency Code" := BankAccount_LT."Currency Code";
                end;
            end;
        }
        field(14; "Planned Amount"; Decimal)
        {
            CalcFormula = sum("BET FN CurrPlanPurchWithdr Ent".Amount where("Currency Plan No." = field("Document No.")));
            Caption = 'Planned Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Planned Amount field.';
        }
        field(16; "Planned Amount (LCY)"; Decimal)
        {
            CalcFormula = sum("BET FN CurrPlanPurchWithdr Ent"."Amount (LCY)" where("Currency Plan No." = field("Document No.")));
            Caption = 'Planned Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Planned Amount (LCY) field.';
        }
        field(20; Status; Enum "BET FN Curr Plan Header Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the value of the Status field.';
        }
    }

    keys
    {
        key(Key1; "Document No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNCurrencyPlanLine: Record "BET FN Currency Plan Line";
        BETFNCurrPlanPurchWithdrEnt: Record "BET FN CurrPlanPurchWithdr Ent";
    begin
        BETFNCurrencyPlanLine.Reset();
        BETFNCurrencyPlanLine.SetRange("Document No.", "Document No.");
        if not BETFNCurrencyPlanLine.IsEmpty() then
            BETFNCurrencyPlanLine.DeleteAll();

        BETFNCurrPlanPurchWithdrEnt.Reset();
        BETFNCurrPlanPurchWithdrEnt.SetRange("Currency Plan No.", "Document No.");
        if not BETFNCurrPlanPurchWithdrEnt.IsEmpty() then
            BETFNCurrPlanPurchWithdrEnt.DeleteAll();
    end;

    trigger OnInsert()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSeriesManagement: Codeunit "No. Series";
        LetterOfCreditsCodeIsEmptyErr: Label 'Field %1 in table %2 cannot be empty.', Comment = '%1 = Fieldname, %2 = TableName';
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Letter of Credits" = '' then
            Error(LetterOfCreditsCodeIsEmptyErr, BETFNFashionSetup.FieldCaption("Letter of Credits"), BETFNFashionSetup.TableCaption());
        if "Document No." = '' then
            "Document No." := NoSeriesManagement.GetNextNo(BETFNFashionSetup."Letter of Credits", WorkDate(), true);
        if Season = '' then;
        // Season := BETFNFashionSetup."Current Purchase Season";
        ;
    end;

    trigger OnRename()
    var
        Text001_Err: Label 'Rename not allowed.';
    begin
        Error(Text001_Err);
    end;

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="BETFNCurrencyPlanHeader">Record "BET FN Currency Plan Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header"): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSeriesManagement: Codeunit "No. Series";
        LetterOfCreditsCodeIsEmptyErr: Label 'Field %1 in table %2 cannot be empty.', Comment = '%1 = Fieldname, %2 = TableName';
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Letter of Credits" = '' then
            Error(LetterOfCreditsCodeIsEmptyErr, BETFNFashionSetup.FieldCaption("Letter of Credits"), BETFNFashionSetup.TableCaption());
        if NoSeriesManagement.LookupRelatedNoSeries(BETFNFashionSetup."Letter of Credits", BETFNCurrencyPlanHeader."No. Series", "No. Series") then begin
            NoSeriesManagement.GetNextNo("Document No.");
            exit(true);
        end;
    end;
}

