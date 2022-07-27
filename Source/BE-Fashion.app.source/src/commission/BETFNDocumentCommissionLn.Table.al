/// <summary>
/// [commission]
/// Modules: 
/// </summary>
table 5079336 "BET FN Document Commission Ln"
{
    // BEDAV USC 04.07.13 neuer clustered Key
    // BEDAV SF 20.03.15 new field 20
    // BEDAV SF 04.05.15 new fields 120..122

    Caption = 'Document Commission Line';
    DrillDownPageID = "BET FN Document Commission Lns";
    LookupPageID = "BET FN Document Commission Lns";
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Art';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(2; "Document Type"; Enum "Sales Document Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            NotBlank = true;
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Sales Header"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(4; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Line No.';
            NotBlank = true;
        }
        field(5; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            NotBlank = true;
            TableRelation = "BET FN Agent";
        }
        field(7; "Agent Name"; Text[50])
        {

            CalcFormula = Lookup("BET FN Agent".Description WHERE(Code = FIELD("Agent No.")));
            Caption = 'Agent Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Main Agent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Main Agent';
            Editable = false;
        }
        field(14; "Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            TableRelation = "BET FN Commission";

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
            DataClassification = CustomerContent;
            Caption = 'Commission %';

            trigger OnValidate()
            var
                USer: Record User;
            begin
                "Commission Code" := '';

                if not "Manual Commission" then begin
                    "Manual Commission" := true;
                    "Changing Date" := CurrentDateTime();
                    User.Get(UserSecurityId());
                    "Changed by" := User."User Name";
                end else
                    if "Original Commission %" = "Commission %" then begin
                        "Manual Commission" := false;
                        "Changing Date" := 0DT;
                        "Changed by" := '';
                        if "Commission %" = 0 then
                            "Commission Code" := "Original Commission Code";
                    end;
            end;
        }
        field(16; "Manual Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manual Commission';
        }
        field(17; "Original Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Original Commission %';
        }
        field(18; "Original Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Original Commission Code';
            TableRelation = "BET FN Commission";
        }
        field(20; "Commission From Posted Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission From Posted Invoice';
            Description = 'BEDAV SF 20.03.15';
        }
        field(100; "Changed by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Changed by';
            TableRelation = User."User Name";
        }
        field(101; "Changing Date"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Changing Date';
            Editable = false;
        }
        field(102; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
        }
        field(103; "Amount Including VAT"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';
        }
        field(104; "Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount';
        }
        field(105; "Base Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Base Amount';
        }
        field(106; "Commission Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Commission Amount';
        }
        field(107; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(108; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(109; "Calculated Commission %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculated Commission %';
        }
        field(110; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(111; "Discount Amount Including VAT"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Including VAT';
        }
        field(112; "Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount %';
        }
        field(120; "Manually Created Line"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Created Line';
            Description = 'BEDAV SF 04.05.15';

            trigger OnValidate()
            begin
                "Manually Created Line by" := UserId();
                "Manually Created Line at" := WorkDate();
            end;
        }
        field(121; "Manually Created Line by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Created Line by';
            Description = 'BEDAV SF 04.05.15';
        }
        field(122; "Manually Created Line at"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Created Line at';
            Description = 'BEDAV SF 04.05.15';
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
}

