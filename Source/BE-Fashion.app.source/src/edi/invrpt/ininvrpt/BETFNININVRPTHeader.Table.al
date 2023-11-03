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
    DrillDownPageID = "BET FN IN INVRPT List";
    LookupPageID = "BET FN IN INVRPT List";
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

            CalcFormula = lookup("BET FN EDI Error Codes Assgd"."Error Description" where("Source No." = FIELD("No."),
                                                                                       "Source Type" = const(5079465),
                                                                                       "Source Line No." = const(0)));
            Caption = 'Error Text';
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
        }
        field(23; "No. of Sales Shipments"; Integer)
        {

            CalcFormula = count("Sales Shipment Header" where("BET FN Source Type" = const(5079465),
                                                               "BET FN Source No" = field("No.")));
            Caption = 'No. of Sales Shipments';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "No. of Sales Invoices"; Integer)
        {

            CalcFormula = count("Sales Invoice Header" where("BET FN Source Type" = const(5079465),
                                                              "BET FN Source No" = field("No.")));
            Caption = 'No. of Sales Invoices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "No. of Return Receipts"; Integer)
        {

            CalcFormula = count("Return Receipt Header" where("BET FN Source Type" = const(5079465),
                                                               "BET FN Source No" = field("No.")));
            Caption = 'No. of Return Receipts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "No. of Sales Cr. Memos"; Integer)
        {

            CalcFormula = count("Sales Cr.Memo Header" where("BET FN Source Type" = const(5079465),
                                                              "BET FN Source No" = field("No.")));
            Caption = 'No. of Sales Cr. Memos';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "No. of Phys. Invt. Orders"; Integer)
        {

            CalcFormula = count("Phys. Invt. Order Header" where("BET FN Source Type" = const(5079465),
                                                                  "BET FN Source No" = field("No.")));
            Caption = 'No. of Phys. Inventory Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "No. of Post Phys. Invt. Orders"; Integer)
        {

            CalcFormula = count("Pstd. Phys. Invt. Order Hdr" where("BET FN Source Type" = const(5079465),
                                                                     "BET FN Source No" = field("No.")));
            Caption = 'No. of Posted Phys. Inventory Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "No. of Phys. Invt. Recordings"; Integer)
        {

            CalcFormula = count("Phys. Invt. Record Header" where("BET FN Source Type" = const(5079465),
                                                                   "BET FN Source No" = field("No.")));
            Caption = 'No. of Phys. Invt. Recordings';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "No. of Post Phys. Invt. Rec."; Integer)
        {

            CalcFormula = count("Pstd. Phys. Invt. Record Hdr" where("BET FN Source Type" = const(5079465),
                                                                      "BET FN Source No" = field("No.")));
            Caption = 'No. of Posted Phys. Inventory Recordings';
            Editable = false;
            FieldClass = FlowField;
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
            TableRelation = Location.Code;
        }
        field(103; "Transfer-From Loc. Code (int.)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-From Loc. Code (int.)';
        }
        field(104; "Transfer-To Loc. Code (int.)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-To Loc. Code (int.)';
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
            TableRelation = Customer;
        }
        field(107; "Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            TableRelation = Customer;
        }
        field(109; "Currency Code (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code (internal)';
            TableRelation = Currency;
        }
        field(110; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(111; "Process Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Inventory';
        }
        field(112; "Process Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Transfer';
        }
        field(113; "Process Transit Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Transit Transfer';
        }
        field(114; "Process Inventory Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Inventory Correction';
        }
        field(115; "Process Returned Quantity"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Returned Quantity';
        }
        field(116; "Process Inventory Withdraw"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Inventory Withdraw';
        }
        field(118; "Post INVRPT Correction as Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Correction as Sale';
        }
        field(119; "Transit Location Code Branch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Location Code Branch';
        }
        field(120; "Transit Location Code Central"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Location Central Warehouse';
        }
        field(121; "Post INVRPT Returned Qty Imm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Returned Qty Immediately';
        }
        field(122; "Post INVRPT Inventory Imm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Phys. Inventory Immediately';
        }
        field(123; "Allow Lines without Phys. Inv"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Lines without Phys. Inventory';
        }
        field(124; "Return Order Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Order Mandatory for Customer Returns';
        }
        field(125; "Return Order for Invt. Withdr."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Return Order for neg. Inventory Withdraw';
        }
        field(126; "Multiple INVRPTs allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Multiple INVRPTs allowed';
        }
        field(127; "Invoice No. is SLSRPT No."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice No. is INVRPT / SLSRPT No.';
        }
        field(128; "New Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'New Posting Date';
        }
        field(1001; "Record Key"; Text[6])
        {
            DataClassification = CustomerContent;
            Caption = 'Record Key';
            Description = '#Infozeile';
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
            Description = '#KOPINR';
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
        field(10005; "Manual Archived"; Boolean)
        {
            DataClassification = CustomerContent;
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
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            EDISetup_LT.Get();
            EDISetup_LT.TestField("IN INVRPT-Nos.");
            NoSeriesMgt_LC.InitSeries(EDISetup_LT."IN INVRPT-Nos.", xRec."No. Series", WorkDate(), "No.", "No. Series");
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