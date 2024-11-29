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
    ObsoleteState = Pending;
    ObsoleteReason = '#30818 Pending removal - change in primary key.';
    ObsoleteTag = '23.5';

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
            ToolTip = 'Specifies if the document has an error.';
        }
        field(4; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079457),
                                                                                           "Source No." = field("Document No."),
                                                                                           "Source Line No." = field("Line No."),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = 'BEDAV BL 05.04.2016 80 -> 250, FlowField, beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Error Text.';
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
        }
        field(101; "Order Quantity (internal)"; Decimal)
        {
            Caption = 'Order Quantity (internal)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Order Quantity (internal).';
        }
        field(102; "Net Price (internal)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Net Price (internal)';
            ToolTip = 'Specifies the Net Price (internal).';
        }
        field(103; "Available Quantity"; Decimal)
        {
            Caption = 'Available Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Available Quantity.';
        }
        field(104; "Item No. (internal)"; Code[20])
        {
            Caption = 'Item No. (internal)';
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. (internal).';
        }
        field(105; "Variant Code (internal)"; Code[10])
        {
            Caption = 'Variant Code (internal)';
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No. (internal)"));
            ToolTip = 'Specifies the Variant Code (internal).';
        }
        field(106; "Delivery Date (internal)"; Date)
        {
            Caption = 'Delivery Date (internal)';
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
            ToolTip = 'Specifies the Delivery Date (internal).';
        }
        field(107; "Not Available Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Not Available Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'BEDAV BL 18.04.2016 (aus Huber)';
            ToolTip = 'Specifies the Not Available Quantity.';
        }
        field(108; "Origin EAN"; Text[13])
        {
            Caption = 'Origin EAN';
            Description = 'BEDAV BL 06.05.2016 (aus Huber)';
            ToolTip = 'Specifies the Origin EAN.';
        }
        field(109; "Ignore Line"; Boolean)
        {
            Caption = 'Ignore Line';
            Description = 'BEDAV BL 06.05.2016 (aus Huber)';
            ToolTip = 'Specifies if line is ignored.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#POSORD';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Position No."; Text[6])
        {
            Caption = 'Position No.';
            ToolTip = 'Specifies the Position No.';
        }
        field(1003; "Flag Main-/Sub Item"; Text[3])
        {
            Caption = 'Flag Main-/Sub Item';
            ToolTip = 'Specifies the Flag Main-/Sub Item.';
        }
        field(1004; EAN; Text[13])
        {
            Caption = 'EAN Code';
            ToolTip = 'Specifies the EAN.';
        }
        field(1005; "Vendor Item No."; Text[35])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(1006; "Customer Item No."; Text[35])
        {
            Caption = 'Customer Item No.';
            ToolTip = 'Specifies the Customer Item No.';
        }
        field(1007; Size; Text[35])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the Size.';
        }
        field(1008; Colour; Text[35])
        {
            Caption = 'Colour Code';
            ToolTip = 'Specifies the Colour.';
        }
        field(1009; "Colour Description"; Text[35])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(1010; "Item Description"; Text[70])
        {
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(1011; "Order Quantity"; Text[15])
        {
            Caption = 'Order Quantity';
            ToolTip = 'Specifies the Order Quantity.';
        }
        field(1012; "Unit of Measure"; Text[3])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the Unit of Measure.';
        }
        field(1013; "Net Price"; Text[17])
        {
            Caption = 'Net Price';
            ToolTip = 'Specifies the Net Price.';
        }
        field(1014; "Suggested Retail Price"; Text[17])
        {
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        field(1015; "Form-/Model Code"; Text[35])
        {
            Caption = 'Form-/Model Code';
            ToolTip = 'Specifies the Form-/Model Code.';
        }
        field(1016; "Form-/Model Description"; Text[35])
        {
            Caption = 'Form-/Model Description';
            ToolTip = 'Specifies the Form-/Model Description.';
        }
        field(1017; "Number of Packages"; Text[8])
        {
            Caption = 'Number of Packages';
            ToolTip = 'Specifies the Number of Packages.';
        }
        field(1018; "Packing Type"; Text[7])
        {
            Caption = 'Packing Type';
            ToolTip = 'Specifies the Packing Type.';
        }
        field(1019; "Stock No."; Text[35])
        {
            Caption = 'Stock No.';
            ToolTip = 'Specifies the Stock No.';
        }
        field(1020; "GLN Branch"; Text[13])
        {
            Caption = 'GLN Branch';
            ToolTip = 'Specifies the GLN Branch.';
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
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
        }
        field(10005; "Manual Archived"; Boolean)
        {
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