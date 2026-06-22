namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using System.Security.User;

tableextension 5618865 "User Setup" extends "User Setup"
{
    fields
    {
        field(5618862; "BET FN Allow Mtx. Recording"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Matrix Recording';
            ToolTip = 'Specifies whether the user is allowed to record using the matrix.';
        }

        field(5618863; "BET FN Mtx. Recording Type"; Enum "Matrix Recording Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Matrix Recording Type';
            ToolTip = 'Specifies the type of matrix recording allowed for the user.';
        }

        field(5618864; "BET FN Max. Mtx. Column Count"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Max. Matrix Column Count';
            ToolTip = 'Specifies the maximum number of columns shown in the matrix for the user.';
            MinValue = 1;
            MaxValue = 32;
            InitValue = 32;
            BlankZero = true;
        }
        field(5618865; "BET FN Rel. Mtx. Lock Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Release Matrix Lock Allowed';
            ToolTip = 'Specifies whether the user is allowed to release matrix locks.';
        }
    }

    trigger OnRename()
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        PurchaseOrderMatrixMgt.ShowRenameError(Rec.TableCaption());
    end;

    /// <summary>
    /// Tests whether the specified field on the "User Setup" table has a value. If the field does not have a value, an error message is displayed to the user indicating that there is a missing setting in the user setup. The error message includes an action that allows the user to open the user setup page to fill in the missing information. This function is typically used to ensure that necessary user setup fields are filled in before allowing certain operations to proceed.
    /// </summary>
    /// <param name="FieldNo">The number of the field to be tested.</param>
    procedure BETFNTestSetupField(FieldNo: Integer)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        ErrorInfo: ErrorInfo;
        FieldNotFilledErr: Label 'Missing setting in "%1".', Comment = '%1 Tablecaption';
        FieldNoValueErr: Label 'The Field "%1" on Table "%2" has no value. Please specify one.', Comment = '%1 Fieldcaption, %2 Tablecaption';
        ActionCaptionErr: Label 'Open %1', Comment = '%1 Tablecaption';
        ActionCaption: Text;
    begin
        RecordRef.GetTable(Rec);
        FieldRef := RecordRef.Field(FieldNo);

        if this.TryTestField(FieldRef) then
            exit;

        ErrorInfo.DataClassification := ErrorInfo.DataClassification::CustomerContent;
        ErrorInfo.ErrorType := ErrorInfo.ErrorType::Client;
        ErrorInfo.Title := StrSubstNo(FieldNotFilledErr, RecordRef.Caption());
        ErrorInfo.Message := StrSubstNo(FieldNoValueErr, FieldRef.Caption(), RecordRef.Caption());
        ActionCaption := StrSubstNo(ActionCaptionErr, RecordRef.Caption());
        ErrorInfo.AddAction(ActionCaption, Codeunit::"Purchase Order Matrix Mgt", 'OpenUserSetupPage');
        Error(ErrorInfo);
    end;

    [TryFunction]
    local procedure TryTestField(var FieldRefToTest: FieldRef)
    begin
        FieldRefToTest.TestField();
    end;

}
