/// <summary>
/// [sales-zone]
/// Modules: 
/// </summary>
table 5079389 "BET FN Sales Area"
{
    Caption = 'Sales Area';
    DrillDownPageID = "BET FN Sales Area";
    LookupPageID = "BET FN Sales Area";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Area Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Area Code';
            TableRelation = "BET FN Sales Zone";
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(3; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(4; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            InitValue = "Sales Zone";
            OptionCaption = 'Division,Main Waregroup,Item Category,Sales Zone';
            OptionMembers = Division,"Main Waregroup","Item Category","Sales Zone";

            trigger OnValidate()
            begin
                if Type = Type::"Sales Zone" then
                    Validate(Code, "Area Code");
            end;
        }
        field(5; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            TableRelation = if (Type = CONST(Division)) "BET FN Division"
            else
            if (Type = CONST("Main Waregroup")) "BET FN Main Waregroup"
            else
            if (Type = CONST("Item Category")) "Item Category"
            else
            if (Type = CONST("Sales Zone")) "BET FN Sales Zone";

            trigger OnValidate()
            begin
                case Type of
                    Type::Division:
                        if Division_GT.Get(Code) then
                            Description := Division_GT.Description;
                    Type::"Main Waregroup":
                        if MainWaregroup_GT.Get(Code) then
                            Description := MainWaregroup_GT.Description;
                    Type::"Item Category":
                        if ItemCategory_GT.Get(Code) then
                            Description := ItemCategory_GT.Description;
                    Type::"Sales Zone":
                        if SalesZone_GT.Get("Area Code") then
                            Description := SalesZone_GT.Description;
                end;
            end;
        }
        field(6; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Editable = false;
        }
        field(7; "Area"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Area';
        }
    }

    keys
    {
        key(Key1; "Area Code", "Location Code", "Start Date", Type, "Code")
        {
            Clustered = true;
            SumIndexFields = "Area";
        }
        key(Key2; "Location Code", "Area Code", "Start Date", Type, "Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Division_GT: Record "BET FN Division";
        MainWaregroup_GT: Record "BET FN Main Waregroup";
        ItemCategory_GT: Record "Item Category";
        SalesZone_GT: Record "BET FN Sales Zone";
}

