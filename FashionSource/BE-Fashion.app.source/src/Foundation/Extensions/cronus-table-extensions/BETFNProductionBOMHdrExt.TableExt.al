/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079295 "BET FN Production BOM Hdr Ext" extends "Production BOM Header"
{

    fields
    {
        field(5138661; "BET FN Model No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
            TableRelation = Item where("BET FN Ingredient" = const(false));
            ToolTip = 'Specifies the value of the Style field';
            trigger OnValidate()
            var
                Item_LT: Record Item;
                ProdBOMLine_LT: Record "Production BOM Line";
                LineAlreadyExistsErr: Label 'Lines already exist, delete them before.';
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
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
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                
            end;
        }
        field(5138662; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(5138663; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(5138664; "BET FN Nos Of Prod BOM"; Integer)
        {

            CalcFormula = count("Production BOM Header" where("BET FN Model No" = field("BET FN Model No")));
            Caption = 'Nos. of Production BOM';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Nos. of Production BOM field.';
        }
        field(5138665; "BET FN Model Variant Filter"; Code[10])
        {

            Caption = 'Model Variant Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Variant".Code where("Item No." = field("BET FN Model No"));
        }
        field(5138666; "BET FN Model Size Run Filter"; Code[10])
        {

            Caption = 'Model Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("BET FN Model No"));
        }
        field(5138667; "BET FN Model Size Filter"; Code[10])
        {

            Caption = 'Model Size Filter';
            FieldClass = FlowFilter;
            TableRelation = if ("BET FN Model Size Run Filter" = const('')) "BET FN Sizes Total".Code
            else
            if ("BET FN Model Size Run Filter" = const('')) "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Model Size Run Filter"));
        }
        field(5138668; "BET FN Model Colour Filter"; Code[35])
        {

            Caption = 'Model Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("BET FN Model No"));
        }
        field(5138669; "BET FN Is Template"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Template';
        }
        field(5138670; "BET FN Model Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("BET FN Model No")));
            Caption = 'Model Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138671; "BET FN Model No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No. 2';
            ToolTip = 'Specifies the Model No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "BET FN Model No" <> '' then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Item_LT.Get("BET FN Model No");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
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
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("BET FN Model No", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
    }

    keys
    {
        key("BET FN Key1"; "BET FN Is Template")
        {
            MaintainSiftIndex = false;
        }
    }
}
