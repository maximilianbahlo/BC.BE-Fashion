table 5079343 "BET FN IN EDI Message Setup"
{
    DataClassification = CustomerContent;
    Caption = 'IN EDI Message Setup';
    LookupPageId = "BET FN IN EDI Message Setup";
    DrillDownPageId = "BET FN IN EDI Message Setup";
    Access = Public;
    Extensible = true;

    fields
    {
        field(1; "IN EDI Message Name"; Text[6])
        {
            Caption = 'IN EDI Message Name';
            ToolTip = 'Specifies the value of the IN EDI Message Name field.';
        }

        field(10; "IN EDI Message Implementation"; Enum "BET FN IN EDI Message")
        {
            Caption = 'IN EDI Message Implementation';
            ToolTip = 'Specifies the value of the IN EDI Message Implementation field.';
        }
    }

    keys
    {
        key(Key1; "IN EDI Message Name")
        {
            Clustered = true;
        }
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure InsertEDIINInterfaceImplementations()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINEDIMessageSetup: Record "BET FN IN EDI Message Setup";
    begin
        if not BETFNEDISetup.Get() then
            exit;

        if BETFNEDISetup."PRICAT Message Name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."PRICAT Message Name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN PRICAT";
            if BETFNINEDIMessageSetup.Insert() then;
        end;

        if BETFNEDISetup."ORDRSP Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."ORDRSP Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN ORDRSP";
            if BETFNINEDIMessageSetup.Insert() then;
        end;

        if BETFNEDISetup."DESADV Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."DESADV Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN DESADV";
            if BETFNINEDIMessageSetup.Insert() then;
        end;

        if BETFNEDISetup."INVOIC Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."INVOIC Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN INVOIC";
            if BETFNINEDIMessageSetup.Insert() then;
        end;

        if BETFNEDISetup."INVRPT Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."INVRPT Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN INVRPT";
            if BETFNINEDIMessageSetup.Insert() then;
        end;

        if BETFNEDISetup."SLSRPT Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."SLSRPT Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN SLSRPT";
            if BETFNINEDIMessageSetup.Insert() then;
        end;

        if BETFNEDISetup."ORDERS Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."ORDERS Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN ORDERS";
            if BETFNINEDIMessageSetup.Insert() then;
        end;
    end;
}