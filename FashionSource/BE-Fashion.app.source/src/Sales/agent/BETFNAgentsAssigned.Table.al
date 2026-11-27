/// <summary>
/// [agent]
/// Modules: 
/// </summary>
table 5079237 "BET FN Agents Assigned"
{
    // [commission]

    Caption = 'Agents Assigned';
    DrillDownPageId = "BET FN Agents Assigned List";
    LookupPageId = "BET FN Agents Assigned List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Agent" = r;

    fields
    {
        field(1; "Main Agent No."; Code[20])
        {
            Caption = 'Main Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Main Agent No.';
        }
        field(2; "Sub Agent No."; Code[20])
        {
            Caption = 'Sub Agent No.';
            TableRelation = "BET FN Agent";
            ToolTip = 'Specifies the Sub Agent No.';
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
                end else begin
#pragma warning disable AL0432
                    "Commission Code (Sub Agent)" := '';
                    "Commission % (Sub Agent)" := 0;
#pragma warning restore AL0432
                end;
            end;
        }
        field(3; "Name (Sub Agent)"; Text[50])
        {

            CalcFormula = lookup("BET FN Agent".Description where(Code = field("Sub Agent No.")));
            Caption = 'Name (Sub Agent)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Name (Sub Agent).';
        }
        field(4; "Commission Code (Sub Agent)"; Code[20])
        {
            Caption = 'Commission Code (Sub Agent)';
            ObsoleteState = Pending;
            ObsoleteReason = 'Moved to "BETFN Comm Code (Sub Agent)" in the BE-terna Fashion Commission extension of "BET FN Agents Assigned" (will be removed in 31.0)';
            ObsoleteTag = '29.0';
#pragma warning disable AL0432
            TableRelation = "BET FN Commission";
#pragma warning restore AL0432
            ToolTip = 'Specifies the Commission Code (Sub Agent).';
            trigger OnValidate()
            begin
                "Commission % (Sub Agent)" := 0;
            end;
        }
        field(5; "Commission % (Sub Agent)"; Decimal)
        {
            Caption = 'Commission % (Sub Agent)';
            ObsoleteState = Pending;
            ObsoleteReason = 'Moved to "BETFN Comm Rate (Sub Agent)" in the BE-terna Fashion Commission extension of "BET FN Agents Assigned" (will be removed in 31.0)';
            ObsoleteTag = '29.0';
            ToolTip = 'Specifies the Commission % (Sub Agent).';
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

