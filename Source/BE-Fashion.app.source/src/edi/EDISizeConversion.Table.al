table 5079444 "EDI Size Conversion"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code

    Caption = 'EDI Size Conversion';
    DrillDownPageID = "EDI Size Conversion";
    LookupPageID = "EDI Size Conversion";

    fields
    {
        field(1; "Vendor No. internal"; Code[20])
        {
            Caption = 'Vendor No. internal';
            TableRelation = Vendor;
        }
        field(31; "Vendor Size Run"; Code[35])
        {
            Caption = 'Vendor Size Run';
        }
        field(32; "Vendor Size"; Code[35])
        {
            Caption = 'Vendor Size';
        }
        field(33; "Size Run (internal)"; Code[10])
        {
            Caption = 'Size Run (internal)';
            TableRelation = "Item Category Size Run"."Size Run" WHERE("Item Category Code" = FIELD("Item Category Code"));

            trigger OnValidate()
            var
                SizeRunsTotal_LT: Record "Size Runs Total";
                SizesAssigned_LT: Record "Sizes Assigned";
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
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run (internal)"));
        }
        field(40; "Vendor Item Category Code"; Code[35])
        {
            Caption = 'Vendor Item Category Code';
        }
        field(41; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(42; "Item Category Description"; Text[80])
        {
            CalcFormula = Lookup ("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Description';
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
            TableRelation = "EDI Partner";
        }
        field(320; "Vendor Name"; Text[50])
        {
            CalcFormula = Lookup (Vendor.Name WHERE("No." = FIELD("Vendor No. internal")));
            Caption = 'Vendor Name';
            Description = '30->50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(321; "Creation Date"; Date)
        {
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

