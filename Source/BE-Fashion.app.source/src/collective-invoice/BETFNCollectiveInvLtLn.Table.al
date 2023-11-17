/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
table 5407838 "BET FN Collective Inv Lt Ln"
{
    // beterna MTH 08.10.18 Objekt erstellt aus bb

    Caption = 'Collective Invoice List Line';
    DrillDownPageId = "BET FN Collective Inv Lt Lns";
    LookupPageId = "BET FN Collective Inv Lt Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Collective Inv Lt Hdr";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Source Document Type"; Option)
        {
            Caption = 'Source Document Type';
            OptionCaption = ' ,Invoice,Credit Memo';
            OptionMembers = " ",Invoice,"Credit Memo";
        }
        field(4; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            TableRelation = if ("Source Document Type" = const(Invoice)) "Sales Invoice Header"
            else
            if ("Source Document Type" = const("Credit Memo")) "Sales Cr.Memo Header";
        }
        field(5; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        field(6; "Tax Amount"; Decimal)
        {
            Caption = 'VAT';
        }
        field(7; "Source Document Date"; Date)
        {
            Caption = 'Source Document Date';
        }
        field(8; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer."No.";
        }
        field(9; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer."No.";
        }
        field(10; "Amount Including VAT"; Decimal)
        {
            Caption = 'Amount Including VAT';
        }
        field(11; "Association No."; Code[20])
        {
            Caption = 'Association No.';
        }
        field(12; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Editable = false;
        }
        field(18; "Head Establishment No."; Code[20])
        {
            Caption = 'Head Establishment No.';
            TableRelation = Customer."No." where("BET FN Is Head Establishment" = const(true));
        }
        field(50; Canceled; Boolean)
        {
            Caption = 'Canceled';
        }
        field(100; "EDI Export Entry No."; Integer)
        {

            Caption = 'EDI Export Entry No.';
            TableRelation = "BET FN EDI Export Handler"."Entry No.";
        }
        field(101; "OUT INVOIC Created"; Boolean)
        {
            Caption = 'OUT INVOIC Created';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
            MaintainSiftIndex = false;
        }
        key(Key2; "Source Document No.", "Source Document Type")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestStatusOpen();

        TestField("OUT INVOIC Created", false);
    end;

    trigger OnInsert()
    begin
        TestStatusOpen();
    end;

    trigger OnModify()
    begin
        TestStatusOpen();
    end;

    local procedure TestStatusOpen()
    var
        CollectiveInvoiceListHeader_LT: Record "BET FN Collective Inv Lt Hdr";
    begin

        CollectiveInvoiceListHeader_LT.Get("Document No.");
        CollectiveInvoiceListHeader_LT.TestField(Status, CollectiveInvoiceListHeader_LT.Status::Open);
    end;
}

