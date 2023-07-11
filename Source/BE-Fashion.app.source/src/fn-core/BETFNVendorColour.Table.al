/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079214 "BET FN Vendor Colour"
{
    // Fashion [edi]
    // 
    // BEDAV USC 14.10.15 Redesign im Rahmen des Umbaus des Farbdatenmodells
    // BEDAV USC 07.01.16 Nacharbeiten Farbdatenmodell
    // BEDAV CZ 11.02.16 Für automatische Anlage der Kreditorenfarbcodes aus IN PRICAT, wenn Farbcodes nicht aus PRICAT übernommen werden sollen
    // beterna DAN 09.11.17 Neues Felder 8,9 (Editierbare Statistikfarbe) zur Verwendung bei Kreditorfarbe = interne Farbe + Validate-Anpassungen
    // beterna USC 14.06.18 TabelRelation auf Feld "Entry No." entfernt, unklar wann und wo diese reinkam (in NAV 2016 nicht vorhanden)

    Caption = 'Vendor Colours';
    DrillDownPageID = "BET FN Vendor Colours";
    LookupPageID = "BET FN Vendor Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(2; "Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Description = 'BEDAV CZ 10 -> 35';

            trigger OnValidate()
            var
                FashionSetup_LT: Record "BET FN Fashion Setup";
                Colour_LT: Record "BET FN Colour";
            begin
                // beterna DAN 09.11.17..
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
                // ..beterna DAN 09.11.17
            end;
        }
        field(3; "Vendor Colour Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            ObsoleteState = Pending;
            ObsoleteReason = '#26370 Pending removal - field will be replaced by new field Vendor Colour Description 2';
            ObsoleteTag = '22.2';
        }
        field(4; "Vendor Colour Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
        }
        field(5; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colour";

            trigger OnValidate()
            var
                Colour_LT: Record "BET FN Colour";
            begin
                // BEDAV USC 07.01.16..
                if "Colour Code" <> xRec."Colour Code" then
                    if Colour_LT.Get("Colour Code") then
                        "Statistic Colour Code" := Colour_LT."Statistic Colour Code"
                    else
                        "Statistic Colour Code" := '';
                // ...BEDAV USC 07.01.16
            end;
        }
        field(7; "Statistic Colour Code"; Code[10])
        {

            CalcFormula = Lookup("BET FN Colour"."Statistic Colour Code" WHERE(Code = FIELD("Colour Code")));
            Caption = 'Statistic Colour Code';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Statistic Colour";
        }
        field(8; "Edit Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            TableRelation = "BET FN Statistic Colour";
        }
        field(9; "Statistic Colour Description"; Text[30])
        {

            CalcFormula = Lookup("BET FN Statistic Colour".Description WHERE(Code = FIELD("Edit Statistic Colour Code")));
            Caption = 'Statistic Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407700; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            Description = 'BEDAV CZ 11.02.16';
        }
        field(5407701; "PRICAT Colour and Description"; Text[70])
        {
            DataClassification = CustomerContent;
            Caption = 'PRICAT Colour and Description';
            Description = 'BEDAV CZ 11.02.16';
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
        FashionSetup_LT: Record "BET FN Fashion Setup";
        VendorColour_LT: Record "BET FN Vendor Colour";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Colour_LT: Record "BET FN Colour";
    begin
        // beterna DAN 09.11.17..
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
        // ..beterna DAN 09.11.17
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

