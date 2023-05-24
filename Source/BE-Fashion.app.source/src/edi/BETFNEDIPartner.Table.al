/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407700 "BET FN EDI Partner"
{
    // BEDAV BL 08.03.2016 : neues Feld "Create OUT PRICAT"
    // BEDAV BL 09.03.2016 : neues Feld "Additional EDI Partner Code"
    // BEDAV BL 24.03.2016 : neues Feld "Sugg. Retail Price Mandatory"
    // BEDAV BL 05.04.2016 : neue Felder für "IN ORDERS"
    // BEDAV BL 06.04.2016 : Captions der Felder "Process Type IN ..." um "(bei Import)" ergänzt
    // BEDAV BL 27.05.2016 : EDI Addresse aus Sender / Empfänger Typ entfernt
    // BEDAV BL 11.01.2017 : Feld "Code" - "NotBlank" =Yes
    // beterna TSC 21.08.2017 : Felder "Create OUT INVRPT Adjustment","OUT INVRPT Adj. Document Type"
    // beterna BL 30.07.2018 : TableRelations der Felder 1402,1403 und 1301 angepasst

    Caption = 'EDI Partner';
    DrillDownPageID = "BET FN EDI Partner List";
    LookupPageID = "BET FN EDI Partner List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Message Sender Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Nachrichtensenderart';
            OptionCaption = 'Own GLN,Customer,Vendor, ';
            OptionMembers = "Own GLN",Customer,Vendor," ";

            trigger OnValidate()
            begin
                if xRec."Message Sender Type" <> "Message Sender Type" then
                    "Message Sender" := '';
            end;
        }
        field(4; "Message Sender"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Message Sender';
            TableRelation = if ("Message Sender Type" = CONST(Customer)) Customer
            else
            if ("Message Sender Type" = CONST(Vendor)) Vendor;
        }
        field(5; "No. of Vendors Assigned"; Integer)
        {

            CalcFormula = Count(Vendor WHERE("BET FN EDI Partner Code" = FIELD(Code)));
            Caption = 'No. of Vendors Assigned';
            FieldClass = FlowField;
        }
        field(6; "Message Receiver"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Message Receiver Code';
            TableRelation = if ("Message Receiver Type" = CONST(Customer)) Customer
            else
            if ("Message Receiver Type" = CONST(Vendor)) Vendor;
        }
        field(7; "Message Receiver Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Message Receiver Type';
            InitValue = " ";
            OptionCaption = 'Own GLN,Customer,Vendor,, ';
            OptionMembers = "Own GLN",Customer,Vendor,," ";

            trigger OnValidate()
            begin
                if "Message Receiver Type" <> xRec."Message Receiver Type" then
                    "Message Receiver" := '';
            end;
        }
        field(8; "Create Documents LCY"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Documents LCY';
        }
        field(9; "No. of Customer Assigned"; Integer)
        {

            CalcFormula = Count(Customer WHERE("BET FN EDI Partner Code" = FIELD(Code)));
            Caption = 'No. of Customer Assigned';
            Description = 'BEDAV BL 10.03.2016 Flow';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Process Type IN PRICAT"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type IN PRICAT (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
        }
        field(101; "No Check Fields IN PRICAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Check Fields IN PRICAT';
        }
        field(102; "IN PRICAT no Colour Conversion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'IN PRICAT no Colour Conversion';
        }
        field(103; "IN PRICAT V.-Col. is int. Col."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'IN PRICAT V.-Col. is int. Col.';
        }
        field(200; "Process Type IN ORDRSP"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type IN ORDRSP (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
        }
        field(201; "Use Net Price from ORDRSP"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Net Price from IN ORDRSP';
        }
        field(202; "Use Gr. Sal. Price from ORDRSP"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Gr. Sal. Price from IN ORDRSP';
        }
        field(203; "IN ORDRSP Create Purch. Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'IN ORDRSP Create Purch. Order';
        }
        field(300; "Process Type IN DESADV"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type IN DESADV (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
        }
        field(301; "Fill Del. Qty. From IN DESADV"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Fill Del. Qty. From IN DESADV';
        }
        field(302; "IN DESADV Cr. Purch. Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'IN DESADV Cr. Purch. Order';
        }
        field(303; "IN DESADV Post Whse. Rcpt."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'IN DESADV Post Whse. Rcpt.';
        }
        field(400; "Process Type IN INVOIC"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type IN INVOIC (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
        }
        field(401; "IN INVOIC Use Direct Unit Cost"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'IN INVOIC Use Direct Unit Cost';
        }
        field(402; "IN INVOIC Post Inv./Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'IN DESADV Post Whse. Rcpt.';
        }
        field(403; "IN INVOIC Doc. Type Invoice"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'IN INVOIC Doc. Type Invoice';
        }
        field(404; "IN INVOIC Doc. Type Cr. Memo"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'IN INVOIC Doc. Type Cr. Memo';
        }
        field(500; "Create OUT INVRPT Transfer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT INVRPT Transfer';
        }
        field(501; "Create OUT INVRPT Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT INVRPT Inventory';
        }
        field(502; "OUT INVRPT Tr. Document Type"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'INVRPT Transfer Document Type';
        }
        field(503; "OUT INVRPT Phy. Inv. Doc Type"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'INVRPT Inventory Document Type';
        }
        field(505; "OUT INVRPT Export Schedule"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT Export Schedule';
            TableRelation = "BET FN Export Schedule".Code where("Use for INVRPT Full Export" = const(false));

            trigger OnValidate()
            begin
                if (Rec."OUT INVRPT Export Schedule" <> '') and (Rec."Full Export Calc. Schedule" = Rec."OUT INVRPT Export Schedule") then
                    Error(MustNotHaveTheSameValueErr, Rec.FieldCaption("Full Export Calc. Schedule"), Rec.FieldCaption("OUT INVRPT Export Schedule"));
            end;
        }
        field(506; "Create OUT INVRPT from Transit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT INVRPT from Transit';
        }
        field(507; "Create OUT INVRPT Adjustment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT INVRPT Adjustment';
        }
        field(508; "OUT INVRPT Adj. Document Type"; Code[3])
        {
            DataClassification = CustomerContent;
            Caption = 'INVRPT Adjustment Document Type';
        }
        field(509; "OUT INVRPT Full Export"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'OUT INVRPT Full Export';

            trigger OnValidate()
            begin
                if Rec."OUT INVRPT Full Export" <> xRec."OUT INVRPT Full Export" then
                    Clear("Full Export Calc. Schedule");
            end;
        }
        field(510; "Full Export Calc. Schedule"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Full Export Calc. Schedule';
            TableRelation = "BET FN Export Schedule".Code where("Use for INVRPT Full Export" = const(true));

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
            DataClassification = CustomerContent;
            Caption = 'Create OUT SLSRPT';
        }
        field(601; "OUT SLSRPT Export Schedule"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT SLSRPT Export Schedule';
            TableRelation = "BET FN Export Schedule";
        }
        field(700; "Create OUT ORDER"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT ORDER';
        }
        field(800; "Create OUT PRICAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT PRICAT';
            Description = 'BEDAV BL 08.03.2016';
        }
        field(801; "Additional Partner ID Customer"; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Additional Partner ID Customer';
            Description = 'BEDAV BL 09.03.2016';
        }
        field(802; "Use Season Conversion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Season Conversion';
            Description = 'BEDAV BL 10.03.2016';
        }
        field(803; "Use Item Hierarchy Conversion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Item Hierarchy Conversion';
            Description = 'BEDAV BL 10.03.2016';
        }
        field(804; "Use Product Group Conversion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Product Group Conversion';
            Description = 'BEDAV BL 10.03.2016';
        }
        field(805; "Purch. Department Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchasing Department Mandatory';
            Description = 'BEDAV BL 10.03.2016';
        }
        field(806; "Sugg. Retail Price Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sugg. Retail Price Mandatory';
            Description = 'BEDAV BL 24.03.2016';
        }
        field(807; "OUT PRICAT Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OUT PRICAT Customer No.';
            Description = 'BEDAV BL 14.03.2016';
            TableRelation = Customer;
        }
        field(900; "Process Type IN ORDERS"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type IN ORDERS (at Import)';
            Description = 'BEDAV BL 05.04.2016';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
        }
        field(901; "Check Availability IN ORDERS"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Availability IN ORDERS';
            Description = 'BEDAV BL 05.04.2016';
        }
        field(902; "Use IN ORDERS Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use IN ORDERS Prices';
            Description = 'BEDAV BL 05.04.2016';
        }
        field(1000; "Create OUT ORDRSP"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT ORDRSP';
        }
        field(1100; "Create OUT DESADV"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT DESADV';
        }
        field(1101; "Send Package Data"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Send Package Data';
            OptionCaption = ' ,No Package,Basic,Detail';
            OptionMembers = "No Package",Basic,Detail;
        }
        field(1200; "Process Type IN SLSRPT"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type IN SLSRPT (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
        }
        field(1201; "IN SLSRPT Proccesing Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Proccesing Type';
            OptionCaption = ' ,Statistic only,Shipment,Shipment and Invoice,Item Posting only';
            OptionMembers = " ","Statistic only",Shipment,"Shipment and Invoice","Item Posting only";
        }
        field(1202; "Realized Sales Price incl. VAT"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Sales Price incl. VAT';
        }
        field(1203; "Create Inv. per Sell-to Cust."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Invoice per Sell-to Customer';
        }
        field(1204; "Realized Sales Price VAT %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Realized Sales Price VAT %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
        }
        field(1205; "SLSRPT Invoice Posting Date"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Invoice Posting Date';
            OptionCaption = ' ,Document Date,Sales Period End (Header),Sales Period End (Line)';
            OptionMembers = " ","Document Date","Sales Period End (Header)","Sales Period End (Line)";
        }
        field(1206; "Return Order Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Order Mandatory for Customer Returns';
            Description = 'HB AxS 07.08.14';
        }
        field(1207; "SLSRPT Price Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'SLSRPT Price Type';
            Description = 'HB AxS 01.04.14';
            OptionCaption = ' ,Customer Price Group,Calculation';
            OptionMembers = " ","Customer Price Group",Calculation;
        }
        field(1208; "SLSRPT Price Calculation %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'SLSRPT Price Calculation %';
            DecimalPlaces = 0 : 5;
            Description = 'HB AxS 01.04.14';
            MaxValue = 100;
            MinValue = 0;
        }
        field(1300; "Create OUT INVOIC for Sls Inv"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT INVOIC for Sales Invoice';
        }
        field(1301; "Message Receiver INVOIC"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Message Receiver Code';
            Description = 'BEDAV BL 05.04.2016 (HB ASH 140624)';
            TableRelation = if ("Message Receiver Type INVOIC" = CONST(Customer)) Customer
            else
            if ("Message Receiver Type INVOIC" = CONST(Vendor)) Vendor;
        }
        field(1302; "Message Receiver Type INVOIC"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Message Receiver Type';
            Description = 'BEDAV BL 05.04.2016 (HB ASH 140624)';
            OptionCaption = ' ,Customer,Vendor';
            OptionMembers = " ",Customer,Vendor;

            trigger OnValidate()
            begin
                if "Message Receiver Type" <> xRec."Message Receiver Type" then
                    "Message Receiver" := '';
            end;
        }
        field(1303; "Create OUT INVOIC for Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create OUT INVOIC for Sales Credit Memo';
        }
        field(1400; "Process Type IN INVRPT"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process Type IN INVRPT (at Import)';
            OptionCaption = 'Manual,Automatic,Blocked';
            OptionMembers = Manual,Automatic,Blocked;
        }
        field(1401; "Post INVRPT Correction as Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Correction as Sale';
        }
        field(1402; "Transit Location Code Branch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Location Code Branch';
            TableRelation = Location;
        }
        field(1403; "Transit Location Code Central"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transit Location Central Warehouse';
            TableRelation = Location;
        }
        field(1404; "Post INVRPT Returned Qty Imm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Returned Qty Immediately';
        }
        field(1405; "Post INVRPT Inventory Imm."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post INVRPT Phys. Inventory Immediately';

            trigger OnValidate()
            begin
                if "Post INVRPT Inventory Imm." then
                    "Multiple INVRPTs allowed" := false;
            end;
        }
        field(1406; "Allow Lines without Phys. Inv"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Lines without Phys. Inventory';
        }
        field(1407; "Multiple INVRPTs allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Multiple INVRPTs allowed';

            trigger OnValidate()
            begin
                if "Multiple INVRPTs allowed" then
                    TestField("Post INVRPT Inventory Imm.", false);
            end;
        }
        field(1408; "Return Order for Invt. Withdr."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Return Order for neg. Inventory Withdraw';
        }
        field(1409; "Invoice No. is SLSRPT No."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Invoice No. is INVRPT / SLSRPT No.';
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
        EDISetup_LT: Record "BET FN EDI Setup";
    begin
        EDISetup_LT.Get();

        "OUT INVRPT Tr. Document Type" := EDISetup_LT."INVRPT Transfer Document Type";
        "OUT INVRPT Phy. Inv. Doc Type" := EDISetup_LT."INVRPT Inventory Document Type";
    end;

    trigger OnRename()
    begin
        Error('Verboten.');
    end;

    var
        MustNotHaveTheSameValueErr: Label 'The field %1 and the field %2 must not have the same value.', Comment = '%1 field caption field 1, %2 field caption field 2';
}