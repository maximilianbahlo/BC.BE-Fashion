table 5079288 "BET FN Item Request Setup"
{
    Caption = 'Item Request Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    LookupPageId = "BET FN Item Request Setup";

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
        }
        field(2; "Availability Location Group"; Code[10])
        {
            Caption = 'Location Group';
            TableRelation = "BET FN Location Group";
            ToolTip = 'Specifies the location group that is used to determine the displayed locations on the item request matrix.';
        }
        field(3; "Rejection Date Formula"; DateFormula)
        {
            Caption = 'Rejection Date Formula';
            ToolTip = 'Specifies the period of time in which rejections exclude a re-inclusion of the location.';
        }
        field(4; "Tranfer-from Location Calc."; Enum "BET FN Item Request Loc Calc")
        {
            Caption = 'Tranfer-from Location Calc.';
            ToolTip = 'Specifies which interface codeunit is used to calculate the transfer-from locations.';
        }
        field(5; "Item Request Nos."; Code[20])
        {
            Caption = 'Item Request Nos.';
            TableRelation = "No. Series";
            ToolTip = 'Specifies the Item Request number series.';
        }
        field(6; "Archive Document"; Boolean)
        {
            Caption = 'Archive Document';
            InitValue = true;
            ToolTip = 'Specifies if you want to archive the item request document.';
        }
        field(7; "Release Transfer Orders"; Boolean)
        {
            Caption = 'Release Transfer Orders';
            InitValue = true;
            ToolTip = 'Specifies if all created transfer orders by the item request document will be released immediately.';
        }
        field(8; "Open Matrix for Scan"; Boolean)
        {
            Caption = 'Open Matrix for Scan';
            InitValue = true;
            ToolTip = 'Specifies if the Matrix should always be opened after an item was scanned.';
        }
        field(9; "Cancel Reason necessary"; Boolean)
        {
            Caption = 'Cancel Reason necessary';
            ToolTip = 'Specifies if a cancel reason is nessassary to reject a transfer order.';
        }
        field(20; "Salesperson mandatory"; Boolean)
        {
            Caption = 'Salesperson mandatory';
            InitValue = true;
            ToolTip = 'Specifies if the salesperson field is nessessary for the item request.';
        }
        field(21; "Address mandatory"; Boolean)
        {
            Caption = 'Address mandatory';
            InitValue = true;
            ToolTip = 'Specifies if the address of the contact is nessessary.';
        }
        field(22; "Post-Code mandatory"; Boolean)
        {
            Caption = 'Post-Code mandatory';
            InitValue = true;
            ToolTip = 'Specifies if the post-code of the contact is nessessary.';
        }
        field(23; "City mandatory"; Boolean)
        {
            Caption = 'City mandatory';
            InitValue = true;
            ToolTip = 'Specifies if the City of the contact is nessessary.';
        }
        field(24; "Country/Region mandatory"; Boolean)
        {
            Caption = 'Country/Region mandatory';
            InitValue = true;
            ToolTip = 'Specifies if the country or region of the contact is nessessary.';
        }
        field(25; "E-Mail mandatory"; Boolean)
        {
            Caption = 'E-Mail mandatory';
            InitValue = true;
            ToolTip = 'Specifies if the E-Mail of the contact is nessessary.';
        }
        field(26; "Phone No. mandatory"; Boolean)
        {
            Caption = 'Phone No. mandatory';
            InitValue = true;
            ToolTip = 'Specifies if the phone number of the contact is nessessary.';
        }
        field(27; "Forward Cancel Transfer Order"; Boolean)
        {
            Caption = 'Forward Canceled Transfer Order';
            ToolTip = 'Specifies if the transfer order should be forwarded to another location calculated by "Forwarding Calculation" after the item request got rejected.';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}
