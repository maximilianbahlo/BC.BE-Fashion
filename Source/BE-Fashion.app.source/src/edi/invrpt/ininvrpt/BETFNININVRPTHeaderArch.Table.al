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
    DrillDownPageId = "BET FN IN INVRPT Archive List";
    LookupPageId = "BET FN IN INVRPT Archive List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            ToolTip = 'Specifies the No.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies if the document has an error.';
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
            ToolTip = 'Specifies the Error Text.';
        }
        field(6; "Document created"; Boolean)
        {
            Caption = 'Document created';
            ToolTip = 'Specifies if the Document has been created.';
        }
        field(9; "Document Creation Date"; Date)
        {
            Caption = 'Document Creation Date';
            ToolTip = 'Specifies the Document Creation Date.';
        }
        field(10; "Import Date"; Date)
        {
            Caption = 'Import Date';
            ToolTip = 'Specifies the Import Date.';
        }
        field(13; "File Name"; Text[2048])
        {
            Caption = 'File Name';
            ToolTip = 'Specifies the File Name.';
        }
        field(14; "Document Creation Time"; Time)
        {
            Caption = 'Document Creation Time';
            ToolTip = 'Specifies the Document Creation Time.';
        }
        field(15; "Import Time"; Time)
        {
            Caption = 'Import Time';
            ToolTip = 'Specifies the Import Time.';
        }
        field(16; "Event No."; Code[20])
        {
            Caption = 'Event No.';
            TableRelation = "BET FN EDI Event Journal"."Event No.";
            ToolTip = 'Specifies the Event No.';
        }
        field(19; "Inventory Calculated"; Boolean)
        {
            Caption = 'Inventory Calculated';
            ToolTip = 'Specifies the Inventory Calculated.';
        }
        field(20; "Item Jnl. Templ."; Code[10])
        {
            Caption = 'Item Jnl. Templ.';
            ToolTip = 'Specifies the Item Jnl. Templ.';
        }
        field(21; "Item Jnl. Name"; Code[10])
        {
            Caption = 'Item Jnl. Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Item Jnl. Templ."));
            ToolTip = 'Specifies the Item Jnl. Name.';
        }
        field(100; "Document Date (internal)"; Date)
        {
            Caption = 'Document Date (internal)';
            ToolTip = 'Specifies the Document Date (internal).';
        }
        field(101; "Inventory Report Date (int.)"; Date)
        {
            Caption = 'Inventory Report Date (int.)';
            ToolTip = 'Specifies the Inventory Report Date (internal).';
        }
        field(102; "Location Code (internal)"; Code[10])
        {
            Caption = 'Location Code (internal)';
            Description = 'BEDAV OL CZ 22.10.14 Caption geändert';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the Location Code (internal).';
        }
        field(103; "Transfer-From Loc. Code (int.)"; Code[10])
        {
            Caption = 'Transfer-From Loc. Code (int.)';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the Transfer-From Loc. Code (internal).';
        }
        field(104; "Transfer-To Loc. Code (int.)"; Code[10])
        {
            Caption = 'Transfer-To Loc. Code (int.)';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the Transfer-To Loc. Code (internal).';
        }
        field(105; "Transfer Date (internal)"; Date)
        {
            Caption = 'Transfer Date (internal)';
            ToolTip = 'Specifies the Transfer Date (internal).';
        }
        field(106; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(107; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(109; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (internal).';
        }
        field(110; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            Description = 'BEDAV BL 01.02.2017';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(111; "Process Inventory"; Boolean)
        {
            Caption = 'Process Inventory';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Process Inventory.';
        }
        field(112; "Process Transfer"; Boolean)
        {
            Caption = 'Process Transfer';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Process Transfer.';
        }
        field(113; "Process Transit Transfer"; Boolean)
        {
            Caption = 'Process Transit Transfer';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Process Transit Transfer.';
        }
        field(114; "Process Inventory Correction"; Boolean)
        {
            Caption = 'Process Inventory Correction';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Process Inventory Correction.';
        }
        field(115; "Process Returned Quantity"; Boolean)
        {
            Caption = 'Process Returned Quantity';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Process Returned Quantity.';
        }
        field(116; "Process Inventory Withdraw"; Boolean)
        {
            Caption = 'Process Inventory Withdraw';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Process Inventory Withdraw.';
        }
        field(118; "Post INVRPT Correction as Sale"; Boolean)
        {
            Caption = 'Post INVRPT Correction as Sale';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Post INVRPT Correction as Sale.';
        }
        field(119; "Transit Location Code Branch"; Code[10])
        {
            Caption = 'Transit Location Code Branch';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Transit Location Code Branch.';
        }
        field(120; "Transit Location Code Central"; Code[10])
        {
            Caption = 'Transit Location Central Warehouse';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Transit Location Code Central.';
        }
        field(121; "Post INVRPT Returned Qty Imm."; Boolean)
        {
            Caption = 'Post INVRPT Returned Qty Immediately';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Post INVRPT Returned Qty Imm.';
        }
        field(122; "Post INVRPT Inventory Imm."; Boolean)
        {
            Caption = 'Post INVRPT Phys. Inventory Immediately';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Post INVRPT Inventory Imm.';
        }
        field(123; "Allow Lines without Phys. Inv"; Boolean)
        {
            Caption = 'Allow Lines without Phys. Inventory';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Allow Lines without Phys. Inv.';
        }
        field(124; "Return Order Mandatory"; Boolean)
        {
            Caption = 'Return Order Mandatory for Customer Returns';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies if a return order is mandatory.';
        }
        field(125; "Return Order for Invt. Withdr."; Boolean)
        {
            Caption = 'Create Return Order for neg. Inventory Withdraw';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Return Order for Invt. Withdr.';
        }
        field(126; "Multiple INVRPTs allowed"; Boolean)
        {
            Caption = 'Multiple INVRPTs allowed';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the Multiple INVRPTs allowed.';
        }
        field(127; "Invoice No. is SLSRPT No."; Boolean)
        {
            Caption = 'Invoice No. is INVRPT / SLSRPT No.';
            Description = 'BEDAV BL 01.02.2017';
        }
        field(128; "New Posting Date"; Date)
        {
            Caption = 'New Posting Date';
            Description = 'BEDAV BL 01.02.2017';
            ToolTip = 'Specifies the New Posting Date.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            ToolTip = 'Specifies the Record Key.';
        }
        field(1002; "Message Name"; Text[6])
        {
            Caption = 'Message Name';
            ToolTip = 'Specifies the Message Name.';
        }
        field(1003; "Message Version"; Text[3])
        {
            Caption = 'Message Version';
            ToolTip = 'Specifies the Message Version.';
        }
        field(1004; "Message Release"; Text[3])
        {
            Caption = 'Message Release';
            ToolTip = 'Specifies the Message Release.';
        }
        field(1005; "ID Receiver"; Text[35])
        {
            Caption = 'ID Receiver';
            ToolTip = 'Specifies the Receiver ID.';
        }
        field(1006; "ID Sender"; Text[35])
        {
            Caption = 'ID Sender';
            ToolTip = 'Specifies the Sender ID.';
        }
        field(2001; "Record Key 2"; Text[6])
        {
            Caption = 'Record Key 2';
            ToolTip = 'Specifies the Record Key 2.';
        }
        field(2002; "Inventory Report No."; Text[35])
        {
            Caption = 'Inventory Report No.';
            ToolTip = 'Specifies the Inventory Report No.';
        }
        field(2003; "Document Date"; Text[8])
        {
            Caption = 'Document Date';
            ToolTip = 'Specifies the Document Date.';
        }
        field(2004; "Inventory Report Date"; Text[8])
        {
            Caption = 'Inventory Report Date';
            ToolTip = 'Specifies the Inventory Report Date.';
        }
        field(2005; "Start Date"; Text[8])
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
        }
        field(2006; "End Date"; Text[8])
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the End Date.';
        }
        field(2007; "GLN Seller"; Text[13])
        {
            Caption = 'GLN Seller';
            ToolTip = 'Specifies the GLN Seller.';
        }
        field(2008; "GLN Supplier"; Text[13])
        {
            Caption = 'GLN Supplier';
            ToolTip = 'Specifies the GLN Supplier.';
        }
        field(2009; "GLN Reporter"; Text[13])
        {
            Caption = 'ILN Reporter';
            ToolTip = 'Specifies the GLN Reporter.';
        }
        field(2010; "Purchasing Department"; Text[17])
        {
            Caption = 'Purchasing Department';
            ToolTip = 'Specifies the Purchasing Department.';
        }
        field(2011; "GLN Location"; Text[13])
        {
            Caption = 'GLN Location';
            ToolTip = 'Specifies the GLN Location.';
        }
        field(2012; "Report Document Type"; Text[3])
        {
            Caption = 'Report Document Type';
            ToolTip = 'Specifies the Report Document Type.';
        }
        field(2013; "GLN Sender Location"; Text[13])
        {
            Caption = 'GLN Sender Location';
            ToolTip = 'Specifies the GLN Sender Location.';
        }
        field(2014; "GLN Receiver Location"; Text[13])
        {
            Caption = 'GLN Receiver Location';
            ToolTip = 'Specifies the GLN Receiver Location.';
        }
        field(2015; "Transfer Date"; Text[8])
        {
            Caption = 'Transfer Date';
            ToolTip = 'Specifies the Transfer Date.';
        }
        field(2016; "Department of Branch Inv. Rep."; Text[35])
        {
            Caption = 'Department of Branch Inv. Rep.';
            ToolTip = 'Specifies the Department of Branch Inv. Rep.';
        }
        field(2017; "Department of Receiving Branch"; Text[35])
        {
            Caption = 'Department of Receiving Branch';
            ToolTip = 'Specifies the Department of Receiving Branch.';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
            ToolTip = 'Specifies the Archive Time.';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
            ToolTip = 'Specifies the Archive Date.';
        }
        field(10003; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            ToolTip = 'Specifies the user that has archived the document.';
        }
        field(10004; "Version No."; Integer)
        {
            Caption = 'Version No.';
            ToolTip = 'Specifies the Version No.';
        }
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
            ToolTip = 'Specifies if the document was manually archived.';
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