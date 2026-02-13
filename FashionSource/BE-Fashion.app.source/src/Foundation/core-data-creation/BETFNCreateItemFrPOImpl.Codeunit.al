codeunit 5407612 "BET FN Create Item Fr PO Impl" implements ErrorMessageFix
{
    Access = Public;

    Permissions = tabledata "Purchase Line" = r;

    var
        DataTypeManagement: Codeunit "Data Type Management";
        FieldNo: Integer;

    procedure OnSetErrorMessageProps(var ErrorMessage: Record "Error Message" temporary)
    var
        PurchaseLine: Record "Purchase Line";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        PurchLineTestFieldsErr: Label 'Missing values on Purchase Line';
        PurchLineRequiredActionLbl: Label 'Please fill the field %1', Comment = '%1 - Field Name';
    begin
        if not PurchaseLine.Get(ErrorMessage."Context Record ID") then
            exit;
        ErrorMessage.Validate(Title, StrSubstNo(PurchLineTestFieldsErr));
        DataTypeManagement.GetRecordRefAndFieldRef(PurchaseLine, ErrorMessage."Field Number", RecRef, FieldRef);
        ErrorMessage.Validate("Recommended Action Caption", StrSubstNo(PurchLineRequiredActionLbl, FieldRef.Caption()));
    end;

    procedure OnFixError(ErrorMessage: Record "Error Message" temporary): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        CreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if RecRef.Get(ErrorMessage."Context Record ID") then begin
            FieldNo := ErrorMessage."Field Number"; // global to use again in OnSuccessMessage
            FieldRef := RecRef.Field(FieldNo);
            RecRef.SetTable(PurchaseLine);
            if CreateItemsFromOrder.EditValueOnPage(RecRef, FieldRef, PurchaseLine) then
                exit(RecRef.Modify());
        end;
    end;

    procedure OnSuccessMessage(): Text
    var
        PurchaseLine: Record "Purchase Line";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        SuccessLbl: Label 'Value of %1 set successfully.', Comment = '%1 - Field Name';
    begin
        DataTypeManagement.GetRecordRefAndFieldRef(PurchaseLine, FieldNo, RecRef, FieldRef);
        exit(StrSubstNo(SuccessLbl, FieldRef.Caption()));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Error Message Management", OnAddSubContextToLastErrorMessage, '', false, false)]
    local procedure OnAddSubContextToLastErrorMessage(Tag: Text; VariantRec: Variant; var ErrorMessage: Record "Error Message" temporary)
    var
        PurchaseLine: Record "Purchase Line";
        RecRef: RecordRef;
        IErrorMessageFix: Interface ErrorMessageFix;
    begin
        if Tag <> Format(Enum::"Error Msg. Fix Implementation"::BETFNCreateItemsFromPurchOrder) then
            exit;

        if VariantRec.IsRecord then begin
            RecRef.GetTable(VariantRec);
            if RecRef.Number = Database::"Purchase Line" then begin
                RecRef.SetTable(PurchaseLine);
                ErrorMessage.Validate("Sub-Context Record ID", PurchaseLine.RecordId);
                ErrorMessage.Validate("Error Msg. Fix Implementation", Enum::"Error Msg. Fix Implementation"::BETFNCreateItemsFromPurchOrder);

                IErrorMessageFix := ErrorMessage."Error Msg. Fix Implementation";
                IErrorMessageFix.OnSetErrorMessageProps(ErrorMessage);
                ErrorMessage.Modify();
            end;
        end;
    end;
}