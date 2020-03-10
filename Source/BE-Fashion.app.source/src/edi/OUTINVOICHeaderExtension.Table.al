table 5079497 "OUT INVOIC Header Extension"
{
    // BEDAV SK 26.03.12 BTEINV V.15, Zusätzl. Kopfsatz,
    //                   wegen Größenlimit ausgelagert aus IN INVOIC Header
    // HB LW 28.01.2014 Upgrade R2 gemerget

    Caption = 'OUT INVOIC Header Extension';

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            TableRelation = "IN INVOIC Header"."No.";
        }
        field(6; "Source Type"; Option)
        {
            Caption = 'Source Type';
            Editable = false;
            OptionCaption = 'Sales Invoice,Sales Credit Memo';
            OptionMembers = "Sales Invoice","Sales Credit Memo";
        }
        field(7; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            TableRelation = IF ("Source Type" = CONST("Sales Invoice")) "Sales Invoice Header"."No."
            ELSE
            IF ("Source Type" = CONST("Sales Credit Memo")) "Sales Cr.Memo Header"."No.";
        }
        field(8; "Source Subtype"; Option)
        {
            BlankZero = true;
            Caption = 'Source Subtype';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9";
        }
        field(2501; "Record Key"; Text[6])
        {
            Caption = 'Record Key 2_2';
            Description = '#INVKO2';
        }
        field(2502; "Invoicing Party Name 1"; Text[35])
        {
            Caption = 'Invoicing Party Name 1';
        }
        field(2503; "Invoicing Party Name 2"; Text[35])
        {
            Caption = 'Invoicing Party Name 2';
        }
        field(2504; "Invoicing Party Name 3"; Text[35])
        {
            Caption = 'Invoicing Party Name 3';
        }
        field(2505; "Invoicing Party Address"; Text[35])
        {
            Caption = 'Invoicing Party Address';
        }
        field(2506; "Invoicing Party Post Code"; Text[9])
        {
            Caption = 'Invoicing Party Post Code';
        }
        field(2507; "Invoicing Party City"; Text[35])
        {
            Caption = 'Invoicing Party City';
        }
        field(2508; "Invoicing Party Country Code"; Text[3])
        {
            Caption = 'Invoicing Party Country Code';
        }
        field(2509; "Invoice Recipient Name 1"; Text[35])
        {
            Caption = 'Invoice Recipient Name 1';
        }
        field(2510; "Invoice Recipient Name 2"; Text[35])
        {
            Caption = 'Invoice Recipient Name 2';
        }
        field(2511; "Invoice Recipient Name 3"; Text[35])
        {
            Caption = 'Invoice Recipient Name 3';
        }
        field(2512; "Invoice Recipient Address"; Text[35])
        {
            Caption = 'Invoice Recipient Address';
        }
        field(2513; "Invoice Recipient Post Code"; Text[9])
        {
            Caption = 'Invoice Recipient Post Code';
        }
        field(2514; "Invoice Recipient City"; Text[35])
        {
            Caption = 'Invoice Recipient City';
        }
        field(2515; "Invoice Recipient Country Code"; Text[3])
        {
            Caption = 'Invoice Recipient Country Code';
        }
        field(2516; "Accounting Period"; Text[17])
        {
            Caption = 'Accounting Period';
        }
        field(2517; "Regulation Method"; Text[3])
        {
            Caption = 'Regulation Method';
        }
        field(2518; "Performing Party Code"; Text[17])
        {
            Caption = 'Performing Party Code';
        }
        field(2519; "Charge Reduction Code"; Text[17])
        {
            Caption = 'Charge Reduction Code';
        }
        field(2520; "Charge Reduction Free Text"; Text[140])
        {
            Caption = 'Charge Reduction Free Text';
        }
        field(2521; "Sign Intra-Community Shipment"; Text[17])
        {
            Caption = 'Sign Intra-Community Shipment';
        }
        field(2522; "Sign Inventory Correction"; Text[17])
        {
            Caption = 'Sign Inventory Correction';
        }
        field(2523; "Delivery Receipt Date"; Text[8])
        {
            Caption = 'Delivery Receipt Date';
        }
        field(2524; "Delivery Report No."; Text[35])
        {
            Caption = 'Delivery Report No.';
        }
        field(2525; "Delivery Report Date"; Text[8])
        {
            Caption = 'Delivery Report Date';
        }
        field(2526; "Invoice List No."; Text[35])
        {
            Caption = 'Invoice List No.';
        }
        field(2527; "Invoice List Date"; Text[8])
        {
            Caption = 'Invoice List Date';
        }
        field(2528; "Contract No."; Text[35])
        {
            Caption = 'Contract No.';
        }
        field(2529; "Contract Date"; Text[8])
        {
            Caption = 'Contract Date';
        }
        field(2530; "Credit Memo Date"; Text[8])
        {
            Caption = 'Credit Memo Date';
        }
        field(2531; "Return Order No."; Text[35])
        {
            Caption = 'Return Order No.';
        }
        field(2532; "Return Order Date"; Text[8])
        {
            Caption = 'Return Order Date';
        }
        field(2533; "Referring Document No."; Text[35])
        {
            Caption = 'Referring Document No.';
        }
        field(2534; "Referring Document Date"; Text[8])
        {
            Caption = 'Referring Document Date';
        }
        field(2535; "Return Shipment No."; Text[35])
        {
            Caption = 'Return Shipment No.';
        }
        field(2536; "Return Shipment Date"; Text[8])
        {
            Caption = 'Return Shipment Date';
        }
        field(2537; "Vendor Customer No."; Text[35])
        {
            Caption = 'Vendor Customer No.';
        }
        field(2538; "Internal Customer No."; Text[35])
        {
            Caption = 'Customer Customer No.';
        }
        field(2539; "Vendor Invoice Recipient No."; Text[35])
        {
            Caption = 'Vendor Invoice Recipient No.';
        }
        field(2540; "Internal Invoice Recipient No."; Text[35])
        {
            Caption = 'Internal Invoice Recipient No.';
        }
        field(2541; "Consignee Name 1"; Text[35])
        {
            Caption = 'Consignee Name 1';
        }
        field(2542; "Consignee Name 2"; Text[35])
        {
            Caption = 'Consignee Name 2';
        }
        field(2543; "Consignee Name 3"; Text[35])
        {
            Caption = 'Consignee Name 3';
        }
        field(2544; "Consignee Address"; Text[35])
        {
            Caption = 'Consignee Address';
        }
        field(2545; "Consignee Post Code"; Text[9])
        {
            Caption = 'Consignee Post Code';
        }
        field(2546; "Consignee City"; Text[35])
        {
            Caption = 'Consignee City';
        }
        field(2547; "Consignee Country Code"; Text[3])
        {
            Caption = 'Consignee Country Code';
        }
        field(2548; "Ship-to Aux. ID"; Text[35])
        {
            Caption = 'Ship-to Aux. ID';
        }
        field(2549; "Vendor System Customer No."; Text[35])
        {
            Caption = 'Vendor System Customer No.';
        }
        field(2550; "Purchase Department"; Text[17])
        {
            Caption = 'Purchase Department';
        }
        field(2551; "Ship-to Contact"; Text[35])
        {
            Caption = 'Ship-to Contact';
        }
        field(2552; "GLN End Recipient"; Text[13])
        {
            Caption = 'GLN End Recipient';
        }
        field(2553; "End Recipient Name 1"; Text[35])
        {
            Caption = 'End Recipient Name 1';
        }
        field(2554; "End Recipient Name 2"; Text[35])
        {
            Caption = 'End Recipient Name 2';
        }
        field(2555; "End Recipient Name 3"; Text[35])
        {
            Caption = 'End Recipient Name 3';
        }
        field(2556; "End Recipient Address"; Text[35])
        {
            Caption = 'End Recipient Address';
        }
        field(2557; "End Recipient Post Code"; Text[35])
        {
            Caption = 'End Recipient Post Code';
        }
        field(2558; "End Recipient City"; Text[35])
        {
            Caption = 'End Recipient City';
        }
        field(2559; "End Recipient Country Code"; Text[3])
        {
            Caption = 'End Recipient Country Code';
        }
        field(2560; "End Recipient Aux. ID"; Text[35])
        {
            Caption = 'End Recipient Aux. ID';
        }
        field(2561; "Business Letter Details"; Text[70])
        {
            Caption = 'Business Letter Details';
        }
        field(2562; "Customer Vendor No."; Text[70])
        {
            Caption = 'Customer Vendor No.';
        }
        field(2563; "GLN Payment Recipient"; Text[13])
        {
            Caption = 'GLN Payment Recipient';
        }
        field(2564; "Payment Recipient Name 1"; Text[35])
        {
            Caption = 'Payment Recipient Name 1';
        }
        field(2565; "Payment Recipient Name 2"; Text[35])
        {
            Caption = 'Payment Recipient Name 2';
        }
        field(2566; "Payment Recipient Name 3"; Text[35])
        {
            Caption = 'Payment Recipient Name 3';
        }
        field(2567; "Payment Recipient Address"; Text[35])
        {
            Caption = 'Payment Recipient Address';
        }
        field(2568; "Payment Recipient Post Code"; Text[9])
        {
            Caption = 'Payment Recipient Post Code';
        }
        field(2569; "Payment Recipient City"; Text[35])
        {
            Caption = 'Payment Recipient City';
        }
        field(2570; "Payment Recipient Country Code"; Text[3])
        {
            Caption = 'Payment Recipient Country Code';
        }
        field(2571; "Payment Recipient Aux. ID"; Text[35])
        {
            Caption = 'Payment Recipient Aux. ID';
        }
        field(2572; "VAT ID Payment Recipient"; Text[20])
        {
            Caption = 'VAT ID Payment Recipient';
            Description = 'BEDAV BL 13.05.2016 Text14 -> Text20';
        }
        field(2573; "GLN Shipment Point"; Text[13])
        {
            Caption = 'GLN Shipment Point';
        }
        field(2574; "Base Amount Document Cond. 1"; Text[18])
        {
            Caption = 'Base Amount Document Cond. 1';
        }
        field(2575; "Base Amount Document Cond. 2"; Text[18])
        {
            Caption = 'Base Amount Document Cond. 2';
        }
        field(2576; "Base Amount Document Cond. 3"; Text[18])
        {
            Caption = 'Base Amount Document Cond. 3';
        }
        field(2577; "Free Text"; Text[250])
        {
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
        OUTINVOICHeader_LT: Record "OUT INVOIC Header";
    begin
        // Header Extension muß immer auf einen bestehenden Header verweisen!
        TestField("No.");
        OUTINVOICHeader_LT.Get("No.");
    end;
}

