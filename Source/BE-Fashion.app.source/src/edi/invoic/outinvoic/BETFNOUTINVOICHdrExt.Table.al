/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079497 "BET FN OUT INVOIC Hdr Ext"
{
    // BEDAV SK 26.03.12 BTEINV V.15, Zusätzl. Kopfsatz,
    //                   wegen Größenlimit ausgelagert aus IN INVOIC Header
    // HB LW 28.01.2014 Upgrade R2 gemerget

    Caption = 'OUT INVOIC Header Extension';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
            TableRelation = "BET FN IN INVOIC Header"."No.";
        }
        field(6; "Source Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            OptionCaption = 'Sales Invoice,Sales Credit Memo';
            OptionMembers = "Sales Invoice","Sales Credit Memo";
        }
        field(7; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            TableRelation = if ("Source Type" = CONST("Sales Invoice")) "Sales Invoice Header"."No."
            else
            if ("Source Type" = CONST("Sales Credit Memo")) "Sales Cr.Memo Header"."No.";
        }
        field(8; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subtype';
        }
        field(2501; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 2_2';
            Description = '#INVKO2';
        }
        field(2502; "Invoicing Party Name 1"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoicing Party Name 1';
        }
        field(2503; "Invoicing Party Name 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoicing Party Name 2';
        }
        field(2504; "Invoicing Party Name 3"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoicing Party Name 3';
        }
        field(2505; "Invoicing Party Address"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoicing Party Address';
        }
        field(2506; "Invoicing Party Post Code"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoicing Party Post Code';
        }
        field(2507; "Invoicing Party City"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoicing Party City';
        }
        field(2508; "Invoicing Party Country Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoicing Party Country Code';
        }
        field(2509; "Invoice Recipient Name 1"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Recipient Name 1';
        }
        field(2510; "Invoice Recipient Name 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Recipient Name 2';
        }
        field(2511; "Invoice Recipient Name 3"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Recipient Name 3';
        }
        field(2512; "Invoice Recipient Address"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Recipient Address';
        }
        field(2513; "Invoice Recipient Post Code"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Recipient Post Code';
        }
        field(2514; "Invoice Recipient City"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Recipient City';
        }
        field(2515; "Invoice Recipient Country Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Recipient Country Code';
        }
        field(2516; "Accounting Period"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Accounting Period';
        }
        field(2517; "Regulation Method"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Regulation Method';
        }
        field(2518; "Performing Party Code"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Performing Party Code';
        }
        field(2519; "Charge Reduction Code"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Reduction Code';
        }
        field(2520; "Charge Reduction Free Text"; Text[140])
        {
            DataClassification = CustomerContent;
            Caption = 'Charge Reduction Free Text';
        }
        field(2521; "Sign Intra-Community Shipment"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Sign Intra-Community Shipment';
        }
        field(2522; "Sign Inventory Correction"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Sign Inventory Correction';
        }
        field(2523; "Delivery Receipt Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Receipt Date';
        }
        field(2524; "Delivery Report No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Report No.';
        }
        field(2525; "Delivery Report Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Report Date';
        }
        field(2526; "Invoice List No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice List No.';
        }
        field(2527; "Invoice List Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice List Date';
        }
        field(2528; "Contract No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Contract No.';
        }
        field(2529; "Contract Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Contract Date';
        }
        field(2530; "Credit Memo Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Credit Memo Date';
        }
        field(2531; "Return Order No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Order No.';
        }
        field(2532; "Return Order Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Order Date';
        }
        field(2533; "Referring Document No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Referring Document No.';
        }
        field(2534; "Referring Document Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Referring Document Date';
        }
        field(2535; "Return Shipment No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Shipment No.';
        }
        field(2536; "Return Shipment Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Shipment Date';
        }
        field(2537; "Vendor Customer No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Customer No.';
        }
        field(2538; "Internal Customer No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Customer No.';
        }
        field(2539; "Vendor Invoice Recipient No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice Recipient No.';
        }
        field(2540; "Internal Invoice Recipient No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Internal Invoice Recipient No.';
        }
        field(2541; "Consignee Name 1"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Name 1';
        }
        field(2542; "Consignee Name 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Name 2';
        }
        field(2543; "Consignee Name 3"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Name 3';
        }
        field(2544; "Consignee Address"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Address';
        }
        field(2545; "Consignee Post Code"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Post Code';
        }
        field(2546; "Consignee City"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee City';
        }
        field(2547; "Consignee Country Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Consignee Country Code';
        }
        field(2548; "Ship-to Aux. ID"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Aux. ID';
        }
        field(2549; "Vendor System Customer No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor System Customer No.';
        }
        field(2550; "Purchase Department"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Department';
        }
        field(2551; "Ship-to Contact"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Contact';
        }
        field(2552; "GLN End Recipient"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN End Recipient';
        }
        field(2553; "End Recipient Name 1"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient Name 1';
        }
        field(2554; "End Recipient Name 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient Name 2';
        }
        field(2555; "End Recipient Name 3"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient Name 3';
        }
        field(2556; "End Recipient Address"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient Address';
        }
        field(2557; "End Recipient Post Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient Post Code';
        }
        field(2558; "End Recipient City"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient City';
        }
        field(2559; "End Recipient Country Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient Country Code';
        }
        field(2560; "End Recipient Aux. ID"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'End Recipient Aux. ID';
        }
        field(2561; "Business Letter Details"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Business Letter Details';
        }
        field(2562; "Customer Vendor No."; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Vendor No.';
        }
        field(2563; "GLN Payment Recipient"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Payment Recipient';
        }
        field(2564; "Payment Recipient Name 1"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient Name 1';
        }
        field(2565; "Payment Recipient Name 2"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient Name 2';
        }
        field(2566; "Payment Recipient Name 3"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient Name 3';
        }
        field(2567; "Payment Recipient Address"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient Address';
        }
        field(2568; "Payment Recipient Post Code"; Text[9])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient Post Code';
        }
        field(2569; "Payment Recipient City"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient City';
        }
        field(2570; "Payment Recipient Country Code"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient Country Code';
        }
        field(2571; "Payment Recipient Aux. ID"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Recipient Aux. ID';
        }
        field(2572; "VAT ID Payment Recipient"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT ID Payment Recipient';
            Description = 'BEDAV BL 13.05.2016 Text14 -> Text20';
        }
        field(2573; "GLN Shipment Point"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Shipment Point';
        }
        field(2574; "Base Amount Document Cond. 1"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Base Amount Document Cond. 1';
        }
        field(2575; "Base Amount Document Cond. 2"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Base Amount Document Cond. 2';
        }
        field(2576; "Base Amount Document Cond. 3"; Text[18])
        {
            DataClassification = CustomerContent;
            Caption = 'Base Amount Document Cond. 3';
        }
        field(2577; "Free Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Free Text';
            Description = 'eigentlich 350';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
    begin
        // Header Extension muß immer auf einen bestehenden Header verweisen!
        TestField("No.");
        OUTINVOICHeader_LT.Get("No.");
    end;
}