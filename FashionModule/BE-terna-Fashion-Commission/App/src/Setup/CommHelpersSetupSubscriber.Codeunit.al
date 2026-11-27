namespace BeTerna.Fashion.Commission.Setup;

codeunit 5595063 CommHelpersSetupSubscriber
{
    Access = Public;
    Permissions = tabledata CommissionSetup = r;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Helpers - Setup", OnTestSetupFieldsElse, '', false, false)]
    local procedure "BET FN Helpers - Setup_OnTestSetupFieldsElse"(Type: Integer; var RecordRef: RecordRef; var ActionName: Text; var IsHandled: Boolean)
    var
        CommissionSetup: Record CommissionSetup;
    begin
        if IsHandled then
            exit;

        case Type of
            Database::CommissionSetup:
                begin
                    GetCommissionSetup(CommissionSetup);
                    RecordRef.GetTable(CommissionSetup);
                    ActionName := 'OpenCommissionSetup';
                    IsHandled := true;
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Helpers - Setup", OnBeforeAddSetupFieldErrorAction, '', false, false)]
    local procedure "BET FN Helpers - Setup_OnBeforeAddSetupFieldErrorAction"(Type: Integer; var ActionCodeunitId: Integer)
    begin
        if Type = Database::CommissionSetup then
            ActionCodeunitId := Codeunit::CommHelpersSetupSubscriber;
    end;

    /// <summary>
    /// OpenCommissionSetup.
    /// </summary>
    /// <param name="ReceivedErr">ErrorInfo</param>
    procedure OpenCommissionSetup(ReceivedErr: ErrorInfo)
    var
        CommissionSetup: Page CommissionSetup;
    begin
        CommissionSetup.Run();
    end;

    /// <summary>
    /// GetCommissionSetup.
    /// </summary>
    /// <param name="CommissionSetup">VAR Record "BET FN Commission Setup".</param>
    procedure GetCommissionSetup(var CommissionSetup: Record CommissionSetup)
    var
        SetupError: ErrorInfo;
        NoSetupFoundErr: Label 'No setup found for Commision. Please open Page "Commision Setup" to configure Commision.';
        OpenSetupActionLbl: Label 'Open %1', Comment = '%1 = Setup table caption';
    begin
        if not CommissionSetup.Get() then begin
            SetupError.DataClassification(SetupError.DataClassification::CustomerContent);
            SetupError.ErrorType(SetupError.ErrorType::Client);
            SetupError.Title(CommissionSetup.TableCaption());
            SetupError.Message(NoSetupFoundErr);
            SetupError.AddAction(StrSubstNo(OpenSetupActionLbl, CommissionSetup.TableCaption()), Codeunit::CommHelpersSetupSubscriber, 'OpenCommissionSetup');
            Error(SetupError);
        end;
    end;
}