table 5407718 "IN SLSRPT Line Archive"
{
    // BEDAV BL 01.02.2017 : div. Felder archivieren
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete Trigger

    Caption = 'IN SLSRPT Line Archive';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "IN SLSRPT Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
        }
        field(4; "Error Text"; Text[250])
        {
            CalcFormula = Lookup ("EDI Error Codes Ass. Archive"."Error Description" WHERE("Source Type" = CONST(5079461),
                                                                                           "Source No." = FIELD("Document No."),
                                                                                           "Source Line No." = FIELD("Line No."),
                                                                                           "Version No." = FIELD("Version No.")));
            Caption = 'Error Text';
            Description = '80 -> 250 BEDAV OL CZ 08.09.14 FlowField, beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Sales Period Beginning (int.)"; Date)
        {
            Caption = 'Sales Period Beginning (int.)';
        }
        field(102; "Sales Period End (internal)"; Date)
        {
            Caption = 'Sales Period End (internal)';
        }
        field(103; "Sales Quantity (internal)"; Decimal)
        {
            Caption = 'Sales Quantity (internal)';
            DecimalPlaces = 0 : 5;
        }
        field(104; "Realized Sales Price (int.)"; Decimal)
        {
            Caption = 'Realized Sales Price (int.)';
        }
        field(105; "Original Sales Price (int.)"; Decimal)
        {
            Caption = 'Original Sales Price (int.)';
        }
        field(106; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#ORTSLS';
        }
        field(1002; "GLN Point of Sale"; Text[13])
        {
            Caption = 'GLN Point of Sale';
        }
        field(1003; "Sales Period Beginning"; Text[8])
        {
            Caption = 'Sales Period Beginning';
        }
        field(1004; "Sales Period End"; Text[8])
        {
            Caption = 'Sales Period End';
        }
        field(1005; "Position No."; Text[6])
        {
            Caption = 'Position No.';
        }
        field(1006; EAN; Text[13])
        {
            Caption = 'EAN';
        }
        field(1007; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
        }
        field(1008; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
        }
        field(1009; Size; Text[35])
        {
            Caption = 'Size';
        }
        field(1010; Colour; Text[35])
        {
            Caption = 'Colour Code';
        }
        field(1011; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
        }
        field(1012; "Sales Quantity"; Text[15])
        {
            Caption = 'Sales Quantity';
        }
        field(1013; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
        }
        field(1014; "Realized Sales Price"; Text[17])
        {
            Caption = 'Realized Sales Price';
        }
        field(1015; "Original Sales Price"; Text[17])
        {
            Caption = 'Original Sales Price';
        }
        field(1016; "Sales Slip No."; Text[35])
        {
            Caption = 'Sales Slip No.';
        }
        field(1017; "Time (Sales Slip)"; Text[4])
        {
            Caption = 'Time (Sales Slip)';
        }
        field(1018; "Customer No."; Text[35])
        {
            Caption = 'Customer No.';
        }
        field(1019; "Reduction Type"; Text[2])
        {
            Caption = 'Reduction Type';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
        }
        field(5407701; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407702; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Item;
        }
        field(5407703; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No. (internal)"));
        }
        field(5407704; "SLSRPT Price Type"; Option)
        {
            Caption = 'SLSRPT Price Type';
            Description = 'BEDAV BL 01.02.2017';
            OptionCaption = ' ,Customer Price Group,Calculation,Invoice Discount';
            OptionMembers = " ","Customer Price Group",Calculation;
        }
        field(5407705; "SLSRPT Price Calculation %"; Decimal)
        {
            BlankZero = true;
            Caption = 'SLSRPT Price Calculation %';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            MaxValue = 100;
            MinValue = 0;
        }
        field(5407706; "Realized Sales Price incl. VAT"; Boolean)
        {
            Caption = 'Realized Sales Price incl. VAT';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407707; "Unit Price"; Decimal)
        {
            AutoFormatExpression = GetCurrencyCode();
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price (internal)';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407708; "Line Amount"; Decimal)
        {
            AutoFormatExpression = GetCurrencyCode();
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Line Amount (internal)';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407709; "Document created"; Boolean)
        {
            Caption = 'Document created';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407710; "Destination Document Type"; Option)
        {
            Caption = 'Destination Document Type';
            Description = 'BEDAV BL 01.02.2017';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(5407711; "Destination Document No."; Code[20])
        {
            Caption = 'Destination Document No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Destination Document Type"));
        }
        field(5407712; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407713; "Destination Document Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Destination Document Line No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "Sales Line"."Line No." WHERE("Document Type" = FIELD("Destination Document Type"),
                                                           "Document No." = FIELD("Destination Document No."));
        }
        field(5407714; "Real. Gross Sales Price (int.)"; Decimal)
        {
            AutoFormatExpression = GetCurrencyCode();
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Realized Gross Sales Price (int.)';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407715; "Real. Gross Sales Price VAT %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Real. Gross Sales Price VAT %';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            MaxValue = 100;
            MinValue = 0;
        }
        field(5407716; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Customer;
        }
        field(5407717; "Bill-to Address Code"; Code[10])
        {
            Caption = 'Bill-to Address Code';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407718; "Invoice Disc. Code"; Code[20])
        {
            Caption = 'Invoice Disc. Code';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407719; "No Unit Price"; Boolean)
        {
            Caption = 'No Unit Price';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(54077020; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'BEDAV BL 01.02.2017';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.", "Version No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "EDI Mgt.";
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"IN SLSRPT Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;

    var
        INSLSRPTHeader_GT: Record "IN SLSRPT Header";

    [Scope('OnPrem')]
    procedure GetCurrencyCode(): Code[10]
    begin
        if "Document No." = INSLSRPTHeader_GT."No." then
            exit(INSLSRPTHeader_GT."Currency Code (internal)");
        if INSLSRPTHeader_GT.Get("Document No.") then
            exit(INSLSRPTHeader_GT."Currency Code (internal)");
        exit('');
    end;
}

