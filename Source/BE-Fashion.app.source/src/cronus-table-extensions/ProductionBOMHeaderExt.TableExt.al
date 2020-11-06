/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079295 "Production BOM Header Ext" extends "Production BOM Header"
{
    // Fashion Keys:  Is Template
    // BEDAV LT 24.03.15 Field Model No. 2
    // BEDAV USC 22.07.15 Model Description: Text30 => Text50
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell
    // beterna MTH 11.09.18 Einheit muss Basiseinheit des Artikels sein

    // Alte Fashion Keys:
    // key(Key5; "Is Template")
    // {
    //     MaintainSIFTIndex = false;
    // }

    fields
    {
        field(5138661; "Model No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            TableRelation = Item WHERE(Ingredient = CONST(false));

            trigger OnValidate()
            var
                ProdBOMLine_LT: Record "Production BOM Line";
                Item_LT: Record Item;
                LineAlreadyExistsErr: Label 'Lines already exist, delete them before.';
            begin
                ProdBOMLine_LT.Reset();
                ProdBOMLine_LT.SetRange("Production BOM No.", "No.");
                if not ProdBOMLine_LT.IsEmpty() then
                    Error(LineAlreadyExistsErr);

                Item_LT.Get("Model No.");
                Description := Item_LT.Description;
                "Search Name" := Item_LT."Search Description";
                "Unit of Measure Code" := Item_LT."Base Unit of Measure";
                "Creation Date" := WorkDate();
                Season := Item_LT.Season;
                "Vendor No." := Item_LT."Vendor No.";
                "Model No. 2" := Item_LT."No. 2";
            end;
        }
        field(5138662; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(5138663; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season';
            TableRelation = Season;
        }
        field(5138664; "Nos. of Production BOM"; Integer)
        {

            CalcFormula = Count ("Production BOM Header" WHERE("Model No." = FIELD("Model No.")));
            Caption = 'Nos. of Production BOM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138665; "Model Variant Filter"; Code[10])
        {

            Caption = 'Model Variant Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Model No."));
        }
        field(5138666; "Model Size Run Filter"; Code[10])
        {

            Caption = 'Model Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Model No."));
        }
        field(5138667; "Model Size Filter"; Code[10])
        {

            Caption = 'Model Size Filter';
            FieldClass = FlowFilter;
            TableRelation = IF ("Model Size Run Filter" = CONST('')) "Sizes Total".Code
            ELSE
            IF ("Model Size Run Filter" = CONST('')) "Sizes Assigned".Size WHERE("Size Run" = FIELD("Model Size Run Filter"));
        }
        field(5138668; "Model Colour Filter"; Code[35])
        {

            Caption = 'Model Colour Filter';
            Description = 'FN BEDAV USC 20.10.15 Code10 => Code35';
            FieldClass = FlowFilter;
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Model No."));
        }
        field(5138669; "Is Template"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Template';
        }
        field(5138670; "Model Description"; Text[100])
        {

            CalcFormula = Lookup (Item.Description WHERE("No." = FIELD("Model No.")));
            Caption = 'Model Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138671; "Model No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "Model No." <> '' then
                    Item_LT.Get("Model No.");
                if Page.RunModal(Page::"Model List", Item_LT) = Action::LookupOK then
                    Validate("Model No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No.2 not unique.';
            begin
                if "Model No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Model No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Model No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }
}
