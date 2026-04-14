/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079336 "BET FN Document Commission Ln"
{

    Caption = 'Document Commission Line';
    DrillDownPageId = "BET FN Document Commission Lns";
    LookupPageId = "BET FN Document Commission Lns";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "User" = r;

    fields
    {
        field(1; Type; Option)
        {
            Caption = 'Art';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
#pragma warning disable PC0020
        field(2; "Document Type"; Enum "Sales Document Type")
        {
            Caption = 'Document Type';
            NotBlank = true;
        }
#pragma warning restore PC0020
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Sales Header"."No." where("Document Type" = field("Document Type"));
        }
        field(4; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            NotBlank = true;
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

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Agent Name.';
        }
        field(10; "Main Agent"; Boolean)
        {
            Caption = 'Main Agent';
            Editable = false;
            ToolTip = 'Specifies the Main Agent.';
        }
        field(14; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Commission Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35780 - Field Removed - Use Commission Code 20 instead';
            ObsoleteTag = '26.2';
            trigger OnValidate()
            var
                User: Record User;
            begin
                "Commission %" := 0;

                if not "Manual Commission" then begin
                    "Manual Commission" := true;
                    "Changing Date" := CurrentDateTime();
                    User.Get(UserSecurityId());
                    "Changed by" := User."User Name";
                end else
                    if "Original Commission Code" = "Commission Code" then begin
                        "Manual Commission" := false;
                        "Changing Date" := 0DT;
                        "Changed by" := '';
                        if "Commission Code" = '' then
                            "Commission %" := "Original Commission %";
                    end;
            end;
        }
        field(15; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
            ToolTip = 'Specifies the Commission.';
            trigger OnValidate()
            var
                USer: Record User;
            begin
                "Commission Code 20" := '';

                if not "Manual Commission" then begin
                    "Manual Commission" := true;
                    "Changing Date" := CurrentDateTime();
                    USer.Get(UserSecurityId());
                    "Changed by" := USer."User Name";
                end else
                    if "Original Commission %" = "Commission %" then begin
                        "Manual Commission" := false;
                        "Changing Date" := 0DT;
                        "Changed by" := '';
                        if "Commission %" = 0 then
                            "Commission Code 20" := "Original Commission Code 20";
                    end;
            end;
        }
        field(16; "Manual Commission"; Boolean)
        {
            Caption = 'Manual Commission';
            ToolTip = 'Specifies the Manual Commission.';
        }
        field(17; "Original Commission %"; Decimal)
        {
            Caption = 'Original Commission %';
            ToolTip = 'Specifies the Original Commission.';
        }
        field(18; "Original Commission Code"; Code[20])
        {
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Original Commission Code.';

            ObsoleteState = Pending;
            ObsoleteReason = '#35780 - Field Removed - Use Original Commission Code 20 instead';
            ObsoleteTag = '26.2';
        }
        field(20; "Commission From Posted Invoice"; Boolean)
        {
            Caption = 'Commission From Posted Invoice';
        }
        field(21; "Commission Code 20"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";
            ToolTip = 'Specifies the Commission Code.';
            trigger OnValidate()
            var
                User: Record User;
            begin
                "Commission %" := 0;

                if not "Manual Commission" then begin
                    "Manual Commission" := true;
                    "Changing Date" := CurrentDateTime();
                    User.Get(UserSecurityId());
                    "Changed by" := User."User Name";
                end else
                    if "Original Commission Code 20" = "Commission Code 20" then begin
                        "Manual Commission" := false;
                        "Changing Date" := 0DT;
                        "Changed by" := '';
                        if "Commission Code 20" = '' then
                            "Commission %" := "Original Commission %";
                    end;
            end;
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
        field(102; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the Amount.';
        }
        field(103; "Amount Including VAT"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';
            ToolTip = 'Specifies the Amount Including VAT.';
        }
        field(104; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            ToolTip = 'Specifies the Discount Amount.';
        }
        field(105; "Base Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Base Amount';
            ToolTip = 'Specifies the Base Amount.';
        }
        field(106; "Commission Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Commission Amount';
            ToolTip = 'Specifies the Commission Amount.';
        }
        field(107; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(108; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(109; "Calculated Commission %"; Decimal)
        {
            Caption = 'Calculated Commission %';
            ToolTip = 'Specifies the Calculated Commission.';
        }
        field(110; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(111; "Discount Amount Including VAT"; Decimal)
        {
            Caption = 'Discount Amount Including VAT';
        }
        field(112; "Discount %"; Decimal)
        {
            Caption = 'Discount %';
        }
        field(120; "Manually Created Line"; Boolean)
        {
            Caption = 'Manually Created Line';
            ToolTip = 'Specifies the if line is manually created.';
            trigger OnValidate()
            begin
                "Manually Created Line by" := BETFNHelpersGeneral.ReturnUserId();
                "Manually Created Line at" := WorkDate();
            end;
        }
        field(121; "Manually Created Line by"; Code[50])
        {
            Caption = 'Manually Created Line by';
            ToolTip = 'Specifies the creation user.';
        }
        field(122; "Manually Created Line at"; Date)
        {
            Caption = 'Manually Created Line at';
            ToolTip = 'Specifies the creation date.';
        }
    }

    keys
    {
        key(Key1; Type, "Document Type", "Document No.", "Document Line No.", "Agent No.")
        {
        }
        key(Key2; "Document No.", "Document Line No.", "Agent No.", Type, "Document Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
}

