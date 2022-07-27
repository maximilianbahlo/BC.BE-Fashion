/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407723 "BET FN IN ORDERS Line Archive"
{
    // BEDAV BL 05.04.2016 : "Error Text" auf FlowField und Text 80 -> 250 geändert
    // BEDAV BL 18.04.2016 : neue Felder 104 - 107
    // BEDAV BL 06.05.2016 : neue Felder 108 + 109
    // beterna BL 16.03.2017 : Feld "Error Text" - CalcFormula angepasst, statt: "EDI Error Codes Assigned" -> "EDI Error Codes Ass. Archive" (#890)
    //                         OnDelete

    Caption = 'IN ORDERS Line Archive';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN IN ORDERS Header"."No.";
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

            CalcFormula = Lookup("BET FN EDI Error Codes  Arch"."Error Description" WHERE("Source Type" = CONST(5079457),
                                                                                           "Source No." = FIELD("Document No."),
                                                                                           "Source Line No." = FIELD("Line No."),
                                                                                           "Version No." = FIELD("Version No.")));
            Caption = 'Error Text';
            Description = 'BEDAV BL 05.04.2016 80 -> 250, FlowField, beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(101; "Order Quantity (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity (internal)';
            DecimalPlaces = 0 : 5;
        }
        field(102; "Net Price (internal)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            Caption = 'Net Price (internal)';
        }
        field(103; "Available Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Available Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(104; "Item No. (internal)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. (internal)';
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
            TableRelation = Item;
        }
        field(105; "Variant Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No. (internal)"));
        }
        field(106; "Delivery Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'elivery Date (internal)';
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
        }
        field(107; "Not Available Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Not Available Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
        }
        field(108; "Origin EAN"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'Origin EAN';
            Description = 'BEDAV BL 06.05.2016 (aus Huber)';
        }
        field(109; "Ignore Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Line';
            Description = 'BEDAV BL 06.05.2016 (aus Huber)';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#POSORD';
        }
        field(1002; "Position No."; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Position No.';
        }
        field(1003; "Flag Main-/Sub Item"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Flag Main-/Sub Item';
        }
        field(1004; EAN; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
        }
        field(1005; "Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item No.';
        }
        field(1006; "Customer Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Item No.';
        }
        field(1007; Size; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
        }
        field(1008; Colour; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
        }
        field(1009; "Colour Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(1010; "Item Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
        }
        field(1011; "Order Quantity"; Text[15])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Quantity';
        }
        field(1012; "Unit of Measure"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit of Measure';
        }
        field(1013; "Net Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Net Price';
        }
        field(1014; "Suggested Retail Price"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
        }
        field(1015; "Form-/Model Code"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Page-/Model Code';
        }
        field(1016; "Form-/Model Description"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Page-/Model Description';
        }
        field(1017; "Number of Packages"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Number of Packages';
        }
        field(1018; "Packing Type"; Text[7])
        {
            DataClassification = CustomerContent;
            Caption = 'Packing Type';
        }
        field(1019; "Stock No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Stock No.';
        }
        field(1020; "GLN Branch"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Branch';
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
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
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
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN Orders Line", "Document No.", "Line No."); //beterna BL 16.03.2017
    end;
}