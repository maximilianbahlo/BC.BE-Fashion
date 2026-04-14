/// <summary>
/// [sales-zone]
/// Modules: 
/// </summary>
table 5079389 "BET FN Sales Area"
{
    Caption = 'Sales Area';
    DrillDownPageId = "BET FN Sales Area";
    LookupPageId = "BET FN Sales Area";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Division" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "BET FN Sales Zone" = r,
                      tabledata "Item Category" = r;

    fields
    {
        field(1; "Area Code"; Code[10])
        {
            Caption = 'Area Code';
            TableRelation = "BET FN Sales Zone";
            ToolTip = 'Specifies the Area Code.';
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the Start Date.';
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            InitValue = "Sales Zone";
            OptionCaption = 'Division,Main Waregroup,Item Category,Sales Zone';
            OptionMembers = Division,"Main Waregroup","Item Category","Sales Zone";
            ToolTip = 'Specifies the Type.';
            trigger OnValidate()
            begin
                if Type = Type::"Sales Zone" then
                    Validate(Code, "Area Code");
            end;
        }
        field(5; "Code"; Code[20])
        {
            Caption = 'Code';
            TableRelation = if (Type = const(Division)) "BET FN Division"
            else
            if (Type = const("Main Waregroup")) "BET FN Main Waregroup"
            else
            if (Type = const("Item Category")) "Item Category"
            else
            if (Type = const("Sales Zone")) "BET FN Sales Zone";
            ToolTip = 'Specifies the Code.';
            trigger OnValidate()
            begin
                case Type of
                    Type::Division:
                        if Division_GT.Get(CopyStr(Code, 1, MaxStrLen(Division_GT."Code"))) then
                            Description := Division_GT.Description;
                    Type::"Main Waregroup":
                        if MainWaregroup_GT.Get(CopyStr(Code, 1, MaxStrLen(MainWaregroup_GT."Code"))) then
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
            Caption = 'Description';
            Editable = false;
            ToolTip = 'Specifies the Description.';
        }
        field(7; "Area"; Decimal)
        {
            Caption = 'Area';
            ToolTip = 'Specifies the Area.';
        }
    }

    keys
    {
        key(Key1; "Area Code", "Location Code", "Start Date", Type, "Code")
        {
            Clustered = true;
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
        SalesZone_GT: Record "BET FN Sales Zone";
        ItemCategory_GT: Record "Item Category";
}

