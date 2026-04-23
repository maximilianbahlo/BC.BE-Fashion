/// <summary>
/// [fn-core]
/// Modules:
/// </summary>
codeunit 5079376 "BET FN Document Lines Check"
{
    Access = Public;
    Permissions = tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Transfer Line" = r;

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
        RecordRef: RecordRef;
        xRecordRef: RecordRef;
        FieldRef: FieldRef;
        xFieldRef: FieldRef;
        RecordVariantIsNotAValidRecordErr: Label 'The parameter RecordVariant or xRecordVariant does not contain a vaild Record.';
        NotAllowedToModifyErr: Label 'You are not allowed to modify the field %1 in %2 "%3" because the field %4 has the value %5. The value has to be %6.\If you have already released or posted the document, you are not allowed to modify the item variant related fields anymore.', Comment = '%1 Fieldcaption, %2 Tablecaption, %3 LineNo, %4 Fieldcaption, %5 is-Fieldvalue, %6 should-fieldvalue';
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
                    if xFieldRef.Value() <> FieldRef.Value() then begin
                        if PurchaseLine."Qty. Rcd. Not Invoiced" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            PurchaseLine.TableCaption(),
                            PurchaseLine."Line No.",
                            PurchaseLine.FieldCaption("Qty. Rcd. Not Invoiced"),
                            PurchaseLine."Qty. Rcd. Not Invoiced",
                            '0');

                        if PurchaseLine."Quantity Received" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            PurchaseLine.TableCaption(),
                            PurchaseLine."Line No.",
                            PurchaseLine.FieldCaption("Quantity Received"),
                            PurchaseLine."Quantity Received",
                            '0');

                        if PurchaseLine."Receipt No." <> '' then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            PurchaseLine.TableCaption(),
                            PurchaseLine."Line No.",
                            PurchaseLine.FieldCaption("Receipt No."),
                            PurchaseLine."Receipt No.",
                            '''');

                        if PurchaseLine."Prepmt. Amt. Inv." <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            PurchaseLine.TableCaption(),
                            PurchaseLine."Line No.",
                            PurchaseLine.FieldCaption("Prepmt. Amt. Inv."),
                            PurchaseLine."Prepmt. Amt. Inv.",
                            '0');

                        if PurchaseLine."Return Qty. Shipped Not Invd." <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            PurchaseLine.TableCaption(),
                            PurchaseLine."Line No.",
                            PurchaseLine.FieldCaption("Return Qty. Shipped Not Invd."),
                            PurchaseLine."Return Qty. Shipped Not Invd.",
                            '0');

                        if PurchaseLine."Return Qty. Shipped" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            PurchaseLine.TableCaption(),
                            PurchaseLine."Line No.",
                            PurchaseLine.FieldCaption("Return Qty. Shipped"),
                            PurchaseLine."Return Qty. Shipped",
                            '0');

                        if PurchaseLine."Return Shipment No." <> '' then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            PurchaseLine.TableCaption(),
                            PurchaseLine."Line No.",
                            PurchaseLine.FieldCaption("Return Shipment No."),
                            PurchaseLine."Return Shipment No.",
                            '''');
                    end;
                end;
            Database::"Sales Line":
                begin
                    RecordRef.SetTable(SalesLine);
                    if xFieldRef.Value() <> FieldRef.Value() then begin
                        if SalesLine."Qty. Shipped Not Invoiced" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            SalesLine.TableCaption(),
                            SalesLine."Line No.",
                            SalesLine.FieldCaption("Qty. Shipped Not Invoiced"),
                            SalesLine."Qty. Shipped Not Invoiced",
                            '0');

                        if SalesLine."Quantity Shipped" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            SalesLine.TableCaption(),
                            SalesLine."Line No.",
                            SalesLine.FieldCaption("Quantity Shipped"),
                            SalesLine."Quantity Shipped",
                            '0');

                        if SalesLine."Shipment No." <> '' then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            SalesLine.TableCaption(),
                            SalesLine."Line No.",
                            SalesLine.FieldCaption("Shipment No."),
                            SalesLine."Shipment No.",
                            '''');

                        if SalesLine."Prepmt. Amt. Inv." <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            SalesLine.TableCaption(),
                            SalesLine."Line No.",
                            SalesLine.FieldCaption("Prepmt. Amt. Inv."),
                            SalesLine."Prepmt. Amt. Inv.",
                            '0');
                        if SalesLine."Return Qty. Rcd. Not Invd." <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            SalesLine.TableCaption(),
                            SalesLine."Line No.",
                            SalesLine.FieldCaption("Return Qty. Rcd. Not Invd."),
                            SalesLine."Return Qty. Rcd. Not Invd.",
                            '0');

                        if SalesLine."Return Qty. Received" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            SalesLine.TableCaption(),
                            SalesLine."Line No.",
                            SalesLine.FieldCaption("Return Qty. Received"),
                            SalesLine."Return Qty. Received",
                            '0');

                        if SalesLine."Return Receipt No." <> '' then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            SalesLine.TableCaption(),
                            SalesLine."Line No.",
                            SalesLine.FieldCaption("Return Receipt No."),
                            SalesLine."Return Receipt No.",
                            '0');
                    end;
                end;
            Database::"Transfer Line":
                begin
                    RecordRef.SetTable(TransferLine);
                    if xFieldRef.Value() <> FieldRef.Value() then begin
                        if TransferLine."Quantity Shipped" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            TransferLine.TableCaption(),
                            TransferLine."Line No.",
                            TransferLine.FieldCaption("Quantity Shipped"),
                            TransferLine."Quantity Shipped",
                            '0');

                        if TransferLine."Quantity Received" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            TransferLine.TableCaption(),
                            TransferLine."Line No.",
                            TransferLine.FieldCaption("Quantity Received"),
                            TransferLine."Quantity Received",
                            '0');

                        if TransferLine."Qty. in Transit" <> 0 then
                            Error(NotAllowedToModifyErr,
                            FieldRef.Caption(),
                            TransferLine.TableCaption(),
                            TransferLine."Line No.",
                            TransferLine.FieldCaption("Qty. in Transit"),
                            TransferLine."Qty. in Transit",
                            '0');
                    end;
                end;
        end;
    end;
}