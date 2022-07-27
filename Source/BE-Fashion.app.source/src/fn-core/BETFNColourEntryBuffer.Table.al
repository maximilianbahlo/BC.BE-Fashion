/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079329 "BET FN Colour Entry Buffer"
{
    // Fashion EKM
    // 
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV THK 30.12.15 - Felder 23..25 hinzugefügt
    // BEDAV CLI 08.03.16 - Felder 505, 506 hinzugefügt
    // beterna DAN 02.06.17 - Feld 54 verschoben auf 5138670 (auf gleiches Feld wie in Tabelle Colours Assigned)
    // beterna KWE 25.04.19 - Code-Isolierung: .NET Codeunit entfernt und durch ColorFunctions_GC ersetzt

    Caption = 'Colours Assigned';
    DataCaptionFields = "Item No.", "Colour Code";
    DrillDownPageID = "BET FN Assigned Colours";
    LookupPageID = "BET FN Statistic Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'ValidateTableRelation=No; BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                Vendor_LT: Record Vendor;
                VendorColours_LT: Record "BET FN Vendor Colour";
                VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
                Item_LT: Record Item;
                FashionSetup_LT: Record "BET FN Fashion Setup";
                Colour_LT: Record "BET FN Colour";
                StatisticColour_LT: Record "BET FN Statistic Colour";
            begin
                // BEDAV USC 15.10.15
                Item_LT.Get("Item No.");
                FashionSetup_LT.Get();
                if ColoursAssigned_LT.Get("Item No.", "Colour Code") then begin
                    "Colour Description" := ColoursAssigned_LT."Colour Description";
                    "Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";
                    "RGB Value (Red)" := ColoursAssigned_LT."RGB Value (Red)";
                    "RGB Value (Green)" := ColoursAssigned_LT."RGB Value (Green)";
                    "RGB Value (Blue)" := ColoursAssigned_LT."RGB Value (Blue)";
                    "RGB Value" := ColoursAssigned_LT."RGB Value";

                    // beterna DAN 20.11.17 Kreditorfarben
                    VendorColoursAssigned_LT.Reset();
                    VendorColoursAssigned_LT.SetRange("Item No.", ColoursAssigned_LT."Item No.");
                    VendorColoursAssigned_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
                    VendorColoursAssigned_LT.SetRange("Vendor No.", Item_LT."Vendor No.");
                    if VendorColoursAssigned_LT.FindFirst() then begin
                        "Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                        "Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                    end;
                    // ..beterna DAN 20.11.17
                end else begin
                    // beterna DAN 20.11.17 Kreditorfarben
                    if Vendor_LT.Get(Item_LT."Vendor No.") and Vendor_LT."BET FN Use Vendor Colours" and FashionSetup_LT."Use Vendor Colour as Internal" then begin
                        VendorColours_LT.Get(Item_LT."Vendor No.", "Colour Code");
                        case FashionSetup_LT."Source for Colour Description" of
                            FashionSetup_LT."Source for Colour Description"::"Internal Colour":
                                if Colour_LT.Get("Colour Code") then
                                    "Colour Description" := Colour_LT.Description;
                            FashionSetup_LT."Source for Colour Description"::"Vendor Colour":
                                "Colour Description" := VendorColours_LT."Vendor Colour Description";
                            FashionSetup_LT."Source for Colour Description"::"Statistic Colour":
                                if StatisticColour_LT.Get(VendorColours_LT."Edit Statistic Colour Code") then
                                    "Colour Description" := StatisticColour_LT.Description;
                        end;
                        "Statistic Colour Code" := VendorColours_LT."Edit Statistic Colour Code";
                        "Vendor Colour Code" := VendorColours_LT."Vendor Colour Code";
                        "Vendor Colour Description" := VendorColours_LT."Vendor Colour Description";
                        if StatisticColour_LT.Get(VendorColours_LT."Edit Statistic Colour Code") then begin
                            "RGB Value (Red)" := StatisticColour_LT."RGB Value (Red)";
                            "RGB Value (Green)" := StatisticColour_LT."RGB Value (Green)";
                            Validate("RGB Value (Blue)", StatisticColour_LT."RGB Value (Blue)");
                            //"RGB Value" := StatisticColour_LT."RGB Value";
                        end;
                    end else begin
                        // ..beterna DAN 20.11.17
                        Colour_LT.Get("Colour Code");
                        "Colour Description" := Colour_LT.Description;
                        "Statistic Colour Code" := Colour_LT."Statistic Colour Code";
                        "RGB Value (Red)" := Colour_LT."RGB Value (Red)";
                        "RGB Value (Green)" := Colour_LT."RGB Value (Green)";
                        "RGB Value (Blue)" := Colour_LT."RGB Value (Blue)";
                        "RGB Value" := Colour_LT."RGB Value";
                    end;     // beterna DAN 20.11.17
                end;
            end;
        }
        field(4; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 15.10.15 Text30 => Text50';
            Editable = true;
        }
        field(5; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'BEDAV USC 15.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(23; "Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Description = 'BEDAV THK 30.12.15';
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" WHERE("Vendor No." = FIELD("Vendor No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(24; "Vendor Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            Description = 'BEDAV THK 30.12.15';
        }
        field(25; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            Description = 'BEDAV THK 30.12.15';
            TableRelation = Vendor;
        }
        field(31; "Nos. Seasons"; Integer)
        {

            CalcFormula = Count("BET FN Season Colour" WHERE("Item No." = FIELD("Item No."),
                                                       "Colour Code" = FIELD("Colour Code")));
            Caption = 'Season Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Last Season"; Code[10])
        {

            CalcFormula = Max("BET FN Season Colour"."Season Code" WHERE("Item No." = FIELD("Item No."),
                                                                   "Colour Code" = FIELD("Colour Code")));
            Caption = 'Last Season';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Restocking by"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Restocking by';
            OptionCaption = ' ,Keep on Stock Quantities,Sales';
            OptionMembers = " ","Keep on Stock Quantities",Sales;
        }
        field(34; NOS; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS';
        }
        field(50; Picture; Media)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            Description = 'PDM';
        }
        field(51; "RGB Value (Red)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Red)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
            end;
        }
        field(52; "RGB Value (Green)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Green)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
            end;
        }
        field(53; "RGB Value (Blue)"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value (Blue)';
            Description = 'PDM';

            trigger OnValidate()
            begin
                Validate("RGB Value", ColorFunctions_GC.RgbToNavColorValue("RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)"));
            end;
        }
        field(100; "Item No. (old)"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. (old)';
        }
        field(101; Discountable; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Discountable';
            Description = 'Fashion EKM';
            InitValue = true;
        }
        field(103; "Block Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'Fashion EKM';
            MinValue = 0;
        }
        field(5138670; "RGB Value"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'RGB Value';
            Description = 'PDM';

            trigger OnValidate()
            begin
                if CurrFieldNo = FieldNo("RGB Value") then
                    ColorFunctions_GC.RgbFromNavColorValue("RGB Value", "RGB Value (Red)", "RGB Value (Green)", "RGB Value (Blue)");
            end;
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Code")
        {
            Clustered = true;
        }
        key(Key2; "Item No. (old)")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Item No.", "Colour Code", "Colour Description", "Statistic Colour Code")
        {
        }
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        ColorFunctions_GC: Codeunit "BET FN Colour Functions FN";
}

