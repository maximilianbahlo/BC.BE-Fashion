namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Sales.Customer;
table 5232593 "Dispo NOS Customer"
{
    DataClassification = CustomerContent;
    Caption = 'Dispo NOS Customer';
    LookupPageId = "Dispo NOS Customer";
    DrillDownPageId = "Dispo NOS Customer";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            ToolTip = 'Specifies the number of the related Dispo NOS document.';
            TableRelation = "Dispo NOS Header";
            NotBlank = true;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number of the customer entry.';
            NotBlank = true;
        }
        field(3; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            ToolTip = 'Specifies the number of the customer for the NOS planning.';
            TableRelation = Customer where("BET FN Is Head Establishment" = const(true));
            NotBlank = true;

            trigger OnValidate()
            var
                DispoNOSCustomer: Record "Dispo NOS Customer";
            begin
                if "Customer No." <> xRec."Customer No." then begin
                    // Prüfen ob neuer Kunde bereits existiert
                    DispoNOSCustomer.SetRange("Document No.", "Document No.");
                    DispoNOSCustomer.SetRange("Customer No.", "Customer No.");
                    if not DispoNOSCustomer.IsEmpty() then
                        Error(CustAlrExistsLbl, "Customer No.", "Document No.");
                end;
            end;
        }
        field(4; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether the customer is active in the NOS planning.';
            InitValue = true;
        }
        field(5; "Key Account for Disposition"; Boolean)
        {
            Caption = 'Key Account for Disposition';
            ToolTip = 'Specifies whether the customer is a key account for disposition purposes.';
        }
        field(6; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            ToolTip = 'Specifies the name of the customer.';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Document No.", "Line No.", "Customer No.")
        {
            Clustered = true;
        }
        key(Key2; Active, "Key Account for Disposition")
        {
            MaintainSiftIndex = false;
        }
    }

    var
        CustAlrExistsLbl: Label 'Customer %1 already exists in document %2.', Comment = '%1 Customer No., %2 Document No.';

    trigger OnInsert()
    var
        DispoNOSCustomer: Record "Dispo NOS Customer";
    begin
        if "Line No." = 0 then begin
            DispoNOSCustomer.Reset();
            DispoNOSCustomer.SetRange("Document No.", "Document No.");
            if DispoNOSCustomer.FindLast() then
                "Line No." := DispoNOSCustomer."Line No." + 10000
            else
                "Line No." := 10000;
        end;

        DispoNOSCustomer.SetRange("Document No.", "Document No.");
        DispoNOSCustomer.SetRange("Customer No.", "Customer No.");
        if not DispoNOSCustomer.IsEmpty() then
            Error(CustAlrExistsLbl, "Customer No.", "Document No.");
    end;

    trigger OnDelete()
    var
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", "Document No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::Customer);
        DispoNOSLine.SetRange("Customer No.", "Customer No.");
        DispoNOSLine.DeleteAll();
    end;
}
