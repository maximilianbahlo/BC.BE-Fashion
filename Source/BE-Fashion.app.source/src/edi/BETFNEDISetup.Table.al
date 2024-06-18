/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079440 "BET FN EDI Setup"
{
    // BEDAV USC 28.05.13 Felder 151 + 152 aus Terrax übernommen
    // BEDAV USC 20.03.15 Felder 153 + 154 aus Pohland übernommen
    // BEDAV BL 05.04.2016 Feld 176 "Verwende IN ORDERS" eingefügt
    // BEDAV BL 17.05.2016 Felder 122,123,126 Text3 -> Code10, TableRelation zu "EDI Charge Sign"
    // 
    // BEDAV FL 09.02.17 - Löschen Archiv Daten, div. Fkt.
    // beterna BL 16.03.2017 - Feld 308
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'EDI Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(5; "Jounal Template Pos. Adj."; Code[10])
        {
            Caption = 'Jounal Template Pos. Adj.';
            TableRelation = "Res. Journal Template";
        }
        field(6; "Journal Name"; Code[10])
        {
            Caption = 'Journal Name';
            TableRelation = "Res. Journal Batch".Name;
        }
        field(7; "Jounal Template Neg. Adj."; Code[10])
        {
            Caption = 'Jounal Template Neg. Adj.';
            TableRelation = "Res. Journal Template";
        }
        field(8; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(11; "Windows Version Import Client"; Option)
        {
            Caption = 'Windows Version Import Client';
            OptionCaption = 'XP,2000';
            OptionMembers = XP,"2000";
        }
        field(20; "OUT PRICAT-Nos."; Code[20])
        {
            Caption = 'OUT PRICAT-Nos.';
            TableRelation = "No. Series";
        }
        field(21; "OUT ORDERS-Nos."; Code[20])
        {
            Caption = 'OUT ORDERS-Nos.';
            TableRelation = "No. Series";
        }
        field(30; "Event Nos."; Code[20])
        {
            Caption = 'Event Nos.';
            TableRelation = "No. Series";
        }
        field(31; "IN ORDERS-Nos."; Code[20])
        {
            Caption = 'IN ORDERS-Nos.';
            TableRelation = "No. Series";
        }
        field(33; "IN SLSRPT-Nos."; Code[20])
        {
            Caption = 'IN SLSRPT-Nos.';
            TableRelation = "No. Series";
        }
        field(34; "IN ORDRSP-Nos."; Code[20])
        {
            Caption = 'IN ORDRSP-Nos.';
            TableRelation = "No. Series";
        }
        field(35; "IN INVRPT-Nos."; Code[20])
        {
            Caption = 'IN INVRPT-Nos.';
            TableRelation = "No. Series";
        }
        field(36; "OUT INVRPT Full Export-Nos."; Code[20])
        {
            Caption = 'OUT INVRPT Full Export-Nos.';
            TableRelation = "No. Series";
            ObsoleteState = Pending;
            ObsoleteReason = '#31911 Pending removal - field will be removed.';
            ObsoleteTag = '24.1';
        }
        #region ABS productive
        field(40; "ABS Shared Key"; Text[100])
        {
            Caption = 'ABS Shared Key Import';
            ExtendedDatatype = Masked;
            ObsoleteState = Pending;
            ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';

            trigger OnValidate()
            begin
                if (Rec."ABS Shared Access Signature" <> '') and (xRec."ABS Shared Key" <> Rec."ABS Shared Key") and (Rec."ABS Shared Key" <> '') then
                    Rec."ABS Shared Access Signature" := '';
            end;
        }
        field(52; "ABS Shared Access Signature"; Text[1024])
        {
            Caption = 'ABS SAS-token';
            ExtendedDatatype = Masked;
            ObsoleteState = Pending;
            ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';

            trigger OnValidate()
            begin
                if (Rec."ABS Shared Key" <> '') and (xRec."ABS Shared Access Signature" <> Rec."ABS Shared Access Signature") and (Rec."ABS Shared Access Signature" <> '') then
                    Rec."ABS Shared Key" := '';
            end;
        }
        field(41; "ABS StgAcc."; Text[50])
        {
            Caption = 'ABS Storage Account Import';
        }
        field(42; "ABS StgCnt. Import"; Text[50])
        {
            Caption = 'ABS Storage Container Import';
        }
        field(43; "ABS StgCnt. Import Archive"; Text[50])
        {
            Caption = 'ABS Storage Container Import Archive';
        }
        field(44; "ABS StgCnt. Export"; Text[50])
        {
            Caption = 'ABS Storage Container Export';
        }
        field(45; "ABS StgCnt. Export Archive"; Text[50])
        {
            Caption = 'ABS Storage Container Export Archive';
        }
        field(54; "ABS SAS Expiry Date"; DateTime)
        {
            Caption = 'ABS SAS Expiry Date';
        }
        #endregion
        #region ABS test
        field(46; "ABS Shared Key Test"; Text[100])
        {
            Caption = 'ABS Shared Key Import Test';
            ExtendedDatatype = Masked;
            ObsoleteState = Pending;
            ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';
        }
        field(47; "ABS StgAcc. Test"; Text[50])
        {
            Caption = 'ABS Storage Account Import Test';
        }
        field(48; "ABS StgCnt. Import Test"; Text[50])
        {
            Caption = 'ABS Storage Container Import Test';
        }
        field(49; "ABS StgCnt. Imp. Archive Test"; Text[50])
        {
            Caption = 'ABS Storage Container Import Archive Test';
        }
        field(50; "ABS StgCnt. Export Test"; Text[50])
        {
            Caption = 'ABS Storage Container Export Test';
        }
        field(51; "ABS StgCnt. Exp. Archive Test"; Text[50])
        {
            Caption = 'ABS Storage Container Export Archive Test';
        }
        field(53; "ABS Shared Access Sign. Test"; Text[1024])
        {
            Caption = 'ABS SAS-token test';
            ExtendedDatatype = Masked;
            ObsoleteState = Pending;
            ObsoleteReason = '#25413 Pending removal - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';

            trigger OnValidate()
            begin
                if (Rec."ABS Shared Key Test" <> '') and (xRec."ABS Shared Access Sign. Test" <> Rec."ABS Shared Access Sign. Test") and (Rec."ABS Shared Access Sign. Test" <> '') then
                    Rec."ABS Shared Key Test" := '';
            end;
        }
        field(55; "ABS SAS Expiry Date Test"; DateTime)
        {
            Caption = 'ABS SAS Expiry Date Test';
        }
        #endregion
        field(74; "Days Tolerance Delivery"; Integer)
        {
            Caption = 'BTE Days Tolerance Delivery';
            Description = 'BTE';
        }
        field(75; "No.-Series Order"; Code[20])
        {
            Caption = 'No.-Series Order';
            Description = 'BTE';
            TableRelation = "No. Series";
        }
        field(76; "No.-Series Purchase Credit"; Code[20])
        {
            Caption = 'No.-Series Purchase Credit Memo';
            Description = 'BTE';
            TableRelation = "No. Series";
        }
        field(77; "INVRPT Error Journal Name"; Code[20])
        {
            Caption = 'INVRPT Error Journal Name';
        }
        field(101; "SLSRPT Jounal Template"; Code[10])
        {
            Caption = 'SLSRPT Jounal Template';
            TableRelation = "Item Journal Template";
        }
        field(102; "SLSRPT Journal Name"; Code[10])
        {
            Caption = 'SLSRPT Journal Name';
            TableRelation = if ("SLSRPT Jounal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("SLSRPT Jounal Template"))
            else
            if ("SLSRPT Jounal Template" = const('')) "Item Journal Batch".Name;
        }
        field(103; "SLSRPT Failure Journal Name"; Code[10])
        {
            Caption = 'SLSRPT Failure Journal Name';
            TableRelation = if ("SLSRPT Jounal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("SLSRPT Jounal Template"))
            else
            if ("SLSRPT Jounal Template" = const('')) "Item Journal Batch".Name;
        }
        field(104; "PRICAT Message Name"; Text[6])
        {
            Caption = 'PRICAT Message Name';
        }
        field(105; "ORDERS Message name"; Text[6])
        {
            Caption = 'ORDERS Message name';
        }
        field(106; Separator; Text[1])
        {
            Caption = 'Separator';
        }
        field(108; "ORDRSP Message name"; Text[6])
        {
            Caption = 'ORDRSP Message name';
        }
        field(109; "OUT ORDRSP-Nos."; Code[20])
        {
            Caption = 'OUT ORDRSP-Nos.';
            TableRelation = "No. Series";
        }
        field(110; "OUT DESADV-Nos."; Code[20])
        {
            Caption = 'OUT DESADV-Nos.';
            TableRelation = "No. Series";
        }
        field(111; "DESADV Message name"; Text[6])
        {
            Caption = 'DESADV Message name';
        }
        field(112; "OUT INVOIC-Nos."; Code[20])
        {
            Caption = 'OUT INVOIC-Nos.';
            TableRelation = "No. Series";
        }
        field(113; "INVOIC Message name"; Text[6])
        {
            Caption = 'INVOIC Message name';
        }
        field(114; "SLSRPT Message name"; Text[6])
        {
            Caption = 'SLSRPT Message name';
        }
        field(115; "LCY Code ISO"; Code[3])
        {
            Caption = 'LCY Code';
        }
        field(116; "INVRPT Message name"; Text[6])
        {
            Caption = 'INVRPT Message name';
        }
        field(117; "IN PRICAT-Nos."; Code[20])
        {
            Caption = 'IN PRICAT-Nos.';
            TableRelation = "No. Series";
        }
        field(118; "IN DESADV-Nos."; Code[20])
        {
            Caption = 'IN DESADV-Nos.';
            TableRelation = "No. Series";
        }
        field(119; "OUT SLSRPT-Nos."; Code[20])
        {
            Caption = 'OUT SLSRPT-Nos.';
            TableRelation = "No. Series";
        }
        field(120; "IN INVOIC-Nos."; Code[20])
        {
            Caption = 'IN INVOIC-Nos.';
            TableRelation = "No. Series";
        }
        field(121; "OUT INVRPT-Nos."; Code[20])
        {
            Caption = 'OUT INVRPT-Nos.';
            TableRelation = "No. Series";
        }
        field(122; "Freight Charge Sign"; Code[10])
        {
            Caption = 'Freight Charge Sign';
            Description = 'BEDAV BL 17.05.2016 Text3 -> Code10';
            TableRelation = "BET FN EDI Charge Sign";
        }
        field(123; "Packaging Charge Sign"; Code[10])
        {
            Caption = 'Packaging Charge Sign';
            Description = 'BEDAV BL 17.05.2016 Text3 -> Code10';
            TableRelation = "BET FN EDI Charge Sign";
        }
        field(124; "Freight Item Charge"; Code[20])
        {
            Caption = 'Freight Item Charge';
            TableRelation = "Item Charge";
        }
        field(125; "Packaging Item Charge"; Code[20])
        {
            Caption = 'Packaging Item Charge';
            TableRelation = "Item Charge";
        }
        field(126; "Discount Charge Sign"; Code[10])
        {
            Caption = 'Discount Charge Sign';
            Description = 'BEDAV BL 17.05.2016 Text3 -> Code10';
            TableRelation = "BET FN EDI Charge Sign";
        }
        field(127; "OUT DESADV Source Type"; Option)
        {
            Caption = 'OUT DESADV Source Type';
            OptionCaption = 'Sales Shipment,Posted Warehouse Shipment,Purchase Return Shipment';
            OptionMembers = "Sales Shipment","Posted Warehouse Shipment","Purchase Return Shipment";
        }
        field(128; "Check BTE Key Sequence"; Boolean)
        {
            Caption = 'Check BTE Key Sequence';
        }
        field(129; "Resource Freight"; Code[20])
        {
            Caption = 'Resource Freight';
            TableRelation = Resource;
        }
        field(130; "INVRPT Journal Template"; Code[10])
        {
            Caption = 'INVRPT Jounal Template';
            TableRelation = "Item Journal Template";
        }
        field(131; "INVRPT Journal Name"; Code[10])
        {
            Caption = 'INVRPT Journal Name';
            TableRelation = if ("INVRPT Journal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("INVRPT Journal Template"))
            else
            if ("INVRPT Journal Template" = const('')) "Item Journal Batch".Name;
        }
        field(132; "INVRPT Transfer Document Type"; Code[3])
        {
            Caption = 'INVRPT Transfer Document Type';
        }
        field(133; "INVRPT Inventory Document Type"; Code[3])
        {
            Caption = 'INVRPT Inventory Document Type';
        }
        field(134; "INVRPT Trans. Journal Template"; Code[10])
        {
            Caption = 'INVRPT Trans. Jounal Template';
            TableRelation = "Item Journal Template";
        }
        field(135; "INVRPT Trans. Journal Name"; Code[10])
        {
            Caption = 'INVRPT Trans. Journal Name';
            TableRelation = if ("INVRPT Trans. Journal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("INVRPT Trans. Journal Template"))
            else
            if ("INVRPT Trans. Journal Template" = const('')) "Item Journal Batch".Name;
        }
        field(140; "Create Dep.-Order from DESADV"; Boolean)
        {
            Caption = 'Create Dep.-Order from DESADV';
        }
        field(141; "OUT DESADV Immediately Export"; Boolean)
        {
            Caption = 'OUT DESADV Immediately Export';
        }
        field(142; "OUT INVOIC Immediately Export"; Boolean)
        {
            Caption = 'OUT INVOIC Immediately Export';
        }
        field(143; "OUT ORDRSP Immediately Export"; Boolean)
        {
            Caption = 'OUT ORDRSP Immediately Export';
        }
        field(144; "OUT PRICAT Immediately Export"; Boolean)
        {
            Caption = 'OUT PRICAT Immediately Export';
        }
        field(145; "OUT ORDERS Immediately Export"; Boolean)
        {
            Caption = 'OUT ORDERS Immediately Export';
        }
        field(146; "Order Type Consignation"; Code[10])
        {
            Caption = 'Order Type Consignation';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(147; "Return Reason Consignation"; Code[10])
        {
            Caption = 'Return Reason Consignation';
            TableRelation = "Return Reason";
        }
        field(148; "DESADV Return Receipt Flag"; Code[20])
        {
            Caption = 'DESADV Return Receipt Flag';
        }
        field(149; "EDI external address"; Code[20])
        {
            Caption = 'EDI external address';
            TableRelation = "No. Series";
        }
        field(150; "Default EDI Order Type"; Code[10])
        {
            Caption = 'Default EDI Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(151; "REMADV Message Name"; Text[6])
        {
            Caption = 'REMADV Message Name';
            Description = 'BEDAV USC 28.05.13 aus Terrax';
        }
        field(152; "IN REMADV-Nos."; Code[20])
        {
            Caption = 'IN REMADV-Nos.';
            Description = 'BEDAV USC 28.05.13 aus Terrax';
            TableRelation = "No. Series";
        }
        field(153; "OUT RECADV-Nos."; Code[20])
        {
            Caption = 'OUT RECADV-Nos.';
            Description = 'BEDAV USC 20.03.15';
            TableRelation = "No. Series";
        }
        field(154; "RECADV Message name"; Text[6])
        {
            Caption = 'RECADV Message name';
            Description = 'BEDAV USC 20.03.15';
        }
        field(156; "Process IN PRICAT"; Boolean)
        {
            Caption = 'Process IN PRICAT';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(157; "Process IN ORDRSP"; Boolean)
        {
            Caption = 'Process IN ORDRSP';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(158; "Process IN DESADV"; Boolean)
        {
            Caption = 'Process IN DESADV';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(159; "Process IN SLSRPT"; Boolean)
        {
            Caption = 'Process IN SLSRPT';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(160; "Process IN INVOIC"; Boolean)
        {
            Caption = 'Process IN INVOIC';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(161; "Process IN INVRPT"; Boolean)
        {
            Caption = 'Process IN INVRPT';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(162; "Process IN REMADV"; Boolean)
        {
            Caption = 'Process IN REMADV';
            Description = 'BEDAV CZ 10.02.16';
        }
        field(168; "Create Master Data"; Boolean)
        {
            Caption = 'Create Master Data';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(169; "EDI Export Nos."; Code[20])
        {
            Caption = 'EDI SLSRPT Export Nos.';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = "No. Series";
        }
        field(170; "Export Plan. Nos."; Code[20])
        {
            Caption = 'EDI Partner Exp. Nos.';
            Description = 'BEDAV CZ 11.02.16';
            TableRelation = "No. Series";
        }
        field(171; "Def. Return Reason Code"; Code[10])
        {
            Caption = 'Def. Return Reason Code';
            Description = '[consignment] BEDAV CZ 23.02.16';
            TableRelation = "Return Reason";
        }
        field(172; "Def. Order Type Purch. Diff"; Code[10])
        {
            Caption = 'Def. Order Type Purch. Diff';
            Description = '[consignment] BEDAV CZ 23.02.16';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
        }
        field(173; "OUT SLSRPT Immediately Export"; Boolean)
        {
            Caption = 'OUT SLSRPT Immediately Export';
            Description = 'BEDAV CZ 15.03.16';
        }
        field(174; "OUT INVRPT Immediately Export"; Boolean)
        {
            Caption = 'OUT INVRPT Immediately Export';
            Description = 'BEDAV CZ 15.03.16';
        }
        field(175; "Summarize OUT Documents"; Boolean)
        {
            Caption = 'Summarize OUT Documents';
            Description = 'BEDAV CZ 15.03.16';
        }
        field(176; "Process IN ORDERS"; Boolean)
        {
            Caption = 'Process IN ORDERS';
            Description = 'BEDAV BL 05.04.2016';
        }
        field(177; "Cancel Reason Not Avail. Qty."; Code[10])
        {
            Caption = 'Cancel Reason Not Avail. Qty.';
            Description = 'BEDAV BL 11.04.2016 (aus huber)';
            TableRelation = "BET FN Cancel Reason";
        }
        field(178; "Overwrite Purchase Prices"; Boolean)
        {
            Caption = 'Overwrite Purchase Prices';
            InitValue = true;
        }
        field(300; "Del. Date For. Error C. Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular Error C. Archiv';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(301; "Del. Date For. IN PRICAT Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(302; "Del. Date For. IN ORDRSP Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(303; "Del. Date For. IN DESADV Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(304; "Del. Date For. IN REMADV Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(305; "Del. Date For. IN SLSRPT Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(306; "Del. Date For. IN INVOICE Arch"; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(307; "Del. Date For. IN INVRPT Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'BEDAV FL 09.02.17 - Löschen Archiv Daten';
        }
        field(308; "Del. Date For. IN ORDERS Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            Description = 'beterna BL 16.03.2017';
        }
        field(309; "Storage Provider"; Enum "BET FN EDI Storage Provider")
        {
            Caption = 'Storage Provider';
        }
        field(310; "Purchase Price List Type"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Purchase Price List Type';
        }
        field(311; "Sales Price List Type"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Sales Price List Type';
        }
        field(312; "Import File Encoding"; Option)
        {
            OptionCaption = 'MS-DOS,UTF-8,UTF-16,WINDOWS';
            OptionMembers = "MS-DOS","UTF-8","UTF-16",WINDOWS;
            Caption = 'Import File Encoding';
            InitValue = "UTF-8";
        }
        field(313; "Export File Encoding"; Option)
        {
            OptionCaption = 'MS-DOS,UTF-8,UTF-16,WINDOWS';
            OptionMembers = "MS-DOS","UTF-8","UTF-16",WINDOWS;
            Caption = 'Export File Encoding';
            InitValue = "UTF-8";
        }
        field(314; "Export File Line Break"; Option)
        {
            Caption = 'Line Break in Export File';
            OptionMembers = Windows,Unix;
            OptionCaption = 'Windows (CR LF),Unix/Linux/Android (LF)';
            InitValue = "Windows";
        }
        field(315; "Export File Add BOM"; Boolean)
        {
            Caption = 'Add BOM to Export File';
            InitValue = true;

            trigger OnValidate()
            begin
                if "Export File Add BOM" then
                    Rec.TestField("Export File Encoding", Rec."Export File Encoding"::"UTF-8");
            end;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure CalcDateArchiv_EDIErrorCodes(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. Error C. Arch.", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_INPRICAT(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN PRICAT Arch.", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_INORDRSP(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN ORDRSP Arch.", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_INDESADV(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN DESADV Arch.", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_INREMADV(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN REMADV Arch.", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_INSLSRPT(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN SLSRPT Arch.", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_ININVOICE(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN INVOICE Arch", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_INSINVRPT(): Date
    begin
        // BEDAV FL 09.02.17...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN INVRPT Arch.", Today()));
        // ...BEDAV FL 09.02.17
    end;

    procedure CalcDateArchiv_INORDERS(): Date
    begin
        // beterna BL 16.03.2017 ...
        if not Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN ORDERS Arch.", Today()));
        // ... beterna BL 16.03.2017
    end;

    internal procedure SetABSSharedKeyImport(ABSSharedKeyImport: Text)
    var
        ABSSharedKeyImportSecretText: SecretText;
    begin
        IsolatedStorage.Set('EDI-ABSSharedKeyImport', ABSSharedKeyImport, DataScope::Module);
        ABSSharedKeyImportSecretText := Format(ABSSharedKeyImport);
        IsolatedStorage.Set('EDI-ABSSharedKeyImportSecretText', ABSSharedKeyImportSecretText, DataScope::Module);
    end;

    internal procedure SetABSSAStoken(ABSSAStoken: Text)
    begin
        IsolatedStorage.Set('EDI-ABSSAStoken', ABSSAStoken, DataScope::Module);
    end;

    internal procedure SetABSSharedKeyImportTest(ABSSharedKeyImportTest: Text)
    var
        ABSSharedKeyImportTestSecretText: SecretText;
    begin
        IsolatedStorage.Set('EDI-ABSSharedKeyImportTest', ABSSharedKeyImportTest, DataScope::Module);
        ABSSharedKeyImportTestSecretText := Format(ABSSharedKeyImportTest);
        IsolatedStorage.Set('EDI-ABSSharedKeyImportTestSecretText', ABSSharedKeyImportTestSecretText, DataScope::Module);
    end;

    internal procedure SetABSSAStokenTest(ABSSAStokenTest: Text)
    begin
        IsolatedStorage.Set('EDI-ABSSAStokenTest', ABSSAStokenTest, DataScope::Module);
    end;

    procedure GetABSSharedKeyImport(): Text
    var
        ABSSharedKeyImport: Text;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImport', DataScope::Module, ABSSharedKeyImport) then
            exit(ABSSharedKeyImport);
    end;

    procedure GetABSSAStoken(): Text
    var
        ABSSAStoken: Text;
    begin
        if IsolatedStorage.Get('EDI-ABSSAStoken', DataScope::Module, ABSSAStoken) then
            exit(ABSSAStoken);
    end;

    procedure GetABSSharedKeyImportTest(): Text
    var
        ABSSharedKeyImportTest: Text;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImportTest', DataScope::Module, ABSSharedKeyImportTest) then
            exit(ABSSharedKeyImportTest);
    end;

    procedure GetABSSAStokenTest(): Text
    var
        ABSSAStokenTest: Text;
    begin
        if IsolatedStorage.Get('EDI-ABSSAStokenTest', DataScope::Module, ABSSAStokenTest) then
            exit(ABSSAStokenTest);
    end;

    procedure GetABSSharedKeyImportSecretText(): SecretText
    var
        ABSSharedKeyImport: SecretText;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImportSecretText', DataScope::Module, ABSSharedKeyImport) then
            exit(ABSSharedKeyImport);
    end;

    procedure GetABSSharedKeyImportTestSecretText(): SecretText
    var
        ABSSharedKeyImportTest: SecretText;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImportTestSecretText', DataScope::Module, ABSSharedKeyImportTest) then
            exit(ABSSharedKeyImportTest);
    end;
}