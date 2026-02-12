/// <summary>
/// [restacking]
/// </summary>
table 5594115 "BET FN Restacking Scan Request"
{
    Caption = 'Restacking Scan Request';
    DrillDownPageId = "BET FN Restacking Scan Reqs.";
    LookupPageId = "BET FN Restacking Scan Reqs.";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "BET FN Restacking Header";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Document No..';
        }
        field(2; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the From Location Code.';
        }
        field(5; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the To Location Code.';
        }
        field(6; "Request Created User"; Code[50])
        {
            Caption = 'Request Created User';
            TableRelation = User;
            ObsoleteState = Removed;
            ObsoleteReason = '#28857 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Request Created User.';
        }
        field(7; "Request Created Date"; Date)
        {
            Caption = 'Request Created Date';
            ObsoleteState = Removed;
            ObsoleteReason = '#28857 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Request Created Date.';
        }
        field(8; "Request Created Time"; Time)
        {
            Caption = 'Request Created Time';
            ObsoleteState = Removed;
            ObsoleteReason = '#28857 Removed - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the Request Created Time.';
        }
        field(10; "Scan started"; Boolean)
        {
            Caption = 'Scan started';
            ToolTip = 'Specifies the Scan started.';
            trigger OnValidate()
            begin
                if "Scan started" then begin
                    "Scan started from User" := BETFNHelpersGeneral.ReturnUserId();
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
            TableRelation = User;
            ToolTip = 'Specifies the Scan started from User.';
        }
        field(12; "Scan started Date"; Date)
        {
            Caption = 'Scan started Date';
            ToolTip = 'Specifies the Scan started Date.';
        }
        field(13; "Scan started Time"; Time)
        {
            Caption = 'Scan started Time';
            ToolTip = 'Specifies the Scan started Time.';
        }
        field(14; "Scan finished"; Boolean)
        {
            Caption = 'Scan finished';
            ToolTip = 'Specifies the Scan finished.';
            trigger OnValidate()
            begin
                if "Scan finished" then begin
                    "Scan finished from User" := BETFNHelpersGeneral.ReturnUserId();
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
            TableRelation = User;
            ToolTip = 'Specifies the Scan finished from User.';
        }
        field(16; "Scan finished Date"; Date)
        {
            Caption = 'Scan finished Date';
            ToolTip = 'Specifies the Scan finished Date.';
        }
        field(17; "Scan finished Time"; Time)
        {
            Caption = 'Scan finished Time';
            ToolTip = 'Specifies the Scan finished Time.';
        }
        field(18; "Requestlist Printed"; Boolean)
        {
            Caption = 'Requestlist Printed';
            ToolTip = 'Specifies the Requestlist Printed.';
        }
        field(19; "Document finished"; Boolean)
        {
            Caption = 'Document Finished';
        }
        field(20; "Automatic Doc. finished"; Boolean)
        {
            Caption = 'Automatic Document finished';
        }
        field(40; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(50; "Sub Document No."; Code[20])
        {
            Caption = 'Sub Document No.';
            ToolTip = 'Specifies the Sub Document No..';
        }
        field(100; "From Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("From Location Code")));
            Caption = 'From Location Name';
            Editable = false;
            FieldClass = FlowField;
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the From Location Name.';
        }
        field(110; "To Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To Location Code")));
            Caption = 'To Location Name';
            Editable = false;
            FieldClass = FlowField;
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the To Location Name.';
        }
        field(3; "Shipped Quantity"; Decimal)
        {
            Caption = 'Shipped Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Shipped Quantity of the document.';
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

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnInsert()
    begin
        TestField("Document No.");
        TestField("From Location Code");
        TestField("To Location Code");
    end;
}

