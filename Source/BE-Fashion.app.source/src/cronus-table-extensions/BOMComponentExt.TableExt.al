/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407846 "BOM Component Ext" extends "BOM Component"
{
    // Fashion:  Parent Variant Code added to Primary Key
    // Fashion Keys:  Type,No.,Variant Code
    //                Parent Item No.,Parent Colour,Parent Size Run,Parent Size
    // 
    // BEDAV USC 27.07.15 (aus BrandsFashion übernommen)
    //                    - neue Felder 5079230 No. 2, 5079231 Parent Item No. 2
    //                    - neue Funktionen VerifyFashionAttributes_FN, GetItemVariant_FN
    // BEDAV USC 15.10.15 + 27.10.15 Anpassungen an neues Farbdatenmodell

    // alte FN-Keys:
    //     key(Key1; "Parent Item No.", "Parent Variant Code", "Line No.")
    // {
    //     Clustered = true;
    // }
    // key(Key3; Type, "No.", "Variant Code")
    // {
    //     MaintainSIFTIndex = false;
    // }
    // key(Key4; "Parent Item No.", "Parent Colour", "Parent Size Run", "Parent Size")
    // {
    //     MaintainSIFTIndex = false;
    // }

    fields
    {
        field(5079200; "Parent Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Variant Code';
            Description = 'FN';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Parent Item No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Parent Variant Code"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079201; "Parent Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Parent Item No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Parent Colour"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079202; "Parent Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Size Run';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Parent Item No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Parent Size Run"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079203; "Parent Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Parent Size Run"));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Parent Size"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079220; "Comp. Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Comp. Colour"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079221; "Comp. Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size Run';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Comp. Size Run"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079222; "Comp. Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Comp. Size Run"));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("Comp. Size"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079230; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN BEDAV USC 27.07.15';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion BEDAV USC 27.07.15...
                Item_LT.Reset();
                if ("No." <> '') then
                    Item_LT.Get("No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("No. 2", Item_LT."No. 2");
                // ...Fashion BEDAV USC 27.07.15
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion BEDAV USC 27.07.15...
                if "No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079231; "Parent Item No. 2"; Code[20])
        {

            CalcFormula = Lookup (Item."No. 2" WHERE("No." = FIELD("Parent Item No.")));
            Caption = 'Parent Item No. 2';
            Description = 'FN BEDAV USC 27.07.15';
            FieldClass = FlowField;

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                // Fashion BEDAV USC 27.07.15...
                Item_LT.Reset();
                if ("Parent Item No." <> '') then
                    Item_LT.Get("No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Parent Item No. 2", Item_LT."No. 2");
                // ...Fashion BEDAV USC 27.07.15
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ParentItemNoIsNotUniqueErr: Label 'Parent Item No. 2 is not unique.';
            begin
                // Fashion BEDAV USC 27.07.15..
                if "Parent Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Parent Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Parent Item No.", Item_LT."No.")
                    else
                        Error(ParentItemNoIsNotUniqueErr);
                end;
                // ...Fashion BEDAV USC 27.07.15
            end;
        }
    }
}
