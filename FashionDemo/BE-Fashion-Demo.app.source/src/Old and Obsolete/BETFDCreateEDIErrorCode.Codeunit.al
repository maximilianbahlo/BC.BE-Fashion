#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594453 "BET FD Create EDI Error Code"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateEDIErrorCodes();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo error codes
    /// </summary>
    /// <param name="BETFNEDIErrorCodes"></param>
    /// <param name="ErrorCode"></param>
    /// <param name="MessageType"></param>
    /// <param name="Description"></param>
    local procedure CreateErrorCode(var BETFNEDIErrorCodes: Record "BET FN EDI Error Codes"; ErrorCode: Code[10]; MessageType: Enum "BET FN EDI Error Msg. Type"; Description: Text[250])
    begin
        BETFNEDIErrorCodes.Init();
        BETFNEDIErrorCodes."Error Code" := ErrorCode;
        BETFNEDIErrorCodes."Message Type" := MessageType;
        BETFNEDIErrorCodes."Error Description" := Description;
        // BETFNEDIErrorCodes.Insert();
    end;

    /// <summary>
    /// Creates fashion EDI error codes
    /// </summary>
    local procedure CreateEDIErrorCodes()
    var
        BETFNEDIErrorCodes: Record "BET FN EDI Error Codes";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDIErrorMessageType: Enum "BET FN EDI Error Msg. Type";
    begin
        BETFNEDIErrorCodesSetup.Get();

        //Standard Error Code
        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0001', BETFNEDIErrorMessageType::" ", 'EAN is invalid.');
        BETFNEDIErrorCodesSetup."EAN not Valid" := 'DEF0001';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0002', BETFNEDIErrorMessageType::" ", 'No internal participant number (GLN).');
        BETFNEDIErrorCodesSetup."No Internal Participant" := 'DEF0002';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0003', BETFNEDIErrorMessageType::" ", 'No EDI Partner Code.');
        BETFNEDIErrorCodesSetup."No EDI Partner" := 'DEF0003';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0004', BETFNEDIErrorMessageType::" ", 'No processing in current company.');
        BETFNEDIErrorCodesSetup."No Process" := 'DEF0004';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0005', BETFNEDIErrorMessageType::" ", 'Errors in lines.');
        BETFNEDIErrorCodesSetup."Error in Lines" := 'DEF0005';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0006', BETFNEDIErrorMessageType::" ", 'Standard error code.');
        BETFNEDIErrorCodesSetup."Default Error Code" := 'DEF0006';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0007', BETFNEDIErrorMessageType::" ", 'EAN does not exist in the system.');
        BETFNEDIErrorCodesSetup."EAN Not Existing" := 'DEF0007';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0008', BETFNEDIErrorMessageType::" ", 'Order quantity not valid.');
        BETFNEDIErrorCodesSetup."Order Quantity not Valid" := 'DEF0008';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0009', BETFNEDIErrorMessageType::" ", 'No processing by the EDI partner.');
        BETFNEDIErrorCodesSetup."No Process EDI Partner" := 'DEF0009';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0010', BETFNEDIErrorMessageType::" ", 'Model status of the Item is set to not sellable.');
        BETFNEDIErrorCodesSetup."Model Status" := 'DEF0010';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'DEF0011', BETFNEDIErrorMessageType::" ", 'Report has already been sent.');
        BETFNEDIErrorCodesSetup."Document Copy" := 'DEF0011';

        //IN PRICAT Error Code
        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0001', BETFNEDIErrorMessageType::"IN PRICAT", 'No Colour conversion.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Colour Conversion" := 'IPRI0001';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0002', BETFNEDIErrorMessageType::"IN PRICAT", 'No Item Category conversion.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Item C Conversion" := 'IPRI0002';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0003', BETFNEDIErrorMessageType::"IN PRICAT", 'No Size conversion.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Size Conversion" := 'IPRI0003';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0004', BETFNEDIErrorMessageType::"IN PRICAT", 'No Season conversion.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Season Conversion" := 'IPRI0004';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0005', BETFNEDIErrorMessageType::"IN PRICAT", 'No Brand conversion.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Brand Conversion" := 'IPRI0005';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0006', BETFNEDIErrorMessageType::"IN PRICAT", 'EAN exists but PRICAT has other vendot item no.');
        BETFNEDIErrorCodesSetup."IN PRICAT EAN Diff. V. Item No" := 'IPRI0006';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0007', BETFNEDIErrorMessageType::"IN PRICAT", 'Invalid purchase price.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Purchase Price" := 'IPRI0007';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0008', BETFNEDIErrorMessageType::"IN PRICAT", 'Invalid sales price.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Gr. Sales Price" := 'IPRI0008';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0009', BETFNEDIErrorMessageType::"IN PRICAT", 'No colour information in PRICAT line.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Colours" := 'IPRI0009';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0010', BETFNEDIErrorMessageType::"IN PRICAT", 'No Vendor Item Description.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Vendor Item Descr" := 'IPRI0010';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0011', BETFNEDIErrorMessageType::"IN PRICAT", 'No Vendor Item Number.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Vendor Item No." := 'IPRI0011';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0012', BETFNEDIErrorMessageType::"IN PRICAT", 'No customs Tariff Number');
        BETFNEDIErrorCodesSetup."IN PRICAT No Tariff Number" := 'IPRI0012';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0013', BETFNEDIErrorMessageType::"IN PRICAT", 'The Item Variant already has an unblocked EAN.');
        BETFNEDIErrorCodesSetup."IN PRICAT Item Variant Exist." := 'IPRI0013';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IPRI0014', BETFNEDIErrorMessageType::"IN PRICAT", 'Not enough Price Mgt. Lines existing.');
        BETFNEDIErrorCodesSetup."IN PRICAT No Corr. Price Der." := 'IPRI0014';

        //IN ORDRSP Error Code
        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRSP0001', BETFNEDIErrorMessageType::"IN ORDRSP", 'Not a valid Currency.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Currency Not Valid" := 'IRSP0001';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRSP0002', BETFNEDIErrorMessageType::"IN ORDRSP", 'Order Confirmation date not valid.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Date not valid" := 'IRSP0002';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRSP0003', BETFNEDIErrorMessageType::"IN ORDRSP", 'Delivery date not valid.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Ship. Date not Valid" := 'IRSP0003';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRSP0004', BETFNEDIErrorMessageType::"IN ORDRSP", 'Purchase price not valid.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Net Price not valid" := 'IRSP0004';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRSP0005', BETFNEDIErrorMessageType::"IN ORDRSP", 'Delivery date not valid.');
        BETFNEDIErrorCodesSetup."IN ORDRSP Sug. Ret. Pri. nVali" := 'IRSP0005';

        //IN DESADV Error Code
        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IDES0001', BETFNEDIErrorMessageType::"IN DESADV", 'No valid delivery note date.');
        BETFNEDIErrorCodesSetup."IN DESADV Del. Rcpt. Date nVal" := 'IDES0001';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IDES0002', BETFNEDIErrorMessageType::"IN DESADV", 'Whse. Receipt existing for delivery note.');
        BETFNEDIErrorCodesSetup."IN DESADV Existing Whse. Rcpt." := 'IDES0002';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IDES0003', BETFNEDIErrorMessageType::"IN DESADV", 'Posted Whse. receipt existing for delivery note.');
        BETFNEDIErrorCodesSetup."IN DESADV Existing Po.Wh.Rcpt." := 'IDES0003';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IDES0004', BETFNEDIErrorMessageType::"IN DESADV", 'Order date not valid.');
        BETFNEDIErrorCodesSetup."IN DESADV Order Date nVali" := 'IDES0004';

        //IN SLSRPT Error Code
        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'SRPT0001', BETFNEDIErrorMessageType::"IN SLSRPT", 'Start of sales period is invalid.');
        BETFNEDIErrorCodesSetup."IN SLSRPT S. Pd. Start n. val." := 'SRPT0001';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'SRPT0002', BETFNEDIErrorMessageType::"IN SLSRPT", 'End of sales period is invalid.');
        BETFNEDIErrorCodesSetup."IN SLSRPT S. Pd. End n. val." := 'SRPT0002';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'SRPT0003', BETFNEDIErrorMessageType::"IN SLSRPT", 'Currency code is invalid.');
        BETFNEDIErrorCodesSetup."IN SLSRPT Curr. Code n. val." := 'SRPT0003';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'SRPT0004', BETFNEDIErrorMessageType::"IN SLSRPT", 'Sales quantity not valid.');
        BETFNEDIErrorCodesSetup."IN SLSRPT Sales Quty n. val." := 'SRPT0004';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'SRPT0005', BETFNEDIErrorMessageType::"IN SLSRPT", 'Realized sales price not valid.');
        BETFNEDIErrorCodesSetup."IN SLSRPT R. Gr. S. Pr n. val." := 'SRPT0005';

        //IN INVRPT Error Code
        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0001', BETFNEDIErrorMessageType::"IN INVRPT", 'No valid recipient ID.');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid ID Receiver" := 'IRPT0001';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0002', BETFNEDIErrorMessageType::"IN INVRPT", 'Not a valid document type.');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Doc. Type" := 'IRPT0002';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0003', BETFNEDIErrorMessageType::"IN INVRPT", 'No valid phys. inventory date (Phys. Inv.).');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Dat" := 'IRPT0003';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0004', BETFNEDIErrorMessageType::"IN INVRPT", 'Not a valid phys. inv. location (Phys. Inv.).');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Loc" := 'IRPT0004';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0005', BETFNEDIErrorMessageType::"IN INVRPT", 'Not a valid ship-from location (Transfer).');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Se. Loc" := 'IRPT0005';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0006', BETFNEDIErrorMessageType::"IN INVRPT", 'Not a valid ship-to location (Transfer).');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Re. Loc" := 'IRPT0006';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0007', BETFNEDIErrorMessageType::"IN INVRPT", 'Not a valid transfer date (Transfer).');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Date" := 'IRPT0007';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0008', BETFNEDIErrorMessageType::"IN INVRPT", 'Not a valid count quantity (Phys. Inv.).');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Ph. In. Qty" := 'IRPT0008';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IRPT0009', BETFNEDIErrorMessageType::"IN INVRPT", 'Not a valid transfer quantity (Transfer).');
        BETFNEDIErrorCodesSetup."IN INVRPT No Valid Tr. Qty" := 'IRPT0009';

        //IN ORDERS Error Code
        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IORD0001', BETFNEDIErrorMessageType::"IN ORDERS", 'Date not valid.');
        BETFNEDIErrorCodesSetup."IN ORDERS Date Not Valid" := 'IORD0001';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IORD0002', BETFNEDIErrorMessageType::"IN ORDERS", 'GLN not valid.');
        BETFNEDIErrorCodesSetup."IN ORDERS GLN Not Valid" := 'IORD0002';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IORD0003', BETFNEDIErrorMessageType::"IN ORDERS", 'No valid recipient ID.');
        BETFNEDIErrorCodesSetup."IN ORDERS ID Receiver NotValid" := 'IORD0003';

        Clear(BETFNEDIErrorCodes);
        CreateErrorCode(BETFNEDIErrorCodes, 'IORD0004', BETFNEDIErrorMessageType::"IN ORDERS", 'No valid sender ID.');
        BETFNEDIErrorCodesSetup."IN ORDERS ID Sender Not Valid" := 'IORD0004';

        BETFNEDIErrorCodesSetup.Modify();
    end;
}