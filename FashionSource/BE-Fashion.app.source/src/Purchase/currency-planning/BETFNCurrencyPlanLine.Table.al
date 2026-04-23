/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
table 5079381 "BET FN Currency Plan Line"
{
    Caption = 'Currency Plan Line';
    DataClassification = CustomerContent;
    Access = Public;

    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Currency Plan Header" = r,
                      tabledata "BET FN CurrPlanPurchWithdr Ent" = rd;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Currency Plan Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Bank Account"; Code[20])
        {
            Caption = 'Bank Account';
            TableRelation = "Bank Account";
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the value of the Vendor No. field.';
        }
        field(11; Name; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Name field.';
        }
        field(12; "Shipment Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            ToolTip = 'Specifies the value of the Shipment Method Code field.';
        }
        field(19; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order),
                                                          "No." = field("Order No."));
            ToolTip = 'Specifies the value of the Order No. field.';
        }
        field(22; "Order Quantity"; Decimal)
        {
            Caption = 'Order Quantity';
            ToolTip = 'Specifies the value of the Order Quantity field.';
        }
        field(23; Price; Decimal)
        {
            Caption = 'Price';
        }
        field(24; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            ToolTip = 'Specifies the value of the Currency Code field.';
        }
        field(25; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the value of the Amount field.';
        }
        field(33; "Expected Receipt Date"; Date)
        {
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the value of the Expected Receipt Date field.';
        }
        field(34; "Expected Due Date"; Date)
        {
            Caption = 'Expected Due Date';
            ToolTip = 'Specifies the value of the Expected Due Date field.';
        }
        field(35; "Planned Amount"; Decimal)
        {
            CalcFormula = sum("BET FN CurrPlanPurchWithdr Ent".Amount where("Currency Plan No." = field("Document No."),
                                                                            "Currency Plan Line No." = field("Line No.")));
            Caption = 'Planned Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Planned Amount field.';
        }
        field(36; Difference; Boolean)
        {
            Caption = 'Difference';
            ToolTip = 'Specifies the value of the Difference field.';
        }
        field(37; "First Advice No."; Code[20])
        {
            Caption = 'First Advice No.';
            TableRelation = "BET FN Advice Header";
            ToolTip = 'Specifies the value of the First Advice No. field.';
        }
        field(38; "No Of. Advice No"; Integer)
        {
            Caption = 'No Of. Advice No';
            ToolTip = 'Specifies the value of the No Of. Advice No field.';
        }
        field(50; "Purchase Status"; Enum "Purchase Document Status")
        {
            Caption = 'Purchase Status';
            Editable = false;
            ToolTip = 'Specifies the value of the Purchase Status field.', Comment = '%';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Order No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header";
        BETFNCurrPlanPurchWithdrEnt: Record "BET FN CurrPlanPurchWithdr Ent";
        StatusIsNotOpenErr: Label 'The status must be "Open" for record %1.', Comment = '%1 = Document No.';
    begin
        BETFNCurrencyPlanHeader.Get("Document No.");
        if BETFNCurrencyPlanHeader.Status <> BETFNCurrencyPlanHeader.Status::Open then
            Error(StatusIsNotOpenErr, BETFNCurrencyPlanHeader."Document No.");
        BETFNCurrPlanPurchWithdrEnt.Reset();
        BETFNCurrPlanPurchWithdrEnt.SetRange("Currency Plan No.", "Document No.");
        BETFNCurrPlanPurchWithdrEnt.SetRange("Currency Plan Line No.", "Line No.");
        if not BETFNCurrPlanPurchWithdrEnt.IsEmpty() then
            BETFNCurrPlanPurchWithdrEnt.DeleteAll(true);
    end;

    trigger OnInsert()
    var
        BETFNCurrencyPlanHeader: Record "BET FN Currency Plan Header";
        FieldIsEmptyErr: Label 'Field %1 in data record %2 cannot be empty.', Comment = '%1 = Fieldname, %2 = Document No.';
    begin
        BETFNCurrencyPlanHeader.Get("Document No.");
        if BETFNCurrencyPlanHeader."Vendor No." = '' then
            Error(FieldIsEmptyErr, BETFNCurrencyPlanHeader.FieldCaption("Vendor No."), BETFNCurrencyPlanHeader."Document No.");
        if BETFNCurrencyPlanHeader."Bank Account" = '' then
            Error(FieldIsEmptyErr, BETFNCurrencyPlanHeader.FieldCaption("Bank Account"), BETFNCurrencyPlanHeader."Document No.");

        "Vendor No." := BETFNCurrencyPlanHeader."Vendor No.";
        "Bank Account" := BETFNCurrencyPlanHeader."Bank Account";
    end;
}

