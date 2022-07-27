/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5079444 "BET FN EDI Size Conversion"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'EDI Size Conversion';
    DrillDownPageID = "BET FN EDI Size Conversion";
    LookupPageID = "BET FN EDI Size Conversion";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No. internal';
            TableRelation = Vendor;
        }
        field(31; "Vendor Size Run"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Size Run';
        }
        field(32; "Vendor Size"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Size';
        }
        field(33; "Size Run (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run (internal)';
            TableRelation = "BET FN Item Category Size Run"."Size Run" WHERE("Item Category Code" = FIELD("Item Category Code"));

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

                    if VendorSize_L <> '' then begin
                        if SizesAssigned_LT.Get("Size Run (internal)", VendorSize_L) then
                            "Size (internal)" := SizesAssigned_LT.Size;
                    end;

                end;
            end;
        }
        field(34; "Size (internal)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size (internal)';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run (internal)"));
        }
        field(40; "Vendor Item Category Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Item Category Code';
        }
        field(41; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(42; "Item Category Description"; Text[100])
        {

            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "BTE Item Category Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'BTE Item Category Code';
        }
        field(44; "MODA Item Category Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'MODA Item Category Code';
            TableRelation = "Item Category";
        }
        field(45; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
        }
        field(320; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No. internal")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(321; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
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