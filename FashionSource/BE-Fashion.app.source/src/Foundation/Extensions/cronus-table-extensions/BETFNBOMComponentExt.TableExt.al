/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407846 "BET FN BOM Component Ext" extends "BOM Component"
{
    //                    - neue Felder 5079230 No. 2, 5079231 Parent Item No. 2
    //                    - neue Funktionen VerifyFashionAttributes_FN, GetItemVariant_FN

    fields
    {
        field(5079200; "BET FN Parent Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Parent Item No."));
            ToolTip = 'Specifies the Parent Variant Code.';
            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Variant Code"));
            end;
        }
        field(5079201; "BET FN Parent Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Parent Item No."));
            ToolTip = 'Specifies the Parent Colour.';
            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Colour"));
            end;
        }
        field(5079202; "BET FN Parent Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Parent Item No."));
            ToolTip = 'Specifies the Parent Size Run.';
            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Size Run"));
            end;
        }
        field(5079203; "BET FN Parent Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Parent Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Parent Size Run"));
            ToolTip = 'Specifies the Parent Size.';
            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Parent Size"));
            end;
        }
        field(5079220; "BET FN Component Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Colour';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("No."));
            ToolTip = 'Specifies the Component Colour.';
            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Component Colour"));
            end;
        }
        field(5079221; "BET FN Component Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("No."));
            ToolTip = 'Specifies the Component Size Run.';
            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Component Size Run"));
            end;
        }
        field(5079222; "BET FN Component Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Comp. Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Component Size Run"));
            ToolTip = 'Specifies the Component Size.';
            trigger OnValidate()
            var
                BOMComponentFunctions_LC: Codeunit "BET FN BOM Component Functions";
            begin
                BOMComponentFunctions_LC.VerifyFashionAttributes_FN(Rec, FieldNo("BET FN Component Size"));
            end;
        }
        field(5079230; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if ("No." <> '') then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Item_LT.Get("No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("BET FN No 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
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
        }
        field(5079231; "BET FN Parent Item No 2"; Code[20])
        {

            CalcFormula = lookup(Item."No. 2" where("No." = field("Parent Item No.")));
            Caption = 'Parent Item No. 2';
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Parent Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if ("Parent Item No." <> '') then
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    Item_LT.Get("No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("BET FN Parent Item No 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                ParentItemNoIsNotUniqueErr: Label 'Parent Item No. 2 is not unique.';
            begin
                if "BET FN Parent Item No 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "BET FN Parent Item No 2");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("Parent Item No.", Item_LT."No.")
                    else
                        Error(ParentItemNoIsNotUniqueErr);
                end;
            end;
        }
    }

    keys
    {


        key("BET FN Key3"; Type, "No.", "Variant Code")
        {
        }
        key("BET FN Key4"; "BET FN Parent Variant Code")
        {
        }
        key("BET FN Key5"; "BET FN Parent Colour", "BET FN Parent Size Run", "BET FN Parent Size")
        {
        }
    }

}
