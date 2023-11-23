/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
table 5079308 "BET FN Posting Order Cor Hdr"
{
    // BEDAV USC 20.05.14 Modul aus Projekt-DB Eisbaer übernommen
    // BEDAV SF 22.02.16 new field 60
    // BEDAV SF 04.03.16 Field 15 von FlowField auf normales Feld
    //                   Field 16 von FlowField auf normales Feld
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 5 No. Series

    Caption = 'Post. Order Correction Header';
    DrillDownPageId = "BET FN Posted Order Cor Lt";
    LookupPageId = "BET FN Posted Order Cor Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; "Processing Date"; Date)
        {
            Caption = 'Processing Date';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(6; "Description 2"; Text[30])
        {
            Caption = 'Description 2';
        }
        field(7; "Cancel Reason Code"; Code[10])
        {
            Caption = 'Cancel Reason Code';
            TableRelation = "BET FN Cancel Reason";
        }
        field(8; "Order Season"; Code[10])
        {
            Caption = 'Order Season';
            TableRelation = "BET FN Season";
        }
        field(10; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Substitute,Cancel,New Shipment Date,,,,,Order Text';
            OptionMembers = Substitute,Cancel,"New Shipment Date",,,,,"Order Text";
        }
        field(11; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(12; "From Order No."; Code[20])
        {
            Caption = 'From Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
        }
        field(13; "To Order No."; Code[20])
        {
            Caption = 'To Order No.';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
        }
        field(15; "Customer Filter"; Code[100])
        {
            Caption = 'Customer Filter';
            TableRelation = Customer;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(16; "Shipment Date Filter"; Text[30])
        {
            Caption = 'Shipment Date Filter';
        }
        field(19; "New Shipment Date"; Date)
        {
            Caption = 'New Shipment Date';
        }
        field(20; "Correction Document No."; Code[20])
        {
            Caption = 'Correction Document No.';
        }
        field(30; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
        }
        field(31; "Creation Time"; Time)
        {
            Caption = 'Creation Time';
        }
        field(32; "Created by"; Code[50])
        {
            Caption = 'Created by';
            Description = 'BEDAV USC 01.09.14 Code20 => Code50';
        }
        field(40; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
        }
        field(41; "Agent Filter"; Text[250])
        {
            Caption = 'Agent Filter';
            TableRelation = "BET FN Agent";
        }
        field(45; "Process Sales Orders"; Boolean)
        {
            Caption = 'Process Sales Orders';
        }
        field(47; "Cancel Reason Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Cancel Reason".Description where(Code = field("Cancel Reason Code")));
            Caption = 'Cancel Reason Description';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Cancel Reason";
        }
        field(50; "No. of Correction Entries"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Posting Order Cor Ent" where("Posted Corr. Document No." = field("No.")));
            Caption = 'No. of Correction Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "By Substitute Save Price/Disc"; Boolean)
        {
            Caption = 'By Substitute Save Price/Disc';
            Description = 'BEDAV SF 22.02.16';

            trigger OnValidate()
            begin
                TestField(Type, Type::Substitute);
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnDelete()
    var
        PostCorrDocLine_LT: Record "BET FN Posting Order Cor Ln";
    begin
        PostCorrDocLine_LT.SetRange("Document No.", "No.");
        PostCorrDocLine_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        "Creation Date" := WorkDate();
        "Creation Time" := Time();
        "Created by" := BETFNHelpersGeneral.ReturnUserId();
    end;
}

