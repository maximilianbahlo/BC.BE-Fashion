/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079214 "BET FN Vendor Colour"
{
    // Fashion [edi]
    // 

    Caption = 'Vendor Colours';
    DrillDownPageId = "BET FN Vendor Colours";
    LookupPageId = "BET FN Vendor Colours";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colour" = rid,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Vendor Colour" = r;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(2; "Vendor Colour Code"; Code[35])
        {
            Caption = 'Vendor Colour Code';
            ToolTip = 'Specifies the Vendor Colour Code.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
                FashionSetup_LT: Record "BET FN Fashion Setup";
            begin
                FashionSetup_LT.Get();
                if FashionSetup_LT."Use Vendor Colour as Internal" then
                    if "Vendor Colour Code" <> '' then begin
                        if not Colour_LT.Get("Vendor Colour Code") then begin
                            Colour_LT.Init();
                            Colour_LT.Code := "Vendor Colour Code";
                            Colour_LT.Insert();
                        end;
                        Validate("Colour Code", "Vendor Colour Code");
                    end;
            end;
        }
        field(3; "Vendor Colour Description"; Text[30])
        {
            Caption = 'Vendor Colour Description';
            ObsoleteState = Removed;
            ObsoleteReason = '#26370 Removed - field will be replaced by new field Vendor Colour Description 2';
            ObsoleteTag = '22.2';
            ToolTip = 'Specifies the Vendor Colour Description.';
        }
        field(4; "Vendor Colour Description 2"; Text[50])
        {
            Caption = 'Vendor Colour Description';
            ToolTip = 'Specifies the Vendor Colour Description.';
        }
        field(5; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour Code.';
            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
            begin
                if "Colour Code" <> xRec."Colour Code" then
                    if Colour_LT.Get("Colour Code") then
                        "Statistic Colour Code" := Colour_LT."Statistic Colour Code"
                    else
                        "Statistic Colour Code" := '';
            end;
        }
        field(7; "Statistic Colour Code"; Code[10])
        {

            CalcFormula = lookup("BET FN Colour"."Statistic Colour Code" where(Code = field("Colour Code")));
            Caption = 'Statistic Colour Code';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Statistic Colour Code.';
        }
        field(8; "Edit Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
            ToolTip = 'Specifies the Edit Statistic Colour Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38220 Pending removal - "Statistic Colour Code" is used instead';
            ObsoleteTag = '26.3';
        }
        field(9; "Statistic Colour Description"; Text[30])
        {

            CalcFormula = lookup("BET FN Statistic Colour".Description where(Code = field("Statistic Colour Code")));
            Caption = 'Statistic Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Statistic Colour Description.';
        }
        field(5407700; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
    }

    keys
    {
        key(Key1; "Vendor No.", "Vendor Colour Code")
        {
            Clustered = true;
        }
        key(Key2; "Colour Code")
        {
        }
        key(Key3; "Vendor No.", "Entry No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Vendor Colour Code", "Vendor Colour Description 2")
        {
        }
    }

    trigger OnDelete()
    var
        Colour_LT: Record "BET FN Colour";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        VendorColour_LT: Record "BET FN Vendor Colour";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Use Vendor Colour as Internal" and ("Colour Code" <> '') then begin
            VendorColour_LT.Reset();
            VendorColour_LT.SetCurrentKey("Colour Code");
            VendorColour_LT.SetRange("Colour Code", "Colour Code");
            VendorColour_LT.SetFilter("Vendor No.", '<>%1', "Vendor No.");
            if VendorColour_LT.IsEmpty() then begin
                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetRange("Colour Code", "Colour Code");
                if ColoursAssigned_LT.IsEmpty() then begin
                    Colour_LT.Get("Colour Code");
                    Colour_LT.Delete();
                end;
            end;
        end;
    end;

    trigger OnInsert()
    begin
        TestField("Vendor No.");
        TestField("Vendor Colour Code");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

