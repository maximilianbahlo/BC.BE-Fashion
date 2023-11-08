/// <summary>
/// [pullback]
/// </summary>
table 5594104 "BET FN Pull Back Scan Request"
{
    Caption = 'Pull Back Scan Request';
    DrillDownPageId = "BET FN Pull Back Scan Req.s";
    LookupPageId = "BET FN Pull Back Scan Req.s";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Pull Back Header";
        }
        field(2; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location;
        }
        field(5; "To Location Code"; Code[10])
        {
            Caption = 'To Location Code';
            DataClassification = CustomerContent;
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
        field(10; "Scan Started"; Boolean)
        {
            Caption = 'Scan Started';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Scan Started" then begin
                    "Scan Started from User" := UserId();
                    "Scan Started Date" := WorkDate();
                    "Scan Started Time" := Time();
                end else begin
                    "Scan Started from User" := '';
                    "Scan Started Date" := 0D;
                    "Scan Started Time" := 0T;
                end;
            end;
        }
        field(11; "Scan Started from User"; Code[50])
        {
            Caption = 'Scan Started from User';
            DataClassification = CustomerContent;
            TableRelation = User;
        }
        field(12; "Scan Started Date"; Date)
        {
            Caption = 'Scan Started Date';
            DataClassification = CustomerContent;
        }
        field(13; "Scan Started Time"; Time)
        {
            Caption = 'Scan Started Time';
            DataClassification = CustomerContent;
        }
        field(14; "Scan Finished"; Boolean)
        {
            Caption = 'Scan Finished';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Scan Finished" then begin
                    "Scan Finished from User" := UserId();
                    "Scan Finished Date" := WorkDate();
                    "Scan Finished Time" := Time();
                end else begin
                    "Scan Finished from User" := '';
                    "Scan Finished Date" := 0D;
                    "Scan Finished Time" := 0T;
                end;
            end;
        }
        field(15; "Scan Finished from User"; Code[50])
        {
            Caption = 'Scan Finished from User';
            DataClassification = CustomerContent;
            TableRelation = User;
        }
        field(16; "Scan Finished Date"; Date)
        {
            Caption = 'Scan Finished Date';
            DataClassification = CustomerContent;
        }
        field(17; "Scan Finished Time"; Time)
        {
            Caption = 'Scan Finished Time';
            DataClassification = CustomerContent;
        }
        field(18; "Requestlist Printed"; Boolean)
        {
            Caption = 'Requestlist Printed';
            DataClassification = CustomerContent;
        }
        field(19; "Document Finished"; Boolean)
        {
            Caption = 'Document Finished';
            DataClassification = CustomerContent;
        }
        field(20; "From Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("From Location Code")));
            Caption = 'From Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "To Location Name"; Text[100])
        {
            CalcFormula = lookup(Location.Name where(Code = field("To Location Code")));
            Caption = 'To Location Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Quantity Calculated"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Calculated';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Description = 'tmp';
        }
        field(101; "Quantity Picked"; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity Picked';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Description = 'tmp';
        }
        field(102; "Inventory Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Inventory Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Description = 'tmp';
        }
        field(3; "Shipped Quantity"; Decimal)
        {
            Caption = 'Shipped Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
            begin
                BETFNPullBackMgt.CheckPartlyPostingAllowed(Rec);
            end;
        }

        // beterna CLI 10.11.21 Tabelle nicht vorhanden...
        // field(62700; Description; Text[30])
        // {
        //     CalcFormula = lookup (Table61330.Field5 where(Field1 = field("Document No.")));
        //     CaptionML = DEU = 'Beschreibung',
        //                 ENU = 'Description',
        //                 ESP = 'Descripción',
        //                 FRA = 'Désignation',
        //                 HUN = 'Leírás',
        //                 ITA = 'Descrizione',
        //                 NLD = 'Omschrijving';
        //     FieldClass = FlowField;
        // }
        // ...beterna CLI 10.11.21
    }

    keys
    {
        key(Key1; "Document No.", "From Location Code")
        {
            Clustered = true;
        }
        key(Key2; "From Location Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Request Created User" := UserId();
        "Request Created Date" := WorkDate();
        "Request Created Time" := Time();
    end;
}

