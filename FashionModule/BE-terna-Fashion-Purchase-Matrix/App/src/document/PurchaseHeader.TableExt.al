namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using Microsoft.Purchases.Document;

tableextension 5618862 "Purchase Header" extends "Purchase Header"
{

    fields
    {
        field(5618862; "BET FN Distribution Direction"; Enum "Distribution Direction")
        {
            Caption = 'Distribution Direction';
            ToolTip = 'Specifies the distribution direction.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Rec."BET FN Distribution Direction" <> xRec."BET FN Distribution Direction" then
                    if PurchaseOrderMatrixMgt.CheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", Rec, PurchaseOrderMatrixEntry) then
                        Error(FieldMustNotBeChangedBecauseMatrixEntriesExistErr, Rec.FieldCaption("BET FN Distribution Direction"));
            end;
        }

        field(5618864; "BET FN Matrix Recording Type"; Enum "Matrix Recording Type")
        {
            Caption = 'Matrix Recording Type';
            ToolTip = 'Specifies the type of matrix recording allowed for the user.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if (Rec."BET FN Matrix Recording Type" <> xRec."BET FN Matrix Recording Type") and (xRec."BET FN Matrix Recording Type" <> Rec."BET FN Matrix Recording Type"::" ") then
                    if PurchaseOrderMatrixMgt.CheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", Rec, PurchaseOrderMatrixEntry) then
                        Error(FieldMustNotBeChangedBecauseMatrixEntriesExistErr, Rec.FieldCaption("BET FN Matrix Recording Type"));
            end;
        }

        field(5618865; "BET FN Matrix Input Completed"; Boolean)
        {
            Caption = 'Matrix Input Completed';
            ToolTip = 'Specifies whether the matrix input is completed.';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            Editable = false;
        }

        field(5618866; "BET FN SkipMatrixCheckonRel"; Boolean)
        {
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            Caption = 'Skip Matrix Check on Release';
            ToolTip = 'Specifies whether to skip the matrix check when the purchase order is released.';
            Description = 'For internal use upon document release. Use like Receive, Invoice etc. upon posting to skip matrix checks.';
        }
    }

    var
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        FieldMustNotBeChangedBecauseMatrixEntriesExistErr: Label 'The field %1 cannot be changed because distribution entries already exist for this purchase order.', Comment = '%1 field caption';
}

