/// <summary>
/// [edi]
/// Modules: 
/// </summary>
#pragma warning disable LC0048
table 5407707 "BET FN EDI Partner Order Type"
{
    Caption = 'EDI Partner Assigned Order Type';
    LookupPageId = "BET FN EDI Partner Order Type";
    DrillDownPageId = "BET FN EDI Partner Order Type";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(2; "Order Type"; Enum "BET FN EDI Partner Order Type")
        {
            Caption = 'Order Type';
            ToolTip = 'Specifies the Order Type.';
        }
        field(3; "Order Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
#pragma warning disable AL0603 // #37785 Type Option in "BET FN Order Type" will be replaced in the future
            TableRelation = "BET FN Order Type".Code where(Type = field("Order Type"));
#pragma warning restore AL0603
            ToolTip = 'Specifies the Order Code.';
        }
        field(5; "OUT ORDERS Code"; Code[3])
        {
            Caption = 'OUT ORDERS Code';
            ToolTip = 'Specifies the OUT ORDERS Code.';
        }
        field(6; "Create OUT ORDRSP"; Enum "BET FN EDI OUT Processing Type")
        {
            Caption = 'Create OUT ORDRSP';
            ToolTip = 'Specifies if OUT ORDRSP is created.';
            ValuesAllowed = " ", "Sales Order Release", "Whse. Shipment Creation";

            trigger OnValidate()
            begin
                if not ("Create OUT ORDRSP" in ["Create OUT ORDRSP"::" ", "Create OUT ORDRSP"::"Sales Order Release", "Create OUT ORDRSP"::"Whse. Shipment Creation"]) then
                    Error('The value "%1" is not allowed for the field "Create OUT ORDRSP".', Format("Create OUT ORDRSP"));
            end;
        }
        field(7; "Create OUT PRICAT"; Option)
        {
            Caption = 'Create OUT PRICAT';
            OptionCaption = ' ,Sales Order Release,Whse. Shipment Post';
            OptionMembers = " ","Sales Order Release","Whse. Shipment Post";
            ToolTip = 'Specifies if OUT PRICAT is created.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37987 Pending - Replaced by enum: use CreateOUTPRICAT instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
        }
        field(70; "CreateOUTPRICAT"; Enum "BET FN EDI OUT Processing Type")
        {
            Caption = 'Create OUT PRICAT';
            ToolTip = 'Specifies if OUT PRICAT is created.';
            ValuesAllowed = " ", "Sales Order Release", "Whse. Shipment Post";

            trigger OnValidate()
            begin
                if not ("CreateOUTPRICAT" in ["CreateOUTPRICAT"::" ", "CreateOUTPRICAT"::"Sales Order Release", "CreateOUTPRICAT"::"Whse. Shipment Post"]) then
                    Error('The value "%1" is not allowed for the field "CreateOUTPRICAT".', Format("CreateOUTPRICAT"));
            end;
        }
        field(8; "Create OUT ORDER"; Option)
        {
            Caption = 'Create OUT ORDERS';
            OptionCaption = 'Manual,Purchase Order Release';
            OptionMembers = Manual,"Purchase Order Release";
            ToolTip = 'Specifies if OUT ORDER is created.';
            ObsoleteState = Pending;
            ObsoleteReason = '#37987 Pending - Replaced by enum: use CreateOUTORDERS instead (Removed-On-Version)';
            ObsoleteTag = '26.0';
        }
        field(80; "CreateOUTORDERS"; Enum "BET FN EDI OUT Processing Type")
        {
            Caption = 'Create OUT ORDERS';
            ToolTip = 'Specifies if OUT ORDERS is created.';
            ValuesAllowed = " ", Manual, "Purchase Order Release";

            trigger OnValidate()
            begin
                if not ("CreateOUTORDERS" in ["CreateOUTORDERS"::" ", "CreateOUTORDERS"::"Manual", "CreateOUTORDERS"::"Purchase Order Release"]) then
                    Error('The value "%1" is not allowed for the field "CreateOUTORDERS".', Format("CreateOUTORDERS"));
            end;
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "Order Type", "Order Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    begin
#pragma warning disable LC0048
        Error('Verboten.');
#pragma warning restore LC0048
    end;
}
#pragma warning restore LC0048