/// <summary>
/// Modules: [cronus-object-functions] 
/// </summary>

codeunit 5079367 "BET FN Page Mgt Funcs"
{
    Access = Internal;

    procedure GetConditionalCardPageID(RecordRef: RecordRef; var CardPageID: Integer)
    begin
        case RecordRef.Number() of
            Database::"Assembly Header":
                CardPageID := Page::"Assembly Order";
            Database::"Sales Cr.Memo Header":
                CardPageID := Page::"Posted Sales Credit Memo";
            Database::"Sales Shipment Header":
                CardPageID := Page::"Posted Sales Shipment";
            Database::"Purch. Inv. Header":
                CardPageID := Page::"Posted Purchase Invoice";
            Database::"Purch. Cr. Memo Hdr.":
                CardPageID := Page::"Posted Purchase Credit Memo";
            Database::"Purch. Rcpt. Header":
                CardPageID := Page::"Posted Purchase Receipt";
            Database::"Return Receipt Header":
                CardPageID := Page::"Posted Return Receipt";
            Database::"Return Shipment Header":
                CardPageID := Page::"Posted Return Shipment";
            Database::"Warehouse Shipment Header":
                CardPageID := Page::"Warehouse Shipment";
            Database::"Warehouse Receipt Header":
                CardPageID := Page::"Warehouse Receipt";
            Database::"Posted Whse. Shipment Header":
                CardPageID := Page::"Posted Whse. Shipment";
            Database::"Posted Whse. Receipt Header":
                CardPageID := Page::"Posted Whse. Receipt";
            Database::"Transfer Header":
                CardPageID := Page::"Transfer Order";
            Database::"Service Header":
                CardPageID := Page::"Service Order";
            Database::"BET FN Advice Header":
                CardPageID := Page::"BET FN Advice";
            Database::"BET FN Posted Advice Header":
                CardPageID := Page::"BET FN Posted Advice";
            Database::"BET FN Package Header Archive":
                CardPageID := Page::"BET FN Package Archive";
            Database::"BET FN Scan Check Source Table":
                CardPageID := Page::"BET FN Scan Check Source Tabs";
        end;
    end;
}