/// <summary>
/// [agent]
/// Modules: 
/// </summary>
table 5079237 "BET FN Agents Assigned"
{
    // [commission]
    // beterna BL 29.09.2017 : Feld 3 Text30 -> Text50

    Caption = 'Agents Assigned';
    DrillDownPageID = "BET FN Agents Assigned List";
    LookupPageID = "BET FN Agents Assigned List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Main Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Agent No.';
            TableRelation = "BET FN Agent";
        }
        field(2; "Sub Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sub Agent No.';
            TableRelation = "BET FN Agent";

            trigger OnValidate()
            var
                Agent_LT: Record "BET FN Agent";
                NoCannotBeTheSameErr: Label '%1 and %2 could not be the same.', Comment = '%1: FieldCaption("Main Agent No."), %2: FieldCaption("Sub Agent No.")';
            begin
                if "Sub Agent No." <> '' then begin
                    Agent_LT.Get("Sub Agent No.");
                    Agent_LT.CalcFields("No. of Sub Agents");
                    Agent_LT.TestField("No. of Sub Agents", 0);
                    if "Main Agent No." = "Sub Agent No." then
                        Error(NoCannotBeTheSameErr, FieldCaption("Main Agent No."), FieldCaption("Sub Agent No."));
                    "Commission Code (Sub Agent)" := Agent_LT."Commission Code";
                    "Commission % (Sub Agent)" := Agent_LT."Commission %";
                end else begin
                    "Commission Code (Sub Agent)" := '';
                    "Commission % (Sub Agent)" := 0;
                end;
            end;
        }
        field(3; "Name (Sub Agent)"; Text[50])
        {

            CalcFormula = Lookup("BET FN Agent".Description WHERE(Code = FIELD("Sub Agent No.")));
            Caption = 'Name (Sub Agent)';
            Description = 'beterna KU BL 29.09.2017 Text30 -> Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Commission Code (Sub Agent)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code (Sub Agent)';
            TableRelation = "BET FN Commission";

            trigger OnValidate()
            begin
                "Commission % (Sub Agent)" := 0;
            end;
        }
        field(5; "Commission % (Sub Agent)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Commission % (Sub Agent)';

            trigger OnValidate()
            begin
                "Commission Code (Sub Agent)" := '';
            end;
        }
    }

    keys
    {
        key(Key1; "Main Agent No.", "Sub Agent No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

