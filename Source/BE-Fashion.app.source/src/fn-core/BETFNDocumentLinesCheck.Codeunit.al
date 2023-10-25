/// <summary>
/// [fn-core]
/// Modules:
/// </summary>
codeunit 5079376 "BET FN Document Lines Check"
{
    /// <summary>
    /// Checks if the document line is allowed to modify the variant releated fields (variant, colour, size run, size).
    /// Background (#27691): In cronus item variant codes can be changed even after e.g. invoicing the document line.
    /// </summary>
    /// <param name="SourceType">Example: Database::TableName</param>
    /// <param name="xRecordVariant">xRec of Table</param>
    /// <param name="RecordVariant">Rec of Table</param>
    /// <param name="CalledByFieldNo">Current Field of Rec</param>
    procedure CheckModifyVariantReleatedFieldsAllowed(SourceType: Integer; xRecordVariant: Variant; RecordVariant: Variant; CalledByFieldNo: Integer)
    var
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        TransferLine: Record "Transfer Line";
        xRecordRef: RecordRef;
        xFieldRef: FieldRef;
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        RecordVariantIsNotAValidRecordErr: Label 'The parameter RecordVariant or xRecordVariant does not contain a vaild Record.';
    begin
        if (not RecordVariant.IsRecord() or (not xRecordVariant.IsRecord())) then
            Error(RecordVariantIsNotAValidRecordErr);

        xRecordRef.GetTable(xRecordVariant);
        xFieldRef := xRecordRef.Field(CalledByFieldNo);
        RecordRef.GetTable(RecordVariant);
        FieldRef := RecordRef.Field(CalledByFieldNo);

        case SourceType of
            Database::"Purchase Line":
                begin
                    RecordRef.SetTable(PurchaseLine);
                    if xFieldRef.Value <> FieldRef.Value then begin
                        PurchaseLine.TestField("Qty. Rcd. Not Invoiced", 0);
                        PurchaseLine.TestField("Quantity Received", 0);
                        PurchaseLine.TestField("Receipt No.", '');
                        PurchaseLine.TestField("Prepmt. Amt. Inv.", 0);
                        PurchaseLine.TestField("Return Qty. Shipped Not Invd.", 0);
                        PurchaseLine.TestField("Return Qty. Shipped", 0);
                        PurchaseLine.TestField("Return Shipment No.", '');
                    end;
                end;
            Database::"Sales Line":
                begin
                    RecordRef.SetTable(SalesLine);
                    if xFieldRef.Value <> FieldRef.Value then begin
                        SalesLine.TestField("Qty. Shipped Not Invoiced", 0);
                        SalesLine.TestField("Quantity Shipped", 0);
                        SalesLine.TestField("Shipment No.", '');
                        SalesLine.TestField("Prepmt. Amt. Inv.", 0);
                        SalesLine.TestField("Return Qty. Rcd. Not Invd.", 0);
                        SalesLine.TestField("Return Qty. Received", 0);
                        SalesLine.TestField("Return Receipt No.", '');
                    end;
                end;
            Database::"Transfer Line":
                begin
                    RecordRef.SetTable(TransferLine);
                    if xFieldRef.Value <> FieldRef.Value then begin
                        TransferLine.TestField("Quantity Shipped", 0);
                        TransferLine.TestField("Quantity Received", 0);
                        TransferLine.TestField("Qty. in Transit", 0);
                    end;
                end;
        end;
    end;
}