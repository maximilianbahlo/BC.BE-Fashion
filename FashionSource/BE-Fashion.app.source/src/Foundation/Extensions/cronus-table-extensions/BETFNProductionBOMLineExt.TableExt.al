/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079294 "BET FN Production BOM Line Ext" extends "Production BOM Line"
{
    //                    Description 2: Text30 => Text50

    fields
    {
        #region FN PDM
        field(5138661; "BET FN Model No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            TableRelation = Item;
            ToolTip = 'Specifies the value of the Model No. field.';
            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                if Item_LT.Get("BET FN Model No") then
                    "BET FN Model No 2" := Item_LT."No. 2"
                else
                    "BET FN Model No 2" := '';
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
        }
        field(5138662; "BET FN Model Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Variant';
            TableRelation = "Item Variant".Code where("Item No." = field("BET FN Model No"));
            ToolTip = 'Specifies the value of the Model Variant field.';
        }
        field(5138663; "BET FN Model Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("BET FN Model No"));
            ToolTip = 'Specifies the value of the Model Colour field.';
        }
        field(5138664; "BET FN Model Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("BET FN Model No"));
            ToolTip = 'Specifies the value of the Model Size Run field.';
        }
        field(5138665; "BET FN Model Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Model Size Run"));
            ToolTip = 'Specifies the value of the Model Size field.';
        }
        field(5138666; "BET FN Ingredient Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."));
            ToolTip = 'Specifies the value of the Ingredient Colour field.';
        }
        field(5138667; "BET FN Ingredient Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."));
            ToolTip = 'Specifies the value of the Ingredient Size Run field.';
        }
        field(5138668; "BET FN Ingredient Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Ingredient Size Run"));
            ToolTip = 'Specifies the value of the Ingredient Size field.';
        }
        field(5138669; "BET FN Base BOM"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Base BOM';
        }
        field(5138670; "BET FN Prod BOM Ln No Base"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Prod. BOM Line No. Base';
            ToolTip = 'Specifies the value of the Prod. BOM Line No. Base field.';
        }
        field(5138671; "BET FN Dispose"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Dispose';
        }
        field(5138672; "BET FN Calculate Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Calc. Price';
            DecimalPlaces = 5 : 5;

            trigger OnValidate()
            var
                ProductionBOMLineFunctions_LC: Codeunit "BET FN Production BOM Ln Funcs";
            begin
                ProductionBOMLineFunctions_LC.CalculateAmounts_FN(Rec);
            end;
        }
        field(5138673; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Amount';
            DecimalPlaces = 5 : 5;
        }
        field(5138674; "BET FN Factor"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Factor';
            DecimalPlaces = 3 : 3;
            InitValue = 1;
        }
        field(5138675; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category" where("BET FN Ingredient" = const(true));
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(5138677; "BET FN Ingredient Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Vendor No.';
            Editable = false;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Ingredient Vendor No.';
        }
        field(5138678; "BET FN Ingredient Vend Item No"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Vendor Item No.';
            Editable = false;
            ToolTip = 'Specifies the Ingredient Vendor Item No.';
        }
        field(5138679; "BET FN Description 3"; Text[65])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 3';
        }
        field(5138680; "BET FN Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(5138681; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = ' No. 2';
            ToolTip = 'Specifies the No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                case Type of
                    Type::Item:
                        begin
                            if "No." <> '' then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                                Item_LT.Get("No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                            if Page.RunModal(Page::"BET FN Ingredient List", Item_LT) = Action::LookupOK then
                                Validate("BET FN No 2", Item_LT."No. 2");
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
                        if "BET FN No 2" <> '' then begin
                            Item_LT.Reset();
                            Item_LT.SetCurrentKey("No. 2");
                            Item_LT.SetRange("No. 2", "BET FN No 2");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                                Validate("No.", Item_LT."No.")
                            else
                                Error(NoIsNotUniqueErr);
                        end;
                end;
            end;
        }
        field(5138682; "BET FN Model No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No. 2';
            TableRelation = Item;
            ToolTip = 'Specifies the value of the Model No. 2 field.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                case Type of
                    Type::Item:
                        begin
                            if "BET FN Model No" <> '' then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                                Item_LT.Get("BET FN Model No");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                            if Page.RunModal(Page::"BET FN Model List", Item_LT) = Action::LookupOK then
                                Validate("BET FN Model No 2", Item_LT."No. 2");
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
                        if "BET FN Model No 2" <> '' then begin
                            Item_LT.Reset();
                            Item_LT.SetCurrentKey("No. 2");
                            Item_LT.SetRange("No. 2", "BET FN Model No 2");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                                Validate("BET FN Model No", Item_LT."No.")
                            else
                                Error(NoIsNotUniqueErr);
                        end;
                end;
            end;
        }
        #endregion FN PDM
        #region FN KBS
        field(5407830; "BET FN Will Be Provided"; Boolean)
        {

            Caption = 'Will Be Provided';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Will Be Provided.';
            trigger OnValidate()
            var
                ProductionBOMLine_LT: Record "Production BOM Line";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
                TestField(Type, Type::Item);

                if "BET FN Base BOM" then begin
                    ProductionBOMLine_LT.Reset();
                    ProductionBOMLine_LT.SetRange("Production BOM No.", "Production BOM No.");
                    ProductionBOMLine_LT.SetRange("Version Code", "Version Code");
                    ProductionBOMLine_LT.SetRange("BET FN Prod BOM Ln No Base", "Line No.");
                    ProductionBOMLine_LT.SetRange("BET FN Base BOM", false);
                    if not ProductionBOMLine_LT.IsEmpty() then
                        ProductionBOMLine_LT.ModifyAll("BET FN Will Be Provided", "BET FN Will Be Provided");
                end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                
            end;
        }
        #endregion FN KBS
    }
}
