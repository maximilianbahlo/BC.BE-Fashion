/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079337 "BET FN Document Comm Ln Arch"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - replaced by table "Document Commission Ln Arch" in the BE-terna Fashion Commission app, the data is copied on install (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    Caption = 'Doc. Commission Line Archiv';
    DrillDownPageId = "BET FN Document Comm Lns Arch";
    LookupPageId = "BET FN Document Comm Lns Arch";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Art';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
#pragma warning disable PC0020
        field(2; "Document Type"; Enum "BET FN Doc Com Line Doc Typ")
        {
            Caption = 'Document Type';
            NotBlank = true;
            ToolTip = 'Specifies the Document Type.';
        }
#pragma warning restore PC0020
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Sales Header"."No." where("Document Type" = field("Document Type"));
            ToolTip = 'Specifies the Document No.';
        }
        field(4; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            NotBlank = true;
            ToolTip = 'Specifies the Document Line No.';
        }
        field(5; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            NotBlank = true;
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Agent No.';
        }
        field(7; "Agent Name"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description);
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agent Name.';
        }
        field(8; "Version No."; Integer)
        {
            Caption = 'Version No.';
            ToolTip = 'Specifies the Version No.';
        }
        field(9; "Doc. No. Occurrence"; Integer)
        {
            Caption = 'Doc. No. Occurrence';
            ToolTip = 'Specifies the Doc. No. Occurrence.';
        }
        field(10; "Main Agent"; Boolean)
        {
            Caption = 'Main Agent';
            Editable = false;
            ToolTip = 'Specifies the Main Agent.';
        }
#pragma warning disable AS0086
        field(14; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Commission Code.';
            ObsoleteState = Removed;
            ObsoleteReason = '#35780 - Field Removed - Use Commission Code 20 instead';
            ObsoleteTag = '26.2';
        }
#pragma warning restore AS0086
        field(15; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission %.';
        }
        field(16; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
            ToolTip = 'Specifies the Manual Commission.';
        }
        field(17; "Original Commission %"; Decimal)
        {
            Caption = 'Original Commission %';
            ToolTip = 'Specifies the Original Commission %.';
        }
#pragma warning disable AS0086
        field(18; "Original Commission Code"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Original Commission Code.';
            ObsoleteState = Removed;
            ObsoleteReason = '#35780 - Field Removed - Use Original Commission Code 20 instead';
            ObsoleteTag = '26.2';
        }
#pragma warning restore AS0086
        field(21; "Commission Code 20"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Commission Code.';
        }
        field(22; "Original Commission Code 20"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Original Commission Code.';
        }
        field(100; "Changed by"; Code[50])
        {
            Caption = 'Changed by';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the changing user.';
        }
        field(101; "Changing Date"; DateTime)
        {
            Caption = 'Changing Date';
            Editable = false;
            ToolTip = 'Specifies the Changing Date.';
        }
    }

    keys
    {
        key(Key1; Type, "Document Type", "Document No.", "Document Line No.", "Version No.", "Doc. No. Occurrence", "Agent No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

