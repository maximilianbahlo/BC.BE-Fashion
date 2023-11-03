/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407719 "BET FN IN INVRPT Header Arch"
{
    // BEDAV BL 01.02.2017 : div. Felder eingefügt
    // 
    // BEDAV FL 09.02.17 - Zeilen löschen im Delete Trigger
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN INVRPT Header';
    DrillDownPageID = "BET FN IN INVRPT Archive List";
    LookupPageID = "BET FN IN INVRPT Archive List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Editable = false;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
        }
        field(5; "Error Text"; Text[250])
        {

            CalcFormula = lookup("BET FN EDI Error Codes  Arch"."Error Description" where("Source Type" = const(5079465),
                                                                                           "Source No." = field("No."),
                                                                                           "Source Line No." = const(0),
                                                                                           "Version No." = field("Version No.")));
            Caption = 'Error Text';
            Description = 'beterna BL 16.03.2017 CalcFormula ang.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Document created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Document created';
        }
        field(9; "Document Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Date';
        }
        field(10; "Import Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Date';
        }
        field(13; "File Name"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'File Name';
        }
        field(14; "Document Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Creation Time';
        }
        field(15; "Import Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Time';
        }
        field(16; "Event No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
        }
        field(19; "Inventory Calculated"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Calculated';
        }
        field(20; "Item Jnl. Templ."; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Jnl. Templ.';
        }
        field(21; "Item Jnl. Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Jnl. Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Item Jnl. Templ."));
        }
        field(100; "Document Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date (internal)';
        }
        field(101; "Inventory Report Date (int.)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Report Date (int.)';
        }
        field(102; "Location Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code (internal)';
            Description = 'BEDAV OL CZ 22.10.14 Caption geändert';
            TableRelation = Location.Code;
        }
        field(103; "Transfer-From Loc. Code (int.)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-From Loc. Code (int.)';
            TableRelation = Location.Code;
        }
        field(104; "Transfer-To Loc. Code (int.)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-To Loc. Code (int.)';
            TableRelation = Location.Code;
        }
        field(105; "Transfer Date (internal)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Date (internal)';
        }
        field(106; "Sell-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Customer;
        }
        field(107; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Customer;
        }
        field(109; "Currency Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Currency;
        }
        field(110; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "BET FN EDI Partner";
        }
        field(111; "Process Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Inventory';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(112; "Process Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Transfer';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(113; "Process Transit Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Transit Transfer';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(114; "Process Inventory Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Inventory Correction';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(115; "Process Returned Quantity"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Returned Quantity';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(116; "Process Inventory Withdraw"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Inventory Withdraw';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(118; "Post INVRPT Correction as Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Correction as Sale';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(119; "Transit Location Code Branch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Location Code Branch';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(120; "Transit Location Code Central"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Location Central Warehouse';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(121; "Post INVRPT Returned Qty Imm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Returned Qty Immediately';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(122; "Post INVRPT Inventory Imm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Phys. Inventory Immediately';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(123; "Allow Lines without Phys. Inv"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Lines without Phys. Inventory';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(124; "Return Order Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Order Mandatory for Customer Returns';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(125; "Return Order for Invt. Withdr."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Return Order for neg. Inventory Withdraw';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(126; "Multiple INVRPTs allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Multiple INVRPTs allowed';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(127; "Invoice No. is SLSRPT No."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice No. is INVRPT / SLSRPT No.';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(128; "New Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'New Posting Date';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
        }
        field(1002; "Message Name"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Name';
        }
        field(1003; "Message Version"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Version';
        }
        field(1004; "Message Release"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Release';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Receiver';
        }
        field(1006; "ID Sender"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'ID Sender';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key 2';
        }
        field(2002; "Inventory Report No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Report No.';
        }
        field(2003; "Document Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(2004; "Inventory Report Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Report Date';
        }
        field(2005; "Start Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(2006; "End Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';
        }
        field(2007; "GLN Seller"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Seller';
        }
        field(2008; "GLN Supplier"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Supplier';
        }
        field(2009; "GLN Reporter"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'ILN Reporter';
        }
        field(2010; "Purchasing Department"; Text[17])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Department';
        }
        field(2011; "GLN Location"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Location';
        }
        field(2012; "Report Document Type"; Text[3])
        {
            DataClassification = CustomerContent;
            Caption = 'Report Document Type';
        }
        field(2013; "GLN Sender Location"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Sender Location';
        }
        field(2014; "GLN Receiver Location"; Text[13])
        {
            DataClassification = CustomerContent;
            Caption = 'GLN Receiver Location';
        }
        field(2015; "Transfer Date"; Text[8])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Date';
        }
        field(2016; "Department of Branch Inv. Rep."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Department of Branch Inv. Rep.';
        }
        field(2017; "Department of Receiving Branch"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Department of Receiving Branch';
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
    }

    keys
    {
        key(Key1; "No.", "Version No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ININVRPTLineArchive_LT: Record "BET FN IN INVRPT Line Archive";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV FL 09.02.17...
        ININVRPTLineArchive_LT.Reset();
        ININVRPTLineArchive_LT.SetRange("Document No.", "No.");
        ININVRPTLineArchive_LT.SetRange("Version No.", "Version No.");
        if not ININVRPTLineArchive_LT.IsEmpty() then
            ININVRPTLineArchive_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVRPT Header", "No.", 0);
        // ...BEDAV FL 09.02.17
    end;
}