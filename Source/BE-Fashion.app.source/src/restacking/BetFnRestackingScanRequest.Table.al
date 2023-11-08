/// <summary>
/// [restacking]
/// </summary>
table 5594115 "BET FN Restacking Scan Request"
{
    Caption = 'Restacking Scan Request';
    DrillDownPageId = "BET FN Restacking Scan Reqs.";
    LookupPageId = "BET FN Restacking Scan Reqs.";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "BET FN Restacking Header";
            ValidateTableRelation = false;
        }
        field(2; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Location;
        }
        field(5; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Location;
        }
        field(6; "Request Created User"; Code[50])
        {
            Caption = 'Request Created User';
            DataClassification = CustomerContent;
            TableRelation = User;
        }
        field(7; "Request Created Date"; Date)
        {
            Caption = 'Request Created Date';
            DataClassification = CustomerContent;
        }
        field(8; "Request Created Time"; Time)
        {
            Caption = 'Request Created Time';
            DataClassification = CustomerContent;
        }
        field(10; "Scan started"; Boolean)
        {
            Caption = 'Scan started';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Scan started" then begin
                    "Scan started from User" := UserId();
                    "Scan started Date" := WorkDate();
                    "Scan started Time" := Time();
                end else begin
                    "Scan started from User" := '';
                    "Scan started Date" := 0D;
                    "Scan started Time" := 0T;
                end;
            end;
        }
        field(11; "Scan started from User"; Code[50])
        {
            Caption = 'Scan started from User';
            DataClassification = CustomerContent;
            TableRelation = User;
        }
        field(12; "Scan started Date"; Date)
        {
            Caption = 'Scan started Date';
            DataClassification = CustomerContent;
        }
        field(13; "Scan started Time"; Time)
        {
            Caption = 'Scan started Time';
            DataClassification = CustomerContent;
        }
        field(14; "Scan finished"; Boolean)
        {
            Caption = 'Scan finished';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Scan finished" then begin
                    "Scan finished from User" := UserId();
                    "Scan finished Date" := WorkDate();
                    "Scan finished Time" := Time();
                end else begin
                    "Scan finished from User" := '';
                    "Scan finished Date" := 0D;
                    "Scan finished Time" := 0T;
                end;
            end;
        }
        field(15; "Scan finished from User"; Code[50])
        {
            Caption = 'Scan finished from User';
            DataClassification = CustomerContent;
            TableRelation = User;
        }
        field(16; "Scan finished Date"; Date)
        {
            Caption = 'Scan finished Date';
            DataClassification = CustomerContent;
        }
        field(17; "Scan finished Time"; Time)
        {
            Caption = 'Scan finished Time';
            DataClassification = CustomerContent;
        }
        field(18; "Requestlist Printed"; Boolean)
        {
            Caption = 'Requestlist Printed';
            DataClassification = CustomerContent;
        }
        field(19; "Document finished"; Boolean)
        {
            Caption = 'Document Finished';
            DataClassification = CustomerContent;
        }
        field(20; "Automatic Doc. finished"; Boolean)
        {
            Caption = 'Automatic Document finished';
            DataClassification = CustomerContent;
        }
        field(40; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50; "Sub Document No."; Code[20])
        {
            Caption = 'Sub Document No.';
            DataClassification = CustomerContent;
        }
        field(100; "From Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("From Location Code")));
            Caption = 'From Location Name';
            Editable = false;
            FieldClass = FlowField;
            NotBlank = true;
            TableRelation = Location;
        }
        field(110; "To Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To Location Code")));
            Caption = 'To Location Name';
            Editable = false;
            FieldClass = FlowField;
            NotBlank = true;
            TableRelation = Location;
        }
        field(3; "Shipped Quantity"; Decimal)
        {
            Caption = 'Shipped Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
            begin
                BETFNRestackingMgt.CheckPartlyPostingAllowed(Rec);
            end;
        }
    }

    keys
    {
        key(Key1; "Document No.", "From Location Code", "To Location Code")
        {
            Clustered = true;
        }
        key(Key2; "From Location Code", "To Location Code")
        {
        }
        key(Key3; "Sub Document No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        TestField("Document No.");
        TestField("From Location Code");
        TestField("To Location Code");
    end;
}

