/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581078 "BET FN Item Restg Scan Request"
{
    Caption = 'Item Restacking Scan Request';
    DrillDownPageID = "BET FN Item Restg Scan Rqsts";
    LookupPageID = "BET FN Item Restg Scan Rqsts";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "BET FN Item Restg Header";
            DataClassification = CustomerContent;
        }
        field(2; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            NotBlank = true;
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(3; "From Source Company"; Text[30])
        {
            Caption = 'From Source Company';
            TableRelation = Company.Name;
            DataClassification = CustomerContent;
        }
        field(4; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            NotBlank = true;
            TableRelation = Location;
            DataClassification = CustomerContent;
        }
        field(5; "To Source Company"; Text[30])
        {
            Caption = 'To Source Company';
            TableRelation = Company.Name;
            DataClassification = CustomerContent;
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }
        field(7; "Sub Document No."; Code[20])
        {
            Caption = 'Sub Document No.';
            DataClassification = CustomerContent;
        }
        field(10; "Scan Request Printed"; Boolean)
        {
            Caption = 'Scan Request Printed';
            DataClassification = CustomerContent;
        }
        field(11; "Request Created User"; Code[50])
        {
            Caption = 'Request Created User';
            TableRelation = User;
            DataClassification = CustomerContent;
        }
        field(12; "Request Created Date"; Date)
        {
            Caption = 'Request Created Date';
            DataClassification = CustomerContent;
        }
        field(13; "Request Created Time"; Time)
        {
            Caption = 'Request Created Time';
            DataClassification = CustomerContent;
        }
        field(14; "Scan started"; Boolean)
        {
            Caption = 'Scan started';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Scan started" then begin
                    "Scan started from User" := UserId();
                    "Scan started Date" := WorkDate();
                    "Scan started Time" := Time;
                end else begin
                    "Scan started from User" := '';
                    "Scan started Date" := 0D;
                    "Scan started Time" := 0T;
                end;
            end;
        }
        field(15; "Scan started from User"; Code[50])
        {
            Caption = 'Scan started from User';
            TableRelation = User;
            DataClassification = CustomerContent;
        }
        field(16; "Scan started Date"; Date)
        {
            Caption = 'Scan started Date';
            DataClassification = CustomerContent;
        }
        field(17; "Scan started Time"; Time)
        {
            Caption = 'Scan started Time';
            DataClassification = CustomerContent;
        }
        field(18; "Scan finished"; Boolean)
        {
            Caption = 'Scan finished';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Scan finished" then begin
                    "Scan finished from User" := UserId();
                    "Scan finished Date" := WorkDate();
                    "Scan finished Time" := Time;
                end else begin
                    "Scan finished from User" := '';
                    "Scan finished Date" := 0D;
                    "Scan finished Time" := 0T;
                end;
            end;
        }
        field(19; "Scan finished from User"; Code[50])
        {
            Caption = 'Scan finished from User';
            TableRelation = User;
            DataClassification = CustomerContent;
        }
        field(20; "Scan finished Date"; Date)
        {
            Caption = 'Scan finished Date';
            DataClassification = CustomerContent;
        }
        field(21; "Scan finished Time"; Time)
        {
            Caption = 'Scan finished Time';
            DataClassification = CustomerContent;
        }
        field(22; "Document finished"; Boolean)
        {
            Caption = 'Document Finished';
            DataClassification = CustomerContent;
        }
        field(100; "From Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "From Location Address"; Text[100])
        {
            CalcFormula = Lookup(Location.Address WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "From Location City"; Text[30])
        {
            CalcFormula = Lookup(Location.City WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "From Location Post Code"; Code[20])
        {
            CalcFormula = Lookup(Location."Post Code" WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "From Location Coun./Reg. Code"; Code[10])
        {
            CalcFormula = Lookup(Location."Country/Region Code" WHERE(Code = FIELD("From Location Code")));
            Caption = 'From Location Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "To Location Name"; Text[100])
        {
            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "To Location Address"; Text[100])
        {
            CalcFormula = Lookup(Location.Address WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "To Location City"; Text[30])
        {
            CalcFormula = Lookup(Location.City WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(108; "To Location Post Code"; Code[20])
        {
            CalcFormula = Lookup(Location."Post Code" WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(109; "To Location Coun./Reg. Code"; Code[10])
        {
            CalcFormula = Lookup(Location."Country/Region Code" WHERE(Code = FIELD("To Location Code")));
            Caption = 'To Location Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "From Location Code", "To Location Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }
}

