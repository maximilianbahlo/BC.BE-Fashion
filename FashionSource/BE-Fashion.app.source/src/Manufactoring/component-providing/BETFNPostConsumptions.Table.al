table 5079369 "BET FN Post Consumptions"
{
    Caption = 'Post Consumptions';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Post Consumptions";
    DrillDownPageId = "BET FN Post Consumptions";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Purch. Rcpt. No."; Code[20])
        {
            Caption = 'Purch. Rcpt. No.';
            ToolTip = 'Specifies the value of the Purch. Rcpt. No. field.';
            NotBlank = true;
        }
        field(2; "Not Needed"; Boolean)
        {
            Caption = 'Not Needed';
            ToolTip = 'Specifies the value of the Not Needed field.';
        }
        field(3; Posted; Boolean)
        {
            Caption = 'Posted';
            ToolTip = 'Specifies the value of the Posted field.';
        }
        field(4; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            ToolTip = 'Specifies the value of the Has Error field.';
        }
        field(5; "Error Text"; Text[250])
        {
            Caption = 'Error Text';
            ToolTip = 'Specifies the value of the Error Text field.';
        }
        field(6; "Created from"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Created from';
            ToolTip = 'Specifies the value of the Created from field.';
        }
        field(7; "Created at"; DateTime)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47983 Pending removal - Use SystemCreatedBy/SystemCreatedAt (will be removed in version 30.4)';
            ObsoleteTag = '27.4';
            Caption = 'Created at';
            ToolTip = 'Specifies the value of the Created at field.';
        }
        field(8; "Posted at"; DateTime)
        {
            Caption = 'Posted at';
            ToolTip = 'Specifies the value of the Posted at field.';
        }
        field(9; "Purchase Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            ToolTip = 'Specifies the value of the Purchase Order No. field.';
        }
    }
    keys
    {
        key(PK; "Purch. Rcpt. No.")
        {
            Clustered = true;
        }
    }
}