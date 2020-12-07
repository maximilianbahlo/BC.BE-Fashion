/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407718 "BET FN IN SLSRPT Line Archive"
{
    // BEDAV BL 01.02.2017 : div. Felder archivieren
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete Trigger

    Caption = 'IN SLSRPT Line Archive';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN SLSRPT Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(4; "Error Text"; Text[250])
        {

            CalcFormula = Lookup("BET FN EDI Error Codes  Arch"."Error Description" WHERE("Source Type" = CONST(5079461),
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
            DataClassification = CustomerContent;
            Caption = 'Sales Period Beginning (int.)';
        }
        field(102; "Sales Period End (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period End (internal)';
        }
        field(103; "Sales Quantity (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Quantity (internal)';
            DecimalPlaces = 0 : 5;
        }
        field(104; "Realized Sales Price (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Sales Price (int.)';
        }
        field(105; "Original Sales Price (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Sales Price (int.)';
        }
        field(106; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            TableRelation = Customer;
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#ORTSLS';
        }
        field(1002; "GLN Point of Sale"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Point of Sale';
        }
        field(1003; "Sales Period Beginning"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period Beginning';
        }
        field(1004; "Sales Period End"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Period End';
        }
        field(1005; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1006; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN';
        }
        field(1007; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1008; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1009; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1010; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1011; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1012; "Sales Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Quantity';
        }
        field(1013; "Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
        field(1014; "Realized Sales Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Sales Price';
        }
        field(1015; "Original Sales Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Original Sales Price';
        }
        field(1016; "Sales Slip No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Slip No.';
        }
        field(1017; "Time (Sales Slip)"; Text[4])
        {
            DataClassification = CustomerContent;
            Caption = 'Time (Sales Slip)';
        }
        field(1018; "Customer No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
        }
        field(1019; "Reduction Type"; Text[2])
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Type';
        }
        field(10001; "Time Archived"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Archived';
        }
        field(10002; "Date Archived"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Archived';
        }
        field(10003; "Archived By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
        }
        field(10004; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Archived';
        }
        field(5407701; "Ignore Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Line';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407702; "Item No. (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Item;
        }
        field(5407703; "Variant Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No. (internal)"));
        }
        field(5407704; "SLSRPT Price Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Price Type';
            Description = 'BEDAV BL 01.02.2017';
            OptionCaption = ' ,Customer Price Group,Calculation,Invoice Discount';
            OptionMembers = " ","Customer Price Group",Calculation;
        }
        field(5407705; "SLSRPT Price Calculation %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'SLSRPT Price Calculation %';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            MaxValue = 100;
            MinValue = 0;
        }
        field(5407706; "Realized Sales Price incl. VAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Sales Price incl. VAT';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407707; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = GetCurrencyCode();
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price (internal)';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407708; "Line Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = GetCurrencyCode();
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Line Amount (internal)';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407709; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407710; "Destination Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Document Type';
            Description = 'BEDAV BL 01.02.2017';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        }
        field(5407711; "Destination Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Document No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Destination Document Type"));
        }
        field(5407712; "Document Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Date';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407713; "Destination Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Destination Document Line No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "Sales Line"."Line No." WHERE("Document Type" = FIELD("Destination Document Type"),
                                                           "Document No." = FIELD("Destination Document No."));
        }
        field(5407714; "Real. Gross Sales Price (int.)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = GetCurrencyCode();
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Realized Gross Sales Price (int.)';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407715; "Real. Gross Sales Price VAT %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Real. Gross Sales Price VAT %';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 01.02.2017';
            MaxValue = 100;
            MinValue = 0;
        }
        field(5407716; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Customer;
        }
        field(5407717; "Bill-to Address Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Address Code';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407718; "Invoice Disc. Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice Disc. Code';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(5407719; "No Unit Price"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Unit Price';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(54077020; "Origin EAN"; Text[13])
        {
            DataClassification = CustomerContent;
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
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN SLSRPT Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;

    var
        INSLSRPTHeader_GT: Record "BET FN IN SLSRPT Header";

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

