table 5079343 "BET FN IN EDI Message Setup"
{
    DataClassification = CustomerContent;
    Caption = 'IN EDI Message Setup';
    LookupPageId = "BET FN IN EDI Message Setup";
    DrillDownPageId = "BET FN IN EDI Message Setup";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN EDI Message Setup" = rmi;

    fields
    {
        field(1; "IN EDI Message Name"; Text[6])
        {
            Caption = 'IN EDI Message Name';
            ToolTip = 'Specifies the value of the IN EDI Message Name field.';
            NotBlank = true;
        }

        field(10; "IN EDI Message Implementation"; Enum "BET FN IN EDI Message")
        {
            Caption = 'IN EDI Message Implementation';
            ToolTip = 'Specifies the value of the IN EDI Message Implementation field.';
        }

        field(11; "OUT EDI Message Implementation"; Enum "BET FN OUT EDI Message")
        {
            Caption = 'OUT EDI Message Implementation';
            ToolTip = 'Specifies the value of the OUT EDI Message Implementation field.';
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
        ModifyRecord: Boolean;
    begin
        if not BETFNEDISetup.Get() then
            exit;

        if BETFNEDISetup."PRICAT Message Name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."PRICAT Message Name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN PRICAT";
            BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT PRICAT";

            if not BETFNINEDIMessageSetup.Find('=') then
                BETFNINEDIMessageSetup.Insert()
            else begin
                if BETFNINEDIMessageSetup."IN EDI Message Implementation" = BETFNINEDIMessageSetup."IN EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN PRICAT";
                    ModifyRecord := true;
                end;

                if BETFNINEDIMessageSetup."OUT EDI Message Implementation" = BETFNINEDIMessageSetup."OUT EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT PRICAT";
                    ModifyRecord := true;
                end;

                if ModifyRecord then
                    BETFNINEDIMessageSetup.Modify();
            end;
        end;

        if BETFNEDISetup."ORDRSP Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."ORDRSP Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN ORDRSP";
            BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT ORDRSP";

            if not BETFNINEDIMessageSetup.Find('=') then
                BETFNINEDIMessageSetup.Insert()
            else begin
                if BETFNINEDIMessageSetup."IN EDI Message Implementation" = BETFNINEDIMessageSetup."IN EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN ORDRSP";
                    ModifyRecord := true;
                end;

                if BETFNINEDIMessageSetup."OUT EDI Message Implementation" = BETFNINEDIMessageSetup."OUT EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT ORDRSP";
                    ModifyRecord := true;
                end;

                if ModifyRecord then
                    BETFNINEDIMessageSetup.Modify();
            end;
        end;

        if BETFNEDISetup."DESADV Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."DESADV Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN DESADV";
            BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT DESADV";

            if not BETFNINEDIMessageSetup.Find('=') then
                BETFNINEDIMessageSetup.Insert()
            else begin
                if BETFNINEDIMessageSetup."IN EDI Message Implementation" = BETFNINEDIMessageSetup."IN EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN DESADV";
                    ModifyRecord := true;
                end;

                if BETFNINEDIMessageSetup."OUT EDI Message Implementation" = BETFNINEDIMessageSetup."OUT EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT DESADV";
                    ModifyRecord := true;
                end;

                if ModifyRecord then
                    BETFNINEDIMessageSetup.Modify();
            end;
        end;

        if BETFNEDISetup."INVOIC Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."INVOIC Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN INVOIC";
            BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT INVOIC";

            if not BETFNINEDIMessageSetup.Find('=') then
                BETFNINEDIMessageSetup.Insert()
            else begin
                if BETFNINEDIMessageSetup."IN EDI Message Implementation" = BETFNINEDIMessageSetup."IN EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN INVOIC";
                    ModifyRecord := true;
                end;

                if BETFNINEDIMessageSetup."OUT EDI Message Implementation" = BETFNINEDIMessageSetup."OUT EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT INVOIC";
                    ModifyRecord := true;
                end;

                if ModifyRecord then
                    BETFNINEDIMessageSetup.Modify();
            end;
        end;

        if BETFNEDISetup."INVRPT Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."INVRPT Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN INVRPT";
            BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT INVRPT";

            if not BETFNINEDIMessageSetup.Find('=') then
                BETFNINEDIMessageSetup.Insert()
            else begin
                if BETFNINEDIMessageSetup."IN EDI Message Implementation" = BETFNINEDIMessageSetup."IN EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN INVRPT";
                    ModifyRecord := true;
                end;

                if BETFNINEDIMessageSetup."OUT EDI Message Implementation" = BETFNINEDIMessageSetup."OUT EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT INVRPT";
                    ModifyRecord := true;
                end;

                if ModifyRecord then
                    BETFNINEDIMessageSetup.Modify();
            end;
        end;

        if BETFNEDISetup."SLSRPT Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."SLSRPT Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN SLSRPT";
            BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT SLSRPT";

            if not BETFNINEDIMessageSetup.Find('=') then
                BETFNINEDIMessageSetup.Insert()
            else begin
                if BETFNINEDIMessageSetup."IN EDI Message Implementation" = BETFNINEDIMessageSetup."IN EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN SLSRPT";
                    ModifyRecord := true;
                end;

                if BETFNINEDIMessageSetup."OUT EDI Message Implementation" = BETFNINEDIMessageSetup."OUT EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT SLSRPT";
                    ModifyRecord := true;
                end;

                if ModifyRecord then
                    BETFNINEDIMessageSetup.Modify();
            end;
        end;

        if BETFNEDISetup."ORDERS Message name" <> '' then begin
            Clear(BETFNINEDIMessageSetup);
            BETFNINEDIMessageSetup."IN EDI Message Name" := BETFNEDISetup."ORDERS Message name";
            BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN ORDERS";
            BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT ORDERS";

            if not BETFNINEDIMessageSetup.Find('=') then
                BETFNINEDIMessageSetup.Insert()
            else begin
                if BETFNINEDIMessageSetup."IN EDI Message Implementation" = BETFNINEDIMessageSetup."IN EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."IN EDI Message Implementation" := Enum::"BET FN IN EDI Message"::"IN ORDERS";
                    ModifyRecord := true;
                end;

                if BETFNINEDIMessageSetup."OUT EDI Message Implementation" = BETFNINEDIMessageSetup."OUT EDI Message Implementation"::Default then begin
                    BETFNINEDIMessageSetup."OUT EDI Message Implementation" := Enum::"BET FN OUT EDI Message"::"OUT ORDERS";
                    ModifyRecord := true;
                end;

                if ModifyRecord then
                    BETFNINEDIMessageSetup.Modify();
            end;
        end;
    end;
}