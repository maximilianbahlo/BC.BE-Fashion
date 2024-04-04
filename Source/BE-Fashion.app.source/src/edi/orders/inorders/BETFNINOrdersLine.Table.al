/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079457 "BET FN IN Orders Line"
{
    // BEDAV BL 05.04.2016 : "Error Text" auf FlowField und Text 80 -> 250 geändert
    // BEDAV BL 08.04.2016 : OnDelete -> Archivieren und Löschen der Error COdes
    // BEDAV BL 11.04.2016 : neue Felder 104 - 107 (aus Huber übernommen)
    // BEDAV BL 06.05.2016 : neue Felder 108 + 109

    Caption = 'IN ORDERS Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN IN ORDERS Header"."No.";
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

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source Type" = const(5079457),
                                                                                       "Source No." = field("Document No."),
                                                                                       "Source Line No." = field("Line No.")));
            Caption = 'Error Text';
            Description = 'BEDAV BL 05.04.2016 80 -> 250, FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
        }
        field(101; "Order Quantity (internal)"; Decimal)
        {
            Caption = 'Order Quantity (internal)';
            DecimalPlaces = 0 : 5;
        }
        field(102; "Net Price (internal)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Net Price (internal)';
        }
        field(103; "Available Quantity"; Decimal)
        {
            Caption = 'Available Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(104; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            Description = 'BEDAV BL 11.04.2016 (aus Huber)';
            TableRelation = Item;
        }
        field(105; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV BL 11.04.2016 (aus Huber)';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
        }
        field(106; "Delivery Date (internal)"; Date)
        {
            Caption = 'Delivery Date (internal)';
            Description = 'BEDAV BL 11.04.2016 (aus Huber)';
        }
        field(107; "Not Available Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Not Available Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 11.04.2016 (aus Huber)';
        }
        field(108; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'BEDAV BL 06.05.2016 (aus Huber)';
        }
        field(109; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'BEDAV BL 06.05.2016 (aus Huber)';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#POSORD';
        }
        field(1002; "Position No."; Text[6])
        {
            Caption = 'Position No.';
        }
        field(1003; "Flag Main-/Sub Item"; Text[3])
        {
            Caption = 'Flag Main-/Sub Item';
        }
        field(1004; EAN; Text[13])
        {
            Caption = 'EAN Code';
        }
        field(1005; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
        }
        field(1006; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
        }
        field(1007; Size; Text[35])
        {
            Caption = 'Size';
        }
        field(1008; Colour; Text[35])
        {
            Caption = 'Colour Code';
        }
        field(1009; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
        }
        field(1010; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
        }
        field(1011; "Order Quantity"; Text[15])
        {
            Caption = 'Order Quantity';
        }
        field(1012; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
        }
        field(1013; "Net Price"; Text[17])
        {
            Caption = 'Net Price';
        }
        field(1014; "Suggested Retail Price"; Text[17])
        {
            Caption = 'Suggested Retail Price';
        }
        field(1015; "Form-/Model Code"; Text[35])
        {
            Caption = 'Form-/Model Code';
        }
        field(1016; "Form-/Model Description"; Text[35])
        {
            Caption = 'Form-/Model Description';
        }
        field(1017; "Number of Packages"; Text[8])
        {
            Caption = 'Number of Packages';
        }
        field(1018; "Packing Type"; Text[7])
        {
            Caption = 'Packing Type';
        }
        field(1019; "Stock No."; Text[35])
        {
            Caption = 'Stock No.';
        }
        field(1020; "GLN Branch"; Text[13])
        {
            Caption = 'GLN Branch';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
            Description = 'BEDAV BL 06.05.2016';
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
        RecRef_LTR: RecordRef;
    begin
        //BEDAV BL 08.04.2016
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN Orders Line", "Document No.", "Line No.");
    end;
}