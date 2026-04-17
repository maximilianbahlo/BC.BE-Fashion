table 5079394 "BET FN Shipping Station"
{
    Caption = 'Shipping Stations';
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Shpg Stations Rel Rpt" = rd;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            DataClassification = CustomerContent;
            NotBlank = true;

        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Description of the Shipping Station';
            DataClassification = CustomerContent;

        }
        field(3; "User ID"; Code[50])
        {
            Caption = 'User ID';
            ToolTip = 'Specifies the User ID.';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            Editable = false;

            trigger OnValidate()
            var
                UserSelection: Codeunit "User Selection";
            begin
                UserSelection.ValidateUserName("User ID");
            end;
        }
        field(4; "Login Date"; Date)
        {
            Caption = 'Login Date';
            ToolTip = 'Specifies the Login Date.';
            Editable = false;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
    trigger OnDelete()
    begin
        DeleteRelRpts();
    end;

    local procedure DeleteRelRpts()
    var
        BETFNShpgStationsRelRpt: Record "BET FN Shpg Stations Rel Rpt";
    begin
        BETFNShpgStationsRelRpt.Reset();
        BETFNShpgStationsRelRpt.SetRange("Shipping Station Code", Code);
        BETFNShpgStationsRelRpt.DeleteAll();
    end;

}