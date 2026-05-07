/// <summary>
/// [edi]
/// Modules: 
/// </summary>
#pragma warning disable LC0048
table 5407700 "BET FN EDI Partner"
{

    Caption = 'EDI Partner';
    DrillDownPageId = "BET FN EDI Partner List";
    LookupPageId = "BET FN EDI Partner List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Setup" = r;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Message Sender Type"; Option)
        {
            Caption = 'EDI Message Sender Type';
            OptionCaption = 'Own GLN,Customer,Vendor, ';
            OptionMembers = "Own GLN",Customer,Vendor," ";
            ToolTip = 'Specifies the Message Sender Type.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37902 Pending - Replaced by enum: use MessageSenderType instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
            trigger OnValidate()
            begin
                if xRec."Message Sender Type" <> "Message Sender Type" then
                    "Message Sender" := '';
            end;
        }
        field(30; MessageSenderType; Enum "BET FN EDI Message Entity Type")
        {
            Caption = 'EDI Message Sender Type';
            ToolTip = 'Specifies the Message Sender Type.';
            trigger OnValidate()
            begin
                if xRec.MessageSenderType <> MessageSenderType then
                    "Message Sender" := '';
            end;
        }
        field(4; "Message Sender"; Code[20])
        {
            Caption = 'Message Sender';
            TableRelation = if (MessageSenderType = const(Customer)) Customer
            else
            if (MessageSenderType = const(Vendor)) Vendor;
            ToolTip = 'Specifies the Message Sender.';
        }
        field(5; "No. of Vendors Assigned"; Integer)
        {

            CalcFormula = count(Vendor where("BET FN EDI Partner Code" = field(Code)));
            Caption = 'No. of Vendors Assigned';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the number of Vendors Assigned.';
        }
        field(6; "Message Receiver"; Code[20])
        {
            Caption = 'EDI Message Receiver Code';
            TableRelation = if (MessageReceiverType = const(Customer)) Customer
            else
            if (MessageReceiverType = const(Vendor)) Vendor;
            ToolTip = 'Specifies the Message Receiver.';
        }
        field(7; "Message Receiver Type"; Option)
        {
            Caption = 'EDI Message Receiver Type';
            InitValue = " ";
            OptionCaption = 'Own GLN,Customer,Vendor,, ';
            OptionMembers = "Own GLN",Customer,Vendor,," ";
            ToolTip = 'Specifies the Message Receiver Type.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37902 Pending - Replaced by enum: use MessageReceiverType instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
            trigger OnValidate()
            begin
                if "Message Receiver Type" <> xRec."Message Receiver Type" then
                    "Message Receiver" := '';
            end;
        }
        field(70; MessageReceiverType; Enum "BET FN EDI Message Entity Type")
        {
            Caption = 'EDI Message Receiver Type';
            ToolTip = 'Specifies the Message Receiver Type.';

            trigger OnValidate()
            begin
                if MessageReceiverType <> xRec.MessageReceiverType then
                    "Message Receiver" := '';
            end;
        }
        field(8; "Create Documents LCY"; Boolean)
        {
            Caption = 'Create Documents LCY';
        }
        field(9; "No. of Customer Assigned"; Integer)
        {

            CalcFormula = count(Customer where("BET FN EDI Partner Code" = field(Code)));
            Caption = 'No. of Customer Assigned';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Customer Assigned.';
        }
        field(100; "Process Type IN PRICAT"; Option)
        {
            Caption = 'Process Type IN PRICAT (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
            ToolTip = 'Specifies the Process Type IN PRICAT.';
            ObsoleteState = Removed;
            ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN PRICAT"';
            ObsoleteTag = '25.4';
        }
        field(101; "No Check Fields IN PRICAT"; Boolean)
        {
            Caption = 'No Check Fields IN PRICAT';
            ToolTip = 'Specifies if the mandatory fields will be checked in IN PRICAT-documents.';
        }
        field(102; "IN PRICAT no Colour Conversion"; Boolean)
        {
            Caption = 'IN PRICAT no Colour Conversion';
            ToolTip = 'Specifies if colours are converted to internal colours.';
        }
        field(103; "IN PRICAT V.-Col. is int. Col."; Boolean)
        {
            Caption = 'IN PRICAT V.-Col. is int. Col.';
            ToolTip = 'Specifies if the IN PRICAT vendor colour is the internal colour';
        }
        field(150; "Process Type Enum IN PRICAT"; Enum "BET FN EDI Partner Proc. Type")
        {
            Caption = 'Process Type IN PRICAT (at Import)';
            ToolTip = 'Specifies the Process Type IN PRICAT.';
        }
        field(200; "Process Type IN ORDRSP"; Option)
        {
            Caption = 'Process Type IN ORDRSP (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
            ToolTip = 'Specifies the Process Type IN ORDRSP.';
            ObsoleteState = Removed;
            ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN ORDRSP"';
            ObsoleteTag = '25.4';
        }
        field(201; "Use Net Price from ORDRSP"; Boolean)
        {
            Caption = 'Use Net Price from IN ORDRSP';
            ToolTip = 'Specifies if the "Net Price" from the IN ORDRSP document will be used as "Direct Unit Cost" for a corresponding purchase order line.';
        }
        field(202; "Use Gr. Sal. Price from ORDRSP"; Boolean)
        {
            Caption = 'Use Gr. Sal. Price from IN ORDRSP';
            ToolTip = 'Specifies if the Gross Sales Price from the IN ORDRSP document will be used.';
        }
        field(203; "IN ORDRSP Create Purch. Order"; Boolean)
        {
            Caption = 'IN ORDRSP Create Purch. Order';
            ToolTip = 'Specifies if purchase orders will be created based on IN ORDRSP documents.';
        }
        field(250; "Process Type Enum IN ORDRSP"; Enum "BET FN EDI Partner Proc. Type")
        {
            Caption = 'Process Type IN ORDRSP (at Import)';
            ToolTip = 'Specifies the Process Type IN ORDRSP.';
        }
        field(300; "Process Type IN DESADV"; Option)
        {
            Caption = 'Process Type IN DESADV (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
            ToolTip = 'Specifies the Process Type IN DESADV.';
            ObsoleteState = Removed;
            ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN DESADV"';
            ObsoleteTag = '25.4';
        }
        field(301; "Fill Del. Qty. From IN DESADV"; Boolean)
        {
            Caption = 'Fill Del. Qty. From IN DESADV';
            ToolTip = 'Specifies whether "Qty. to Receive" in a warehouse receipt is preset with the "Delivery Qty" from the IN DESADV document.';
        }
        field(302; "IN DESADV Cr. Purch. Order"; Boolean)
        {
            Caption = 'IN DESADV Cr. Purch. Order';
            ToolTip = 'Specifies whether purchase orders should be automatically created from IN DESADV documents.';
        }
        field(303; "IN DESADV Post Whse. Rcpt."; Boolean)
        {
            Caption = 'IN DESADV Post Whse. Rcpt.';
            ToolTip = 'Specifies whether the warehouse shipment created from IN DESADV documents should be posted when the DESADV document is processed.';
        }
        field(350; "Process Type Enum IN DESADV"; Enum "BET FN EDI Partner Proc. Type")
        {
            Caption = 'Process Type IN DESADV (at Import)';
            ToolTip = 'Specifies the Process Type IN DESADV.';
        }
        field(400; "Process Type IN INVOIC"; Option)
        {
            Caption = 'Process Type IN INVOIC (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
            ToolTip = 'Specifies the Process Type IN INVOIC.';
            ObsoleteState = Removed;
            ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN INVOIC"';
            ObsoleteTag = '25.4';
        }
        field(401; "IN INVOIC Use Direct Unit Cost"; Boolean)
        {
            Caption = 'IN INVOIC Use Direct Unit Cost';
            ToolTip = 'Specifies if the "Direct Unit Cost" of a purchase invoice line will be preassigned with the "Net Price" of an IN INVOIC line.';
        }
        field(402; "IN INVOIC Post Inv./Cr. Memo"; Boolean)
        {
            Caption = 'IN DESADV Post Whse. Rcpt.';
            ToolTip = 'Specifies whether purchase invoices/purchase credit memos are automatically posted when the IN INVOIC document is processed..';
        }
        field(403; "IN INVOIC Doc. Type Invoice"; Code[3])
        {
            Caption = 'IN INVOIC Doc. Type Invoice';
            ToolTip = 'Specifies the three-digit code that the system uses to decide whether to create a purchase invoice or purchase credit memo. This code is included in the IN INVOIC file.';
        }
        field(404; "IN INVOIC Doc. Type Cr. Memo"; Code[3])
        {
            Caption = 'IN INVOIC Doc. Type Cr. Memo';
            ToolTip = 'Specifies the three-digit code that the system uses to decide whether to create a purchase invoice or purchase credit memo. This code is included in the IN INVOIC file..';
        }
        field(450; "Process Type Enum IN INVOIC"; Enum "BET FN EDI Partner Proc. Type")
        {
            Caption = 'Process Type IN INVOIC (at Import)';
            ToolTip = 'Specifies the Process Type IN INVOIC.';
        }
        field(500; "Create OUT INVRPT Transfer"; Boolean)
        {
            Caption = 'Create OUT INVRPT Transfer';
            ToolTip = 'Specifies if OUT INVRPT-Documents are created for Transfer.';
        }
        field(501; "Create OUT INVRPT Inventory"; Boolean)
        {
            Caption = 'Create OUT INVRPT Inventory';
            ToolTip = 'Specifies if OUT INVRPT-Documents are created for Inventory.';
        }
        field(502; "OUT INVRPT Tr. Document Type"; Code[3])
        {
            Caption = 'INVRPT Transfer Document Type';
            ToolTip = 'Specifies the OUT INVRPT Transfer Document Type.';
        }
        field(503; "OUT INVRPT Phy. Inv. Doc Type"; Code[3])
        {
            Caption = 'INVRPT Inventory Document Type';
            ToolTip = 'Specifies the OUT INVRPT Physical Inventory Document Type.';
        }
        field(505; "OUT INVRPT Export Schedule"; Code[20])
        {
            Caption = 'OUT INVRPT Export Schedule';
            TableRelation = "BET FN Export Schedule".Code where("Use for INVRPT Full Export" = const(false));
            ToolTip = 'Specifies the OUT INVRPT Export Schedule.';
            trigger OnValidate()
            begin
                if (Rec."OUT INVRPT Export Schedule" <> '') and (Rec."Full Export Calc. Schedule" = Rec."OUT INVRPT Export Schedule") then
                    Error(MustNotHaveTheSameValueErr, Rec.FieldCaption("Full Export Calc. Schedule"), Rec.FieldCaption("OUT INVRPT Export Schedule"));
            end;
        }
        field(506; "Create OUT INVRPT from Transit"; Boolean)
        {
            Caption = 'Create OUT INVRPT from Transit';
            ToolTip = 'Specifies if OUT INVRPT-Documents will be created from Transit postings.';
        }
        field(507; "Create OUT INVRPT Adjustment"; Boolean)
        {
            Caption = 'Create OUT INVRPT Adjustment';
            ToolTip = 'Specifies if OUT INVRPT-Documents are created for Adjustment.';
        }
        field(508; "OUT INVRPT Adj. Document Type"; Code[3])
        {
            Caption = 'INVRPT Adjustment Document Type';
            ToolTip = 'Specifies the OUT INVRPT Adjustment Document Type.';
        }
        field(509; "OUT INVRPT Full Export"; Boolean)
        {
            Caption = 'OUT INVRPT Full Export';
            ToolTip = 'Specifies the value of the OUT INVRPT Full Export field.';
            trigger OnValidate()
            begin
                if Rec."OUT INVRPT Full Export" <> xRec."OUT INVRPT Full Export" then
                    Clear("Full Export Calc. Schedule");
            end;
        }
        field(510; "Full Export Calc. Schedule"; Code[20])
        {
            Caption = 'Full Export Calc. Schedule';
            TableRelation = "BET FN Export Schedule".Code where("Use for INVRPT Full Export" = const(true));
            ToolTip = 'Specifies the value of the Full Export Calc. Schedule field.';
            trigger OnValidate()
            begin
                if Rec."Full Export Calc. Schedule" <> '' then
                    Rec.TestField("OUT INVRPT Full Export");

                if (Rec."Full Export Calc. Schedule" <> '') and (Rec."Full Export Calc. Schedule" = Rec."OUT INVRPT Export Schedule") then
                    Error(MustNotHaveTheSameValueErr, Rec.FieldCaption("Full Export Calc. Schedule"), Rec.FieldCaption("OUT INVRPT Export Schedule"));
            end;
        }
        field(600; "Create OUT SLSRPT"; Boolean)
        {
            Caption = 'Create OUT SLSRPT';
            ToolTip = 'Specifies if OUT SLSRPT-documents should be created.';
        }
        field(601; "OUT SLSRPT Export Schedule"; Code[20])
        {
            Caption = 'OUT SLSRPT Export Schedule';
            TableRelation = "BET FN Export Schedule";
            ToolTip = 'Specifies the OUT SLSRPT Export Schedule.';
        }
        field(700; "Create OUT ORDER"; Boolean)
        {
            Caption = 'Create OUT ORDER';
            ToolTip = 'Specifies if OUT ORDER-documents should be created.';
        }
        field(800; "Create OUT PRICAT"; Boolean)
        {
            Caption = 'Create OUT PRICAT';
            ToolTip = 'Specifies if OUT PRICAT-documents should be created.';
        }
        field(801; "Additional Partner ID Customer"; Text[35])
        {
            Caption = 'Additional Partner ID Customer';
            ToolTip = 'Specifies the Additional Partner ID Customer.';
        }
        field(802; "Use Season Conversion"; Boolean)
        {
            Caption = 'Use Season Conversion';
            ToolTip = 'Specifies if the Season Conversion should be used.';
        }
        field(803; "Use Item Hierarchy Conversion"; Boolean)
        {
            Caption = 'Use Item Hierarchy Conversion';
            ToolTip = 'Specifies if the Item Hierarchy Conversion should be used.';
        }
        field(804; "Use Product Group Conversion"; Boolean)
        {
            Caption = 'Use Product Group Conversion';
            ToolTip = 'Specifies if the Product Group Conversion should be used.';
        }
        field(805; "Purch. Department Mandatory"; Boolean)
        {
            Caption = 'Purchasing Department Mandatory';
            ToolTip = 'Specifies if a Purchase Department is mandatory.';
        }
        field(806; "Sugg. Retail Price Mandatory"; Boolean)
        {
            Caption = 'Sugg. Retail Price Mandatory';
            ToolTip = 'Specifies if a Suggested Retail Price is mandatory.';
        }
        field(807; "OUT PRICAT Customer No."; Code[20])
        {
            Caption = 'OUT PRICAT Customer No.';
            TableRelation = Customer;
        }
        field(900; "Process Type IN ORDERS"; Option)
        {
            Caption = 'Process Type IN ORDERS (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
            ToolTip = 'Specifies the Process Type IN ORDERS.';
            ObsoleteState = Removed;
            ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN ORDERS"';
            ObsoleteTag = '25.4';
        }
        field(901; "Check Availability IN ORDERS"; Boolean)
        {
            Caption = 'Check Availability IN ORDERS';
            ToolTip = 'Specifies whether an availability check is carried out for the items when the IN ORDER document is processed. The document remains with an error if the quantity is not available.';
        }
        field(902; "Use IN ORDERS Prices"; Boolean)
        {
            Caption = 'Use IN ORDERS Prices';
            ToolTip = 'Specifies if the "Net Price" of the IN ORDER document will be used as a "Unit Price" in the sales order line.';
        }
        field(950; "Process Type Enum IN ORDERS"; Enum "BET FN EDI Partner Proc. Type")
        {
            Caption = 'Process Type IN ORDERS (at Import)';
            ToolTip = 'Specifies the Process Type IN ORDERS.';
        }
        field(1000; "Create OUT ORDRSP"; Boolean)
        {
            Caption = 'Create OUT ORDRSP';
            ToolTip = 'Specifies if create OUT ORDRSP.';
        }
        field(1100; "Create OUT DESADV"; Boolean)
        {
            Caption = 'Create OUT DESADV';
            ToolTip = 'Specifies if OUT DESADV-Documents will be created.';
        }
        field(1101; "Send Package Data"; Option)
        {
            Caption = 'Send Package Data';
            OptionCaption = ' ,No Package,Basic,Detail';
            OptionMembers = "No Package",Basic,Detail;
            ToolTip = 'Specifies if the package data should be sent.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37778 Pending - Replaced by enum: use SendPackageData field instead';
            ObsoleteTag = '26.0';
        }
        field(11010; "SendPackageData"; Enum "BET FN EDI Send Package Data")
        {
            Caption = 'Send Package Data';
            ToolTip = 'Specifies if the package data should be sent.';
        }
        field(1200; "Process Type IN SLSRPT"; Option)
        {
            Caption = 'Process Type IN SLSRPT (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
            ToolTip = 'Specifies the Process Type IN SLSRPT.';
            ObsoleteState = Removed;
            ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN SLSRPT"';
            ObsoleteTag = '25.4';
        }
        field(1201; "IN SLSRPT Proccesing Type"; Enum "BET FN EDI SLSRPT Proc. Type")
        {
            Caption = 'SLSRPT Proccesing Type';
            ToolTip = 'Specifies the IN SLSRPT Proccesing Type.';
            trigger OnValidate()
            var
                BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
            begin
                BETFNEDIPartnerMgt.CheckEDIPartnerSLSRPTProcessingType(Rec);
            end;
        }
        field(1202; "Realized Sales Price incl. VAT"; Boolean)
        {
            Caption = 'Realized Sales Price incl. VAT';
            ToolTip = 'Specifies if the "Real. Gross Sales Price" on IN SLSRPT documents includes VAT.';
        }
        field(1203; "Create Inv. per Sell-to Cust."; Boolean)
        {
            Caption = 'Create Invoice per Sell-to Customer';
            ToolTip = 'Specifies if invoices are created per Sell-to Customer.';
        }
        field(1204; "Realized Sales Price VAT %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Realized Sales Price VAT %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the VAT % included in "Real. Gross Sales Price" on IN SLSRPT documents.';
        }
        field(1205; "SLSRPT Invoice Posting Date"; Enum "BET FN EDI SLSRPT Inv. PostDt.")
        {
            Caption = 'SLSRPT Invoice Posting Date';
            ToolTip = 'Specifies the date that will be used as "SLSRPT Invoice Posting Date" for all IN SLSRPT documents.';
        }
        field(1206; "Return Order Mandatory"; Boolean)
        {
            Caption = 'Return Order Mandatory for Customer Returns';
            ToolTip = 'Specifies if sales return orders are mandatory.';
        }
        field(1207; "SLSRPT Price Type"; Enum "BET FN EDI SLSRPT Price Type")
        {
            Caption = 'SLSRPT Price Type';
            ToolTip = 'Specifies the SLSRPT Price Type.';
        }
        field(1208; "SLSRPT Price Calculation %"; Decimal)
        {
            BlankZero = true;
            Caption = 'SLSRPT Price Calculation %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the SLSRPT Price Calculation %.';
        }
        field(1250; "Process Type Enum IN SLSRPT"; Enum "BET FN EDI Partner Proc. Type")
        {
            Caption = 'Process Type IN SLSRPT (at Import)';
            ToolTip = 'Specifies the Process Type IN SLSRPT.';
        }
        field(1300; "Create OUT INVOIC for Sls Inv"; Boolean)
        {
            Caption = 'Create OUT INVOIC for Sales Invoice';
            ToolTip = 'Specifies if OUT INVOIC-Documents will befor Sales Invoices.';
        }
        field(1301; "Message Receiver INVOIC"; Code[20])
        {
            Caption = 'EDI Message Receiver Code';
            TableRelation = if ("Message Receiver Type INVOIC" = const(Customer)) Customer
            else
            if ("Message Receiver Type INVOIC" = const(Vendor)) Vendor;
            ToolTip = 'Specifies the Message Receiver for "INVOIC".';
        }
        field(1302; "Message Receiver Type INVOIC"; Enum "BET FN EDI Message Entity Type")
        {
            Caption = 'EDI Message Receiver Type';
            ToolTip = 'Specifies the Message Receiver Type for "INVOIC".';
            ValuesAllowed = " ", Customer, Vendor;
            /// <summary>
            /// Specifies the type of entity that receives the INVOIC message.
            /// Allowed values: " " (unspecified), Customer, Vendor.
            /// </summary>

            trigger OnValidate()
            begin
                if not ("Message Receiver Type INVOIC" in ["Message Receiver Type INVOIC"::" ", "Message Receiver Type INVOIC"::Customer, "Message Receiver Type INVOIC"::Vendor]) then
                    Error('The value "%1" is not allowed for the field "Message Receiver Type INVOIC".', Format("Message Receiver Type INVOIC"));

                if MessageReceiverType <> xRec.MessageReceiverType then
                    "Message Receiver" := '';
            end;
        }
        field(1303; "Create OUT INVOIC for Cr. Memo"; Boolean)
        {
            Caption = 'Create OUT INVOIC for Sales Credit Memo';
            ToolTip = 'Specifies if OUT INVOIC-Documents will be for Sales Credit Memos.';
        }
        field(1400; "Process Type IN INVRPT"; Option)
        {
            Caption = 'Process Type IN INVRPT (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
            ToolTip = 'Specifies the Process Type IN INVRPT.';
            ObsoleteState = Removed;
            ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN INVRPT"';
            ObsoleteTag = '25.4';
        }
        field(1401; "Post INVRPT Correction as Sale"; Boolean)
        {
            Caption = 'Post INVRPT Correction as Sale';
            ToolTip = 'Specifies the Post INVRPT Correction as Sale.';
        }
        field(1402; "Transit Location Code Branch"; Code[10])
        {
            Caption = 'Transit Location Code Branch';
            TableRelation = Location;
            ToolTip = 'Specifies the transit location code for the shop.';
        }
        field(1403; "Transit Location Code Central"; Code[10])
        {
            Caption = 'Transit Location Central Warehouse';
            TableRelation = Location;
            ToolTip = 'Specifies the transit location code for the central warehouse.';
        }
        field(1404; "Post INVRPT Returned Qty Imm."; Boolean)
        {
            Caption = 'Post INVRPT Returned Qty Immediately';
            ToolTip = 'Specifies the Post INVRPT Returned Qty Imm.';
        }
        field(1405; "Post INVRPT Inventory Imm."; Boolean)
        {
            Caption = 'Post INVRPT Phys. Inventory Immediately';
            ToolTip = 'Specifies the Post INVRPT Inventory Imm.';
            trigger OnValidate()
            begin
                if "Post INVRPT Inventory Imm." then
                    "Multiple INVRPTs allowed" := false;
            end;
        }
        field(1406; "Allow Lines without Phys. Inv"; Boolean)
        {
            Caption = 'Allow Lines without Phys. Inventory';
            ToolTip = 'Specifies the Allow Lines without Phys. Inv.';
        }
        field(1407; "Multiple INVRPTs allowed"; Boolean)
        {
            Caption = 'Multiple INVRPTs allowed';
            ToolTip = 'Specifies the Multiple INVRPTs allowed.';
            trigger OnValidate()
            begin
                if "Multiple INVRPTs allowed" then
                    TestField("Post INVRPT Inventory Imm.", false);
            end;
        }
        field(1408; "Return Order for Invt. Withdr."; Boolean)
        {
            Caption = 'Create Return Order for neg. Inventory Withdraw';
            ToolTip = 'Specifies the Return Order for Invt. Withdr.';
        }
        field(1409; "Invoice No. is SLSRPT No."; Boolean)
        {
            Caption = 'Invoice No. is INVRPT / SLSRPT No.';
        }
        field(1450; "Process Type Enum IN INVRPT"; Enum "BET FN EDI Partner Proc. Type")
        {
            Caption = 'Process Type IN INVRPT (at Import)';
            ToolTip = 'Specifies the Process Type IN INVRPT.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();

        "OUT INVRPT Tr. Document Type" := BETFNEDISetup."INVRPT Transfer Document Type";
        "OUT INVRPT Phy. Inv. Doc Type" := BETFNEDISetup."INVRPT Inventory Document Type";
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        MustNotHaveTheSameValueErr: Label 'The field %1 and the field %2 must not have the same value.', Comment = '%1 field caption field 1, %2 field caption field 2';

    trigger OnDelete()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
    begin
        BETFNEDIPartnerMgt.DeleteEDIPartnerOrderType(Code);

        BETFNEDIPartnerMgt.DeleteEDIPartnerINORDERSType(Code);

        BETFNEDIPartnerMgt.DeleteEDIPartnerININVRPTDocType(Code);

        if BETFNFeatureKeyMgt.IsEDIPtnrAllocTypeEnumEnabled() then
            BETFNEDIPartnerMgt.DeleteEDIPartnerConversionTypesNew(Code)
        else
            BETFNEDIPartnerMgt.DeleteEDIPartnerConversionTypesOld(Code);

        BETFNEDIPartnerMgt.DeleteEDIPartnerSeasonConversionType(Code);
    end;

}
#pragma warning restore LC0048