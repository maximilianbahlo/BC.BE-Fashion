/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079465 "BET FN IN INVRPT Header"
{
    // BEDAV BL 10.01.2017 : Feld "Location Code" - Caption angepasst alt: Hausnr. (intern)
    //                       Feld "Manuel Archived" auf von Feld ID 5407700 auf Feld ID 10005 geändert (wie im Archiv)
    // BEDAV BL 17.01.2017 : Feld 208 "Bill-to Address Code" gelöscht, nicht mehr verwendet (#815)
    // BE-terna LW DAN 03.03.17 - neue Felder 114,115 aus FN-Standard übernommen
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 3 No. Series

    Caption = 'IN INVRPT Header';
    DrillDownPageId = "BET FN IN INVRPT List";
    LookupPageId = "BET FN IN INVRPT List";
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

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source No." = field("No."),
                                                                                       "Source Type" = const(5079465),
                                                                                       "Source Line No." = const(0)));
            Caption = 'Error Text';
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
            trigger OnValidate()
            begin
                TestField("Inventory Calculated", false);
            end;
        }
        field(22; "No. of Sales Headers"; Integer)
        {

            CalcFormula = count("Sales Header" where("BET FN Source Type" = const(5079465),
                                                      "BET FN Source No" = field("No.")));
            Caption = 'No. of Sales Headers';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Sales Headers.';
        }
        field(23; "No. of Sales Shipments"; Integer)
        {

            CalcFormula = count("Sales Shipment Header" where("BET FN Source Type" = const(5079465),
                                                               "BET FN Source No" = field("No.")));
            Caption = 'No. of Sales Shipments';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Sales Shipments.';
        }
        field(24; "No. of Sales Invoices"; Integer)
        {

            CalcFormula = count("Sales Invoice Header" where("BET FN Source Type" = const(5079465),
                                                              "BET FN Source No" = field("No.")));
            Caption = 'No. of Sales Invoices';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Sales Invoices.';
        }
        field(25; "No. of Return Receipts"; Integer)
        {

            CalcFormula = count("Return Receipt Header" where("BET FN Source Type" = const(5079465),
                                                               "BET FN Source No" = field("No.")));
            Caption = 'No. of Return Receipts';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Return Receipts.';
        }
        field(26; "No. of Sales Cr. Memos"; Integer)
        {

            CalcFormula = count("Sales Cr.Memo Header" where("BET FN Source Type" = const(5079465),
                                                              "BET FN Source No" = field("No.")));
            Caption = 'No. of Sales Cr. Memos';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Sales Cr. Memos.';
        }
        field(27; "No. of Phys. Invt. Orders"; Integer)
        {

            CalcFormula = count("Phys. Invt. Order Header" where("BET FN Source Type" = const(5079465),
                                                                  "BET FN Source No" = field("No.")));
            Caption = 'No. of Phys. Inventory Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Phys. Invt. Orders.';
        }
        field(28; "No. of Post Phys. Invt. Orders"; Integer)
        {

            CalcFormula = count("Pstd. Phys. Invt. Order Hdr" where("BET FN Source Type" = const(5079465),
                                                                     "BET FN Source No" = field("No.")));
            Caption = 'No. of Posted Phys. Inventory Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Post Phys. Invt. Orders.';
        }
        field(29; "No. of Phys. Invt. Recordings"; Integer)
        {

            CalcFormula = count("Phys. Invt. Record Header" where("BET FN Source Type" = const(5079465),
                                                                   "BET FN Source No" = field("No.")));
            Caption = 'No. of Phys. Invt. Recordings';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Phys. Invt. Recordings.';
        }
        field(30; "No. of Post Phys. Invt. Rec."; Integer)
        {

            CalcFormula = count("Pstd. Phys. Invt. Record Hdr" where("BET FN Source Type" = const(5079465),
                                                                      "BET FN Source No" = field("No.")));
            Caption = 'No. of Posted Phys. Inventory Recordings';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Post Phys. Invt. Rec.';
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
            TableRelation = Location.Code;
            ToolTip = 'Specifies the Location Code (internal).';
        }
        field(103; "Transfer-From Loc. Code (int.)"; Code[10])
        {
            Caption = 'Transfer-From Loc. Code (int.)';
            ToolTip = 'Specifies the Transfer-From Loc. Code (internal).';
        }
        field(104; "Transfer-To Loc. Code (int.)"; Code[10])
        {
            Caption = 'Transfer-To Loc. Code (int.)';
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
            TableRelation = Customer;
            ToolTip = 'Specifies the Sell-to Customer No.';
        }
        field(107; "Bill-to Customer No."; Code[20])
        {
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
        field(109; "Currency Code (internal)"; Code[10])
        {
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code (internal).';
        }
        field(110; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(111; "Process Inventory"; Boolean)
        {
            Caption = 'Process Inventory';
            ToolTip = 'Specifies the Process Inventory.';
        }
        field(112; "Process Transfer"; Boolean)
        {
            Caption = 'Process Transfer';
            ToolTip = 'Specifies if the transfer was processed.';
        }
        field(113; "Process Transit Transfer"; Boolean)
        {
            Caption = 'Process Transit Transfer';
            ToolTip = 'Specifies if Transit Transfer is processed.';
        }
        field(114; "Process Inventory Correction"; Boolean)
        {
            Caption = 'Process Inventory Correction';
            ToolTip = 'Specifies if Inventory Correction is processed.';
        }
        field(115; "Process Returned Quantity"; Boolean)
        {
            Caption = 'Process Returned Quantity';
            ToolTip = 'Specifies if Returned Quantity is processed.';
        }
        field(116; "Process Inventory Withdraw"; Boolean)
        {
            Caption = 'Process Inventory Withdraw';
            ToolTip = 'Specifies if Inventory Withdraw is processed.';
        }
        field(118; "Post INVRPT Correction as Sale"; Boolean)
        {
            Caption = 'Post INVRPT Correction as Sale';
            ToolTip = 'Specifies if INVRPT Correction is posted as Sale.';
        }
        field(119; "Transit Location Code Branch"; Code[10])
        {
            Caption = 'Transit Location Code Branch';
            ToolTip = 'Specifies the Transit Location Code Branch.';
        }
        field(120; "Transit Location Code Central"; Code[10])
        {
            Caption = 'Transit Location Central Warehouse';
            ToolTip = 'Specifies the Transit Location Code Central.';
        }
        field(121; "Post INVRPT Returned Qty Imm."; Boolean)
        {
            Caption = 'Post INVRPT Returned Qty Immediately';
            ToolTip = 'Specifies if INVRPT Returns to vendor are posted immediately.';
        }
        field(122; "Post INVRPT Inventory Imm."; Boolean)
        {
            Caption = 'Post INVRPT Phys. Inventory Immediately';
            ToolTip = 'Specifies if INVRPT Inventory is posted immediately.';
        }
        field(123; "Allow Lines without Phys. Inv"; Boolean)
        {
            Caption = 'Allow Lines without Phys. Inventory';
            ToolTip = 'Specifies the Allow Lines without Phys. Inv.';
        }
        field(124; "Return Order Mandatory"; Boolean)
        {
            Caption = 'Return Order Mandatory for Customer Returns';
            ToolTip = 'Specifies if a return order is mandatory.';
        }
        field(125; "Return Order for Invt. Withdr."; Boolean)
        {
            Caption = 'Create Return Order for neg. Inventory Withdraw';
            ToolTip = 'Specifies if a return order is used for negative withdrawings.';
        }
        field(126; "Multiple INVRPTs allowed"; Boolean)
        {
            Caption = 'Multiple INVRPTs allowed';
            ToolTip = 'Specifies the Multiple INVRPTs allowed.';
        }
        field(127; "Invoice No. is SLSRPT No."; Boolean)
        {
            Caption = 'Invoice No. is INVRPT / SLSRPT No.';
        }
        field(128; "New Posting Date"; Date)
        {
            Caption = 'New Posting Date';
            ToolTip = 'Specifies the New Posting Date.';
        }
        field(1001; "Record Key"; Text[6])
        {
            Caption = 'Record Key';
            Description = '#Infozeile';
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
            Description = '#KOPINR';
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
        field(10005; "Manual Archived"; Boolean)
        {
            Caption = 'Manual Archived';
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

    trigger OnDelete()
    var
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", "No.");
        ININVRPTLine_LT.DeleteAll(true);

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVRPT Header", "No.", 0);
    end;

    trigger OnInsert()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            if EDISetup_LT."IN INVRPT-Nos." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("IN INVRPT-Nos."));
            if NoSeries.AreRelated(EDISetup_LT."IN INVRPT-Nos.", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := EDISetup_LT."IN INVRPT-Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc(0D, "No.");
        NavigateForm.Run();
    end;
}