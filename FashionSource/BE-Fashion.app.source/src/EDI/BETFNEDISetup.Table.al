/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079440 "BET FN EDI Setup"
{
    Caption = 'EDI Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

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
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(6; "Journal Name"; Code[10])
        {
            Caption = 'Journal Name';
            TableRelation = "Res. Journal Batch".Name;
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(7; "Jounal Template Neg. Adj."; Code[10])
        {
            Caption = 'Jounal Template Neg. Adj.';
            TableRelation = "Res. Journal Template";
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(8; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(11; "Windows Version Import Client"; Option)
        {
            Caption = 'Windows Version Import Client';
            OptionCaption = 'XP,2000';
            OptionMembers = XP,"2000";
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(20; "OUT PRICAT-Nos."; Code[20])
        {
            Caption = 'OUT PRICAT-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT PRICAT number series.';
        }
        field(21; "OUT ORDERS-Nos."; Code[20])
        {
            Caption = 'OUT ORDERS-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT ORDERS number series.';
        }
        field(30; "Event Nos."; Code[20])
        {
            Caption = 'Event Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Event number series.';
        }
        field(31; "IN ORDERS-Nos."; Code[20])
        {
            Caption = 'IN ORDERS-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN ORDERS number series.';
        }
        field(33; "IN SLSRPT-Nos."; Code[20])
        {
            Caption = 'IN SLSRPT-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN SLSRPT number series.';
        }
        field(34; "IN ORDRSP-Nos."; Code[20])
        {
            Caption = 'IN ORDRSP-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN ORDRSP number series.';
        }
        field(35; "IN INVRPT-Nos."; Code[20])
        {
            Caption = 'IN INVRPT-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN INVRPT number series.';
        }
        field(36; "OUT INVRPT Full Export-Nos."; Code[20])
        {
            Caption = 'OUT INVRPT Full Export-Nos.';
            TableRelation = "No. Series";
            ObsoleteState = Removed;
            ObsoleteReason = '#31911 Pending - field will be removed.';
            ObsoleteTag = '24.1';
            ToolTip = 'Specifies the OUT INVRPT Full Export number series.';
        }
        #region ABS productive
        field(40; "ABS Shared Key"; Text[100])
        {
            Caption = 'ABS Shared Key Import';
            ExtendedDatatype = Masked;
            ObsoleteState = Removed;
            ObsoleteReason = '#25413 Removed - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';
            ToolTip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
        }
        field(52; "ABS Shared Access Signature"; Text[1024])
        {
            Caption = 'ABS SAS-token';
            ExtendedDatatype = Masked;
            ObsoleteState = Removed;
            ObsoleteReason = '#25413 Removed - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';
            ToolTip = 'Specifies the SAS-Token (account level).';
        }
        field(41; "ABS StgAcc."; Text[50])
        {
            Caption = 'ABS Storage Account Import';
            ToolTip = 'Specifies the azure blob storage account on which EDI-files to be processed are made available.';
        }
        field(42; "ABS StgCnt. Import"; Text[50])
        {
            Caption = 'ABS Storage Container Import';
            ToolTip = 'Specifies the azure blob storage container on which EDI-files to be processed are made available.';
        }
        field(43; "ABS StgCnt. Import Archive"; Text[50])
        {
            Caption = 'ABS Storage Container Import Archive';
            ToolTip = 'Specifies the azure blob storage container where processed EDI-files will be archived.';
        }
        field(44; "ABS StgCnt. Export"; Text[50])
        {
            Caption = 'ABS Storage Container Export';
            ToolTip = 'Specifies the azure blob storage container where exported EDI-files will be provided.';
        }
        field(45; "ABS StgCnt. Export Archive"; Text[50])
        {
            Caption = 'ABS Storage Container Export Archive';
            ToolTip = 'Specifies the azure blob storage container where exported EDI-files will be archived.';
        }
        field(54; "ABS SAS Expiry Date"; DateTime)
        {
            Caption = 'ABS SAS Expiry Date';
            ToolTip = 'Specifies the azure blob storage sas-token expiry date.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35642 Pending removal - field will be removed not needed for AZ shared access signature.';
            ObsoleteTag = '25.2';
        }
        #endregion
        #region ABS test
        field(46; "ABS Shared Key Test"; Text[100])
        {
            Caption = 'ABS Shared Key Import Test';
            ExtendedDatatype = Masked;
            ObsoleteState = Removed;
            ObsoleteReason = '#25413 Removed - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';
            ToolTip = 'Specifies the azure blob storage shared key for the storage account that is used for EDI-files.';
        }
        field(47; "ABS StgAcc. Test"; Text[50])
        {
            Caption = 'ABS Storage Account Import Test';
            ToolTip = 'Specifies the azure blob storage account on which EDI-files to be processed are made available.';
        }
        field(48; "ABS StgCnt. Import Test"; Text[50])
        {
            Caption = 'ABS Storage Container Import Test';
            ToolTip = 'Specifies the azure blob storage account on which EDI-files to be processed are made available.';
        }
        field(49; "ABS StgCnt. Imp. Archive Test"; Text[50])
        {
            Caption = 'ABS Storage Container Import Archive Test';
            ToolTip = 'Specifies the azure blob storage container where processed EDI-files will be archived.';
        }
        field(50; "ABS StgCnt. Export Test"; Text[50])
        {
            Caption = 'ABS Storage Container Export Test';
            ToolTip = 'Specifies the azure blob storage container where exported EDI-files will be provided.';
        }
        field(51; "ABS StgCnt. Exp. Archive Test"; Text[50])
        {
            Caption = 'ABS Storage Container Export Archive Test';
            ToolTip = 'Specifies the azure blob storage container where exported EDI-files will be archived.';
        }
        field(53; "ABS Shared Access Sign. Test"; Text[1024])
        {
            Caption = 'ABS SAS-token test';
            ExtendedDatatype = Masked;
            ObsoleteState = Removed;
            ObsoleteReason = '#25413 Removed - field will be removed and replaced with Isolated Storage.';
            ObsoleteTag = '22.0';
            ToolTip = 'Specifies the SAS-Token (account level) for the test system.';
        }
        field(55; "ABS SAS Expiry Date Test"; DateTime)
        {
            Caption = 'ABS SAS Expiry Date Test';
            ToolTip = 'Specifies the azure blob storage sas-token expiry date for the test system.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35642 Pending removal - field will be removed not needed for AZ shared access signature.';
            ObsoleteTag = '25.2';
        }
        #endregion
        field(74; "Days Tolerance Delivery"; Integer)
        {
            Caption = 'BTE Days Tolerance Delivery';
            ToolTip = 'Specifies the number of Tolerance Days for Delivery.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(75; "No.-Series Order"; Code[20])
        {
            Caption = 'No.-Series Order';
            TableRelation = "No. Series";
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(76; "No.-Series Purchase Credit"; Code[20])
        {
            Caption = 'No.-Series Purchase Credit Memo';
            TableRelation = "No. Series";
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(77; "INVRPT Error Journal Name"; Code[20])
        {
            Caption = 'INVRPT Error Journal Name';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(101; "SLSRPT Jounal Template"; Code[10])
        {
            Caption = 'SLSRPT Jounal Template';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the SLSRPT Jounal Template.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(102; "SLSRPT Journal Name"; Code[10])
        {
            Caption = 'SLSRPT Journal Name';
            TableRelation = if ("SLSRPT Jounal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("SLSRPT Jounal Template"))
            else
            if ("SLSRPT Jounal Template" = const('')) "Item Journal Batch".Name;
            ToolTip = 'Specifies the SLSRPT Journal Name.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(103; "SLSRPT Failure Journal Name"; Code[10])
        {
            Caption = 'SLSRPT Failure Journal Name';
            TableRelation = if ("SLSRPT Jounal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("SLSRPT Jounal Template"))
            else
            if ("SLSRPT Jounal Template" = const('')) "Item Journal Batch".Name;
            ToolTip = 'Specifies the SLSRPT Failure Journal Name.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(104; "PRICAT Message Name"; Text[6])
        {
            Caption = 'PRICAT Message Name';
            ToolTip = 'Specifies the PRICAT Message Name.';
        }
        field(105; "ORDERS Message name"; Text[6])
        {
            Caption = 'ORDERS Message name';
            ToolTip = 'Specifies the ORDERS Message name.';
        }
        field(106; Separator; Text[1])
        {
            Caption = 'Separator';
            ToolTip = 'Specifies the separator in csv-files.';
        }
        field(108; "ORDRSP Message name"; Text[6])
        {
            Caption = 'ORDRSP Message name';
            ToolTip = 'Specifies the ORDRSP Message name.';
        }
        field(109; "OUT ORDRSP-Nos."; Code[20])
        {
            Caption = 'OUT ORDRSP-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT ORDRSP number series.';
        }
        field(110; "OUT DESADV-Nos."; Code[20])
        {
            Caption = 'OUT DESADV-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT DESADV number series.';
        }
        field(111; "DESADV Message name"; Text[6])
        {
            Caption = 'DESADV Message name';
            ToolTip = 'Specifies the DESADV Message name.';
        }
        field(112; "OUT INVOIC-Nos."; Code[20])
        {
            Caption = 'OUT INVOIC-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT INVOIC number series.';
        }
        field(113; "INVOIC Message name"; Text[6])
        {
            Caption = 'INVOIC Message name';
            ToolTip = 'Specifies the INVOIC Message name.';
        }
        field(114; "SLSRPT Message name"; Text[6])
        {
            Caption = 'SLSRPT Message name';
            ToolTip = 'Specifies the SLSRPT Message name.';
        }
        field(115; "LCY Code ISO"; Code[3])
        {
            Caption = 'LCY Code';
            ToolTip = 'Specifies the local currency code using the ISO-format.';
        }
        field(116; "INVRPT Message name"; Text[6])
        {
            Caption = 'INVRPT Message name';
            ToolTip = 'Specifies the INVRPT Message name.';
        }
        field(117; "IN PRICAT-Nos."; Code[20])
        {
            Caption = 'IN PRICAT-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN PRICAT number series.';
        }
        field(118; "IN DESADV-Nos."; Code[20])
        {
            Caption = 'IN DESADV-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN DESADV number series.';
        }
        field(119; "OUT SLSRPT-Nos."; Code[20])
        {
            Caption = 'OUT SLSRPT-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT SLSRPT number series.';
        }
        field(120; "IN INVOIC-Nos."; Code[20])
        {
            Caption = 'IN INVOIC-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN INVOIC number series.';
        }
        field(121; "OUT INVRPT-Nos."; Code[20])
        {
            Caption = 'OUT INVRPT-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT INVRPT number series.';
        }
        field(122; "Freight Charge Sign"; Code[10])
        {
            Caption = 'Freight Charge Sign';
            TableRelation = "BET FN EDI Charge Sign";
            ToolTip = 'Specifies the Freight Charge Sign.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(123; "Packaging Charge Sign"; Code[10])
        {
            Caption = 'Packaging Charge Sign';
            TableRelation = "BET FN EDI Charge Sign";
            ToolTip = 'Specifies the Packaging Charge Sign.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(124; "Freight Item Charge"; Code[20])
        {
            Caption = 'Freight Item Charge';
            TableRelation = "Item Charge";
            ToolTip = 'Specifies the Freight Item Charge.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(125; "Packaging Item Charge"; Code[20])
        {
            Caption = 'Packaging Item Charge';
            TableRelation = "Item Charge";
            ToolTip = 'Specifies the Packaging Item Charge.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(126; "Discount Charge Sign"; Code[10])
        {
            Caption = 'Discount Charge Sign';
            TableRelation = "BET FN EDI Charge Sign";
            ToolTip = 'Specifies the Discount Charge Sign.';
        }
        field(127; "OUT DESADV Source Type"; Option)
        {
            Caption = 'OUT DESADV Source Type';
            OptionCaption = 'Sales Shipment,Posted Warehouse Shipment,Purchase Return Shipment';
            OptionMembers = "Sales Shipment","Posted Warehouse Shipment","Purchase Return Shipment";
            ToolTip = 'Specifies the OUT DESADV Source Type.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37921 Pending - Replaced by enum: use OUT DESADV SourceType instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
        }
        field(1270; "OUT DESADV SourceType"; Enum "BET FN EDI OUTDESADV SrcTyp.")
        {
            Caption = 'OUT DESADV Source Type';
            ToolTip = 'Specifies the OUT DESADV Source Type.';
        }
        field(128; "Check BTE Key Sequence"; Boolean)
        {
            Caption = 'Check BTE Key Sequence';
            ToolTip = 'Specifies if the BTE Key Sequence will be checked.';
        }
        field(129; "Resource Freight"; Code[20])
        {
            Caption = 'Resource Freight';
            TableRelation = Resource;
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(130; "INVRPT Journal Template"; Code[10])
        {
            Caption = 'INVRPT Jounal Template';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the INVRPT Journal Template.';
        }
        field(131; "INVRPT Journal Name"; Code[10])
        {
            Caption = 'INVRPT Journal Name';
            TableRelation = if ("INVRPT Journal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("INVRPT Journal Template"))
            else
            if ("INVRPT Journal Template" = const('')) "Item Journal Batch".Name;
            ToolTip = 'Specifies the INVRPT Journal Name.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(132; "INVRPT Transfer Document Type"; Code[3])
        {
            Caption = 'INVRPT Transfer Document Type';
            ToolTip = 'Specifies the INVRPT Transfer Document Type.';
        }
        field(133; "INVRPT Inventory Document Type"; Code[3])
        {
            Caption = 'INVRPT Inventory Document Type';
            ToolTip = 'Specifies the INVRPT Inventory Document Type.';
        }
        field(134; "INVRPT Trans. Journal Template"; Code[10])
        {
            Caption = 'INVRPT Trans. Jounal Template';
            TableRelation = "Item Journal Template";
            ToolTip = 'Specifies the INVRPT Transfer Journal Template.';
        }
        field(135; "INVRPT Trans. Journal Name"; Code[10])
        {
            Caption = 'INVRPT Trans. Journal Name';
            TableRelation = if ("INVRPT Trans. Journal Template" = filter(<> '')) "Item Journal Batch".Name where("Journal Template Name" = field("INVRPT Trans. Journal Template"))
            else
            if ("INVRPT Trans. Journal Template" = const('')) "Item Journal Batch".Name;
            ToolTip = 'Specifies the INVRPT Transfer Journal Name.';
        }
        field(140; "Create Dep.-Order from DESADV"; Boolean)
        {
            Caption = 'Create Dep.-Order from DESADV';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(141; "OUT DESADV Immediately Export"; Boolean)
        {
            Caption = 'OUT DESADV Immediately Export';
            ToolTip = 'Specifies if an outgoing DESADV is exported immediately.';
        }
        field(142; "OUT INVOIC Immediately Export"; Boolean)
        {
            Caption = 'OUT INVOIC Immediately Export';
            ToolTip = 'Specifies if an outgoing INVOIC is exported immediately.';
        }
        field(143; "OUT ORDRSP Immediately Export"; Boolean)
        {
            Caption = 'OUT ORDRSP Immediately Export';
            ToolTip = 'Specifies if an outgoing ORDRSP is exported immediately.';
        }
        field(144; "OUT PRICAT Immediately Export"; Boolean)
        {
            Caption = 'OUT PRICAT Immediately Export';
            ToolTip = 'Specifies if an outgoing PRICAT is exported immediately.';
        }
        field(145; "OUT ORDERS Immediately Export"; Boolean)
        {
            Caption = 'OUT ORDERS Immediately Export';
            ToolTip = 'Specifies if an outgoing ORDERS is exported immediately.';
        }
        field(146; "Order Type Consignation"; Code[10])
        {
            Caption = 'Order Type Consignation';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Order Type for consignation documents.';
        }
        field(147; "Return Reason Consignation"; Code[10])
        {
            Caption = 'Return Reason Consignation';
            TableRelation = "Return Reason";
            ToolTip = 'Specifies the Return Reason for Consignation.';
        }
        field(148; "DESADV Return Receipt Flag"; Code[20])
        {
            Caption = 'DESADV Return Receipt Flag';
            ToolTip = 'Specifies the DESADV Return Receipt Flag.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(149; "EDI external address"; Code[20])
        {
            Caption = 'EDI external address';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the external EDI address.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(150; "Default EDI Order Type"; Code[10])
        {
            Caption = 'Default EDI Order Type';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Default EDI Order Type.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(151; "REMADV Message Name"; Text[6])
        {
            Caption = 'REMADV Message Name';
            ToolTip = 'Specifies the REMADV Message Name.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37394 Pending - IN REMADV message will be ommited from the system';
            ObsoleteTag = '25.5';
        }
        field(152; "IN REMADV-Nos."; Code[20])
        {
            Caption = 'IN REMADV-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the IN REMADV number series.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37394 Pending - IN REMADV message will be ommited from the system';
            ObsoleteTag = '25.5';
        }
        field(153; "OUT RECADV-Nos."; Code[20])
        {
            Caption = 'OUT RECADV-Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the OUT RECADV number series.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
            ObsoleteTag = '25.5';
        }
        field(154; "RECADV Message name"; Text[6])
        {
            Caption = 'RECADV Message name';
            ToolTip = 'Specifies the RECADV Message name.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37393 Pending - OUT RECADV message will be omitted from the system.';
            ObsoleteTag = '25.5';
        }
        field(156; "Process IN PRICAT"; Boolean)
        {
            Caption = 'Process IN PRICAT';
            ToolTip = 'Specifies if incoming PRICAT-Documents will be processed.';
        }
        field(157; "Process IN ORDRSP"; Boolean)
        {
            Caption = 'Process IN ORDRSP';
            ToolTip = 'Specifies if incoming ORDRSP-Documents will be processed.';
        }
        field(158; "Process IN DESADV"; Boolean)
        {
            Caption = 'Process IN DESADV';
            ToolTip = 'Specifies if incoming DESADV-Documents will be processed.';
        }
        field(159; "Process IN SLSRPT"; Boolean)
        {
            Caption = 'Process IN SLSRPT';
            ToolTip = 'Specifies if incoming SLSRPT-Documents will be processed.';
        }
        field(160; "Process IN INVOIC"; Boolean)
        {
            Caption = 'Process IN INVOIC';
            ToolTip = 'Specifies if incoming INVOIC-Documents will be processed.';
        }
        field(161; "Process IN INVRPT"; Boolean)
        {
            Caption = 'Process IN INVRPT';
            ToolTip = 'Specifies if incoming INVRPT-Documents will be processed.';
        }
        field(162; "Process IN REMADV"; Boolean)
        {
            Caption = 'Process IN REMADV';
            ObsoleteState = Pending;
            ObsoleteReason = '#37394 Pending - IN REMADV message will be ommited from the system';
            ObsoleteTag = '25.5';
        }
        field(168; "Create Master Data"; Boolean)
        {
            Caption = 'Create Master Data';
            ToolTip = 'Specifies if master data will be created from EDI-documents.';
        }
        field(169; "EDI Export Nos."; Code[20])
        {
            Caption = 'EDI SLSRPT Export Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the EDI Export number series.';
        }
        field(170; "Export Plan. Nos."; Code[20])
        {
            Caption = 'EDI Partner Exp. Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Export Planning number series.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37398 Pending - no longer needed';
            ObsoleteTag = '25.5';
        }
        field(171; "Def. Return Reason Code"; Code[10])
        {
            Caption = 'Def. Return Reason Code';
            TableRelation = "Return Reason";
            ToolTip = 'Specifies the default Return Reason Code.';
        }
        field(172; "Def. Order Type Purch. Diff"; Code[10])
        {
            Caption = 'Def. Order Type Purch. Diff';
            TableRelation = "BET FN Order Type".Code where(Type = const(Purchase));
            ToolTip = 'Specifies the default Order Type that is used for Purchase Differences.';
        }
        field(173; "OUT SLSRPT Immediately Export"; Boolean)
        {
            Caption = 'OUT SLSRPT Immediately Export';
            ToolTip = 'Specifies if an outgoing SLSRPT is exported immediately.';
        }
        field(174; "OUT INVRPT Immediately Export"; Boolean)
        {
            Caption = 'OUT INVRPT Immediately Export';
            ToolTip = 'Specifies if an outgoing INVRPT is exported immediately.';
        }
        field(175; "Summarize OUT Documents"; Boolean)
        {
            Caption = 'Summarize OUT Documents';
            ToolTip = 'Specifies if outgoing documents will be summarized.';
        }
        field(176; "Process IN ORDERS"; Boolean)
        {
            Caption = 'Process IN ORDERS';
            ToolTip = 'Specifies if incoming ORDER-Documents will be processed.';
        }
        field(177; "Cancel Reason Not Avail. Qty."; Code[10])
        {
            Caption = 'Cancel Reason Not Avail. Qty.';
            TableRelation = "BET FN Cancel Reason";
            ToolTip = 'Specifies the Cancel Reason for not available quantity.';
        }
        field(178; "Overwrite Purchase Prices"; Boolean)
        {
            Caption = 'Overwrite Purchase Prices';
            InitValue = true;
            ToolTip = 'Specifies if purchase prices are going to be overwritten after processing IN PRICAT.';
        }
        field(300; "Del. Date For. Error C. Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular Error C. Archiv';
            ToolTip = 'Specifies the Date Formular';
        }
        field(301; "Del. Date For. IN PRICAT Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date for the IN PRICAT-archive.';
        }
        field(302; "Del. Date For. IN ORDRSP Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date.';
        }
        field(303; "Del. Date For. IN DESADV Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date.';
        }
        field(304; "Del. Date For. IN REMADV Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37394 Pending - IN REMADV message will be ommited from the system';
            ObsoleteTag = '25.5';
        }
        field(305; "Del. Date For. IN SLSRPT Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date.';
        }
        field(306; "Del. Date For. IN INVOICE Arch"; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date.';
        }
        field(307; "Del. Date For. IN INVRPT Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date.';
        }
        field(308; "Del. Date For. IN ORDERS Arch."; DateFormula)
        {
            Caption = 'Delete Date Formular';
            ToolTip = 'Specifies the Deletion Date.';
        }
        field(309; "Storage Provider"; Enum "BET FN EDI Storage Provider")
        {
            Caption = 'Storage Provider';
            ToolTip = 'Specifies the Storage Provider.';
        }
        field(310; "Purchase Price List Type"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Purchase Price List Type';
            ToolTip = 'Specifies which price list is used when a purchase price is created from an IN PRICAT-document.';
        }
        field(311; "Sales Price List Type"; Enum "BET FN Item Creation Pr Lt Typ")
        {
            Caption = 'Sales Price List Type';
            ToolTip = 'Specifies which price list is used when a sales price is created from an IN PRICAT-document.';
        }
        field(312; "Import File Encoding"; Option)
        {
            OptionCaption = 'MS-DOS,UTF-8,UTF-16,WINDOWS';
            OptionMembers = "MS-DOS","UTF-8","UTF-16",WINDOWS;
            Caption = 'Import File Encoding';
            InitValue = "UTF-8";
            ToolTip = 'Specifies the encoding of the import file';
            ObsoleteState = Pending;
            ObsoleteReason = '#37882 Pending - Replaced by enum: use ImportFileEncoding instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
        }
        field(3120; ImportFileEncoding; Enum "BET FN EDI File Encoding")
        {
            Caption = 'Import File Encoding';
            InitValue = "UTF-8";
            ToolTip = 'Specifies the encoding of the import file';
        }
        field(313; "Export File Encoding"; Option)
        {
            OptionCaption = 'MS-DOS,UTF-8,UTF-16,WINDOWS';
            OptionMembers = "MS-DOS","UTF-8","UTF-16",WINDOWS;
            Caption = 'Export File Encoding';
            InitValue = "UTF-8";
            ToolTip = 'Specifies the encoding of the export file.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37882 Pending - Replaced by enum: use ExportFileEncoding instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
        }
        field(3130; ExportFileEncoding; Enum "BET FN EDI File Encoding")
        {
            Caption = 'Export File Encoding';
            InitValue = "UTF-8";
            ToolTip = 'Specifies the encoding of the export file';
        }
        field(314; "Export File Line Break"; Option)
        {
            Caption = 'Line Break in Export File';
            OptionMembers = Windows,Unix;
            OptionCaption = 'Windows (CR LF),Unix/Linux/Android (LF)';
            InitValue = "Windows";
            ToolTip = 'Specifies which line break type (windows-style/unix-style) is used in the export file.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37883 Pending - Replaced by enum: use ExportFileLineBreak instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
        }
        field(3140; ExportFileLineBreak; Enum "BET FN EDI File Line Break")
        {
            Caption = 'Line Break in Export File';
            ToolTip = 'Specifies which line break type (windows-style/unix-style) is used in the export file.';
            InitValue = "Windows";
        }
        field(315; "Export File Add BOM"; Boolean)
        {
            Caption = 'Add BOM to Export File';
            InitValue = true;
            ToolTip = 'Specifies if a byte order mark is added to the export file. This requires utf8-encoding';
            trigger OnValidate()
            begin
                if "Export File Add BOM" then
                    Rec.TestField("ExportFileEncoding", Rec."ExportFileEncoding"::"UTF-8");
            end;
        }
        field(316; "OUT INVRPT without Entries"; Boolean)
        {
            Caption = 'Full OUT INVRPT without Entries';
            ToolTip = 'Specifies if full OUT INVRPT messages will be created and exported without creating OUT INVRPT Entries and EDI Export Documents in the process.';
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

    var
        EDIABSSAStokenTestTok: Label 'EDI-ABSSAStokenTest', Locked = true;
        EDIABSSharedKeyImportTestSecretTextTok: Label 'EDI-ABSSharedKeyImportTestSecretText', Locked = true;
        EDIABSSAStokenTok: Label 'EDI-ABSSAStoken', Locked = true;
        EDIABSSharedKeyImportSecretTextTok: Label 'EDI-ABSSharedKeyImportSecretText', Locked = true;

    procedure CalcDateArchiv_EDIErrorCodes(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. Error C. Arch.", Today()));
    end;

    procedure CalcDateArchiv_INPRICAT(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN PRICAT Arch.", Today()));
    end;

    procedure CalcDateArchiv_INORDRSP(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN ORDRSP Arch.", Today()));
    end;

    procedure CalcDateArchiv_INDESADV(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN DESADV Arch.", Today()));
    end;

    [Obsolete('#37394 Pending removal - IN REMADV message will be ommited from the system', '25.5')]
    procedure CalcDateArchiv_INREMADV(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN REMADV Arch.", Today()));
    end;

    procedure CalcDateArchiv_INSLSRPT(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN SLSRPT Arch.", Today()));
    end;

    procedure CalcDateArchiv_ININVOICE(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN INVOICE Arch", Today()));
    end;

    procedure CalcDateArchiv_INSINVRPT(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN INVRPT Arch.", Today()));
    end;

    procedure CalcDateArchiv_INORDERS(): Date
    begin
        if not this.Get() then
            exit(0D);

        exit(CalcDate("Del. Date For. IN ORDERS Arch.", Today()));
    end;

    [NonDebuggable]
    internal procedure SetABSSharedKeyImport(ABSSharedKeyImport: Text)
    var
        ABSSharedKeyImportSecretText: SecretText;
    begin
        ABSSharedKeyImportSecretText := Format(ABSSharedKeyImport);
        IsolatedStorage.Set(this.EDIABSSharedKeyImportSecretTextTok, ABSSharedKeyImportSecretText, DataScope::Module);
    end;

    [NonDebuggable]
    internal procedure SetABSSAStoken(ABSSAStoken: Text)
    var
        ABSSAStokenSecretText: SecretText;
    begin
        ABSSAStokenSecretText := Format(ABSSAStoken);
        IsolatedStorage.Set(this.EDIABSSAStokenTok, ABSSAStokenSecretText, DataScope::Module);
    end;

    [NonDebuggable]
    internal procedure SetABSSharedKeyImportTest(ABSSharedKeyImportTest: Text)
    var
        ABSSharedKeyImportTestSecretText: SecretText;
    begin
        ABSSharedKeyImportTestSecretText := Format(ABSSharedKeyImportTest);
        IsolatedStorage.Set(this.EDIABSSharedKeyImportTestSecretTextTok, ABSSharedKeyImportTestSecretText, DataScope::Module);
    end;

    [NonDebuggable]
    internal procedure SetABSSAStokenTest(ABSSAStokenTest: Text)
    var
        ABSSAStokenTestSecretText: SecretText;
    begin
        ABSSAStokenTestSecretText := Format(ABSSAStokenTest);
        IsolatedStorage.Set(this.EDIABSSAStokenTestTok, ABSSAStokenTestSecretText, DataScope::Module);
    end;

    [Obsolete('#35642 Pending removal - use GetABSSharedKeyImportSecret()', '25.2')]
    [NonDebuggable]
    procedure GetABSSharedKeyImport(): Text
    var
        ABSSharedKeyImport: Text;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImport', DataScope::Module, ABSSharedKeyImport) then
            exit(ABSSharedKeyImport);
    end;

    [NonDebuggable]
    procedure GetABSSharedKeyImportSecret(): SecretText
    var
        ABSSharedKeyImport: SecretText;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImport', DataScope::Module, ABSSharedKeyImport) then
            exit(ABSSharedKeyImport);
    end;

    [Obsolete('#35642 Pending removal - use GetABSTokenSecret()', '25.2')]
    [NonDebuggable]
    procedure GetABSSAStoken(): Text
    var
        ABSSAStoken: Text;
    begin
        if IsolatedStorage.Get(this.EDIABSSAStokenTok, DataScope::Module, ABSSAStoken) then
            exit(ABSSAStoken);
    end;

    [NonDebuggable]
    procedure GetABSSAStokenSecret(): SecretText
    var
        ABSSAStoken: SecretText;
    begin
        if IsolatedStorage.Get(this.EDIABSSAStokenTok, DataScope::Module, ABSSAStoken) then
            exit(ABSSAStoken);
    end;

    [Obsolete('#35642 Pending removal - use GetABSSharedKeyImportTestSecret()', '25.2')]
    [NonDebuggable]
    procedure GetABSSharedKeyImportTest(): Text
    var
        ABSSharedKeyImportTest: Text;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImportTest', DataScope::Module, ABSSharedKeyImportTest) then
            exit(ABSSharedKeyImportTest);
    end;

    [NonDebuggable]
    procedure GetABSSharedKeyImportTestSecret(): SecretText
    var
        ABSSharedKeyImportTest: SecretText;
    begin
        if IsolatedStorage.Get('EDI-ABSSharedKeyImportTest', DataScope::Module, ABSSharedKeyImportTest) then
            exit(ABSSharedKeyImportTest);
    end;

    [Obsolete('#35642 Pending removal - use GetABSSAStokenTestSecret()', '25.2')]
    [NonDebuggable]
    procedure GetABSSAStokenTest(): Text
    var
        ABSSAStokenTest: Text;
    begin
        if IsolatedStorage.Get(this.EDIABSSAStokenTestTok, DataScope::Module, ABSSAStokenTest) then
            exit(ABSSAStokenTest);
    end;

    [NonDebuggable]
    procedure GetABSSAStokenTestSecret(): SecretText
    var
        ABSSAStokenTest: SecretText;
    begin
        if IsolatedStorage.Get(this.EDIABSSAStokenTestTok, DataScope::Module, ABSSAStokenTest) then
            exit(ABSSAStokenTest);
    end;

    [NonDebuggable]
    procedure GetABSSharedKeyImportSecretText(): SecretText
    var
        ABSSharedKeyImport: SecretText;
    begin
        if IsolatedStorage.Get(this.EDIABSSharedKeyImportSecretTextTok, DataScope::Module, ABSSharedKeyImport) then
            exit(ABSSharedKeyImport);
    end;

    [NonDebuggable]
    procedure GetABSSharedKeyImportTestSecretText(): SecretText
    var
        ABSSharedKeyImportTest: SecretText;
    begin
        if IsolatedStorage.Get(this.EDIABSSharedKeyImportTestSecretTextTok, DataScope::Module, ABSSharedKeyImportTest) then
            exit(ABSSharedKeyImportTest);
    end;

    [NonDebuggable]
    internal procedure DeleteABSSAStokenSecret(): Boolean
    begin
        if IsolatedStorage.Contains(this.EDIABSSAStokenTok, DataScope::Module) then
            exit(IsolatedStorage.Delete(this.EDIABSSAStokenTok, DataScope::Module))
        else
            exit(true);
    end;

    [NonDebuggable]
    internal procedure DeleteABSSAStokenTestSecret(): Boolean
    begin
        if IsolatedStorage.Contains(this.EDIABSSAStokenTestTok, DataScope::Module) then
            exit(IsolatedStorage.Delete(this.EDIABSSAStokenTestTok, DataScope::Module))
        else
            exit(true);
    end;

    [NonDebuggable]
    internal procedure DeleteABSSharedKeyImportSecretText(): Boolean
    begin
        if IsolatedStorage.Contains(this.EDIABSSharedKeyImportSecretTextTok, DataScope::Module) then
            exit(IsolatedStorage.Delete(this.EDIABSSharedKeyImportSecretTextTok, DataScope::Module))
        else
            exit(true);
    end;

    [NonDebuggable]
    internal procedure DeleteABSSharedKeyImportTestSecretText(): Boolean
    begin
        if IsolatedStorage.Contains(this.EDIABSSharedKeyImportTestSecretTextTok, DataScope::Module) then
            exit(IsolatedStorage.Delete(this.EDIABSSharedKeyImportTestSecretTextTok, DataScope::Module))
        else
            exit(true);
    end;
}