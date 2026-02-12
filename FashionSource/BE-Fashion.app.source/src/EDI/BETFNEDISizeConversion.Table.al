/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079444 "BET FN EDI Size Conversion"
{

    Caption = 'EDI Size Conversion';
    DrillDownPageId = "BET FN EDI Size Conversion";
    LookupPageId = "BET FN EDI Size Conversion";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Size Runs Total" = r,
                      tabledata "BET FN Sizes Assigned" = r;

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            Caption = 'Vendor No. internal';
            TableRelation = Vendor;
            ToolTip = 'Specifies the internal Vendor No.';
        }
        field(31; "Vendor Size Run"; Code[35])
        {
            Caption = 'Vendor Size Run';
            ToolTip = 'Specifies the Vendor Size Run.';
        }
        field(32; "Vendor Size"; Code[35])
        {
            Caption = 'Vendor Size';
            ToolTip = 'Specifies the Vendor Size.';
        }
        field(33; "Size Run (internal)"; Code[10])
        {
            Caption = 'Size Run (internal)';
            TableRelation = "BET FN Item Category Size Run"."Size Run" where("Item Category Code" = field("Item Category Code"));
            ToolTip = 'Specifies the Size Run (internal).';
            trigger OnValidate()
            var
                SizeRunsTotal_LT: Record "BET FN Size Runs Total";
                SizesAssigned_LT: Record "BET FN Sizes Assigned";
                VendorSize_L: Code[10];
            begin
                if "Size Run (internal)" <> xRec."Size Run (internal)" then
                    "Size (internal)" := '';

                if ("Size Run (internal)" <> '') and
                   (SizeRunsTotal_LT.Get("Size Run (internal)"))
                then begin
                    VendorSize_L := CopyStr("Vendor Size", 1, MaxStrLen(VendorSize_L));
                    if VendorSize_L = '' then
                        VendorSize_L := CopyStr("Vendor Size Run", 1, MaxStrLen(VendorSize_L));

                    if VendorSize_L <> '' then
                        if SizesAssigned_LT.Get("Size Run (internal)", VendorSize_L) then
                            "Size (internal)" := SizesAssigned_LT.Size;

                end;
            end;
        }
        field(34; "Size (internal)"; Code[10])
        {
            Caption = 'Size (internal)';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run (internal)"));
            ToolTip = 'Specifies the Size (internal).';
        }
        field(40; "Vendor Item Category Code"; Code[35])
        {
            Caption = 'Vendor Item Category Code';
        }
        field(41; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(42; "Item Category Description"; Text[100])
        {

            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "BTE Item Category Code"; Code[35])
        {
            Caption = 'BTE Item Category Code';
        }
        field(44; "MODA Item Category Code"; Code[35])
        {
            Caption = 'MODA Item Category Code';
            TableRelation = "Item Category";
        }
        field(45; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(320; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No. internal")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(321; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ToolTip = 'Specifies the Creation Date.';
        }
    }

    keys
    {
        key(Key1; "Vendor No. internal", "Vendor Size Run", "Vendor Size", "Vendor Item Category Code", "BTE Item Category Code", "MODA Item Category Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}