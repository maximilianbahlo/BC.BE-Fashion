/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079295 "BET FN Production BOM Hdr Ext" extends "Production BOM Header"
{

    // BEDAV LT 24.03.15 Field Model No. 2
    // BEDAV USC 22.07.15 Model Description: Text30 => Text50
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell
    // beterna MTH 11.09.18 Einheit muss Basiseinheit des Artikels sein

    fields
    {
        field(5138661; "BET FN Model No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            TableRelation = Item WHERE("BET FN Ingredient" = CONST(false));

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

                Item_LT.Get("BET FN Model No");
                Description := Item_LT.Description;
                "Search Name" := Item_LT."Search Description";
                "Unit of Measure Code" := Item_LT."Base Unit of Measure";
                "Creation Date" := WorkDate();
                "BET FN Season" := Item_LT."BET FN Season";
                "BET FN Vendor No" := Item_LT."Vendor No.";
                "BET FN Model No 2" := Item_LT."No. 2";
            end;
        }
        field(5138662; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(5138663; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5138664; "BET FN Nos Of Prod BOM"; Integer)
        {

            CalcFormula = Count("Production BOM Header" WHERE("BET FN Model No" = FIELD("BET FN Model No")));
            Caption = 'Nos. of Production BOM';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138665; "BET FN Model Variant Filter"; Code[10])
        {

            Caption = 'Model Variant Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("BET FN Model No"));
        }
        field(5138666; "BET FN Model Size Run Filter"; Code[10])
        {

            Caption = 'Model Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("BET FN Model No"));
        }
        field(5138667; "BET FN Model Size Filter"; Code[10])
        {

            Caption = 'Model Size Filter';
            FieldClass = FlowFilter;
            TableRelation = if ("BET FN Model Size Run Filter" = CONST('')) "BET FN Sizes Total".Code
            else
            if ("BET FN Model Size Run Filter" = CONST('')) "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Model Size Run Filter"));
        }
        field(5138668; "BET FN Model Colour Filter"; Code[35])
        {

            Caption = 'Model Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("BET FN Model No"));
        }
        field(5138669; "BET FN Is Template"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Template';
        }
        field(5138670; "BET FN Model Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("BET FN Model No")));
            Caption = 'Model Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138671; "BET FN Model No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "BET FN Model No" <> '' then
                    Item_LT.Get("BET FN Model No");
                if Page.RunModal(Page::"BET FN Model List", Item_LT) = Action::LookupOK then
                    Validate("BET FN Model No 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No.2 not unique.';
            begin
                if "BET FN Model No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Model No 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("BET FN Model No", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }

    keys
    {
        // Fashion Keys:  Is Template
        //
        // Alte Fashion Keys:
        // key(Key5; "Is Template")
        // {
        //     MaintainSIFTIndex = false;
        // }
        key(Key1; "BET FN Is Template")
        {
            MaintainSIFTIndex = false;
        }
    }
}
