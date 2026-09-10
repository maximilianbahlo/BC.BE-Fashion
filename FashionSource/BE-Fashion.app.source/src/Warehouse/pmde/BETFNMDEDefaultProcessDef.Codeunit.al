/// <summary>
/// Fallback implementation for the default process type.
/// All methods throw an error because this process should not run in normal use.
/// </summary>
codeunit 5138652 "BET FN MDE Default Process Def" implements BETFNScanProcessDefinition
{
    Access = Public;

    var
        NotImplementedErr: Label 'The default implementation of BETFNScanProcessDefinition is not intended for use. The page must be opened via a process tile with a valid process type.';

    procedure Process(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; ScanValue: Text; var ErrorText: Text): Boolean
    begin
        Clear(ErrorText);
        Error(NotImplementedErr);
    end;

    procedure GetButtonCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        Error(NotImplementedErr);
    end;

    procedure IsButtonRelevant(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    begin
        Error(NotImplementedErr);
    end;

    procedure GetScanFieldCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        Error(NotImplementedErr);
    end;

    procedure IsFieldRelevant(FieldNo: Integer): Boolean
    begin
        Error(NotImplementedErr);
    end;

    procedure IsDisplayFieldRelevant(SlotNo: Integer): Boolean
    begin
        Error(NotImplementedErr);
    end;

    procedure GetDisplayFieldCaption(SlotNo: Integer): Text
    begin
        Error(NotImplementedErr);
    end;

    procedure GetDisplayFieldValue(SlotNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        Error(NotImplementedErr);
    end;

    procedure IsActionRelevant(ActionNo: Integer): Boolean
    begin
        Error(NotImplementedErr);
    end;

    procedure ExecuteAction(ActionNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        Error(NotImplementedErr);
    end;
}
