/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079294 "Production BOM Line Ext" extends "Production BOM Line"
{
    // BEDAV SF 19.03.15 Validate No. Prüfung ob Farb-/Größenmatrix angelegt ist
    // BEDAV LT 24.03.15 Field 5138681..5138682
    // BEDAV USC 22.07.15 Description 3: Text30 => Text65
    //                    Description 2: Text30 => Text50
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna MTH 25.07.18 KBS Feld 5407830 "Will Be Provided"
    // beterna CLI 09.12.2018 - Feld 5138676 Product Group Code im Zuge Upgrade auf BC130 gelöscht, Code angepasst
    // beterna CLI 08.07.2019 - Test Toolkit: Prüfung FN-Setup für Test

    fields
    {
        field(5138661; "Model No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            Description = 'FN PDM';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if Item_LT.Get("Model No.") then
                    "Model No. 2" := Item_LT."No. 2"
                else
                    "Model No. 2" := '';
            end;
        }
        field(5138662; "Model Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Variant';
            Description = 'FN PDM';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Model No."));
        }
        field(5138663; "Model Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Colour';
            Description = 'FN PDM, BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Model No."));
        }
        field(5138664; "Model Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Size Run';
            Description = 'FN PDM';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Model No."));
        }
        field(5138665; "Model Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Size';
            Description = 'FN PDM';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Model Size Run"));
        }
        field(5138666; "Ingredient Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Colour';
            Description = 'FN PDM, BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));
        }
        field(5138667; "Ingredient Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size Run';
            Description = 'FN PDM';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));
        }
        field(5138668; "Ingredient Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size';
            Description = 'FN PDM';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Ingredient Size Run"));
        }
        field(5138669; "Base BOM"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Base BOM';
            Description = 'FN PDM';
        }
        field(5138670; "Prod. BOM Line No. Base"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Prod. BOM Line No. Base';
            Description = 'FN PDM';
        }
        field(5138671; Dispose; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispose';
            Description = 'FN PDM';
        }
        field(5138672; "Calc. Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calc. Price';
            DecimalPlaces = 5 : 5;
            Description = 'FN PDM';

            trigger OnValidate()
            var
                ProductionBOMLineFunctions_LC: Codeunit "Production BOM Line Functions";
            begin
                ProductionBOMLineFunctions_LC.CalculateAmounts_FN(Rec);
            end;
        }
        field(5138673; Amount; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            DecimalPlaces = 5 : 5;
            Description = 'FN PDM';
        }
        field(5138674; Factor; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Factor';
            DecimalPlaces = 3 : 3;
            Description = 'FN PDM';
            InitValue = 1;
        }
        field(5138675; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN PDM, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category" WHERE(Ingredient = CONST(true));
        }
        field(5138677; "Ingredient Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Vendor No.';
            Description = 'FN PDM';
            Editable = false;
            TableRelation = Vendor;
        }
        field(5138678; "Ingredient Vendor Item No."; Text[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Vendor Item No.';
            Description = 'FN PDM';
            Editable = false;
        }
        field(5138679; "Description 3"; Text[65])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 3';
            Description = 'FN PDM BEDAV USC 22.07.15 Text30 => Text65';
        }
        field(5138680; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
            Description = 'FN PDM BEDAV USC 22.07.15 Text30 => Text50';
        }
        field(5138681; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = ' No. 2';
            Description = 'FN PDM';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                case Type of
                    Type::Item:
                        begin
                            if "No." <> '' then
                                Item_LT.Get("No.");
                            if Page.RunModal(Page::"Ingredient List", Item_LT) = Action::LookupOK then
                                Validate("No. 2", Item_LT."No. 2");
                        end;
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No.2 not unique.';
            begin
                case Type of
                    Type::Item:
                        if "No. 2" <> '' then begin
                            Item_LT.Reset();
                            Item_LT.SetCurrentKey("No. 2");
                            Item_LT.SetRange("No. 2", "No. 2");
                            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                                Validate("No.", Item_LT."No.")
                            else
                                Error(NoIsNotUniqueErr);
                        end;
                end;
            end;
        }
        field(5138682; "Model No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No. 2';
            Description = 'FN PDM';
            TableRelation = Item;

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                case Type of
                    Type::Item:
                        begin
                            if "Model No." <> '' then
                                Item_LT.Get("Model No.");
                            if Page.RunModal(Page::"Model List", Item_LT) = Action::LookupOK then
                                Validate("Model No. 2", Item_LT."No. 2");
                        end;
                end;
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No.2 not unique.';
            begin
                case Type of
                    Type::Item:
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
            end;
        }
        field(5407830; "Will Be Provided"; Boolean)
        {

            Caption = 'Will Be Provided';
            DataClassification = CustomerContent;
            Description = 'FN KBS - beterna MTH 25.07.18';

            trigger OnValidate()
            var
                ProductionBOMLine_LT: Record "Production BOM Line";
            begin
                // beterna MTH 25.07.18...
                TestField(Type, Type::Item);

                if "Base BOM" then begin
                    ProductionBOMLine_LT.Reset();
                    ProductionBOMLine_LT.SetRange("Production BOM No.", "Production BOM No.");
                    ProductionBOMLine_LT.SetRange("Version Code", "Version Code");
                    ProductionBOMLine_LT.SetRange("Prod. BOM Line No. Base", "Line No.");
                    ProductionBOMLine_LT.SetRange("Base BOM", false);
                    if not ProductionBOMLine_LT.IsEmpty() then
                        ProductionBOMLine_LT.ModifyAll("Will Be Provided", "Will Be Provided");
                end;
                // ...beterna MTH 25.07.18
            end;
        }
    }
}
