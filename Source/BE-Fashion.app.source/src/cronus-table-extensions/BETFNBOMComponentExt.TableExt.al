/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407846 "BET FN BOM Component Ext" extends "BOM Component"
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
        field(5079200; "BET FN Parent Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Variant Code';
            Description = 'FN';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Parent Item No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Variant Code"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079201; "BET FN Parent Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Parent Item No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Colour"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079202; "BET FN Parent Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Size Run';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Parent Item No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Size Run"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079203; "BET FN Parent Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Parent Size Run"));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Size"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079220; "BET FN Component Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Colour';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Component Colour"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079221; "BET FN Component Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size Run';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Component Size Run"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079222; "BET FN Component Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Component Size Run"));

            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Component Size"));  // Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079230; "BET FN No 2"; Code[20])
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
                    Validate("BET FN No 2", Item_LT."No. 2");
                // ...Fashion BEDAV USC 27.07.15
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                // Fashion BEDAV USC 27.07.15...
                if "BET FN No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
                // ...Fashion BEDAV USC 27.07.15
            end;
        }
        field(5079231; "BET FN Parent Item No 2"; Code[20])
        {

            CalcFormula = Lookup(Item."No. 2" WHERE("No." = FIELD("Parent Item No.")));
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
                    Validate("BET FN Parent Item No 2", Item_LT."No. 2");
                // ...Fashion BEDAV USC 27.07.15
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ParentItemNoIsNotUniqueErr: Label 'Parent Item No. 2 is not unique.';
            begin
                // Fashion BEDAV USC 27.07.15..
                if "BET FN Parent Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Parent Item No 2");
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
