/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407845 "BET FN Bin Content Ext" extends "Bin Content"
{
    // Fashion WHS
    // 
    //                                       - FN-Code in COD5079433 ausgelagert
    //                                             - ShowBinContentsForZone_FN
    //                                             - SetInventoryDataOnBinContent_FN
    //                          Zone Code - OnValidate(), Item No. - OnValidate() in COD5407787 ausgelagert
    //                        - "OnBeforeCheckManualChange_FN", "OnValidateItemNoOnAfterValidateUoMCode_FN",
    //                          "OnValidateItemNoOnBeforeValidateVariantCode_FN" angelegt

    fields
    {
        field(5232650; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
            begin
                WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, FieldNo("BET FN Size Run"));
            end;
        }
        field(5232651; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
            begin
                WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, FieldNo("BET FN Size"));
            end;
        }
        field(5232652; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
            begin
                WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(Rec, FieldNo("BET FN Colour"));
            end;
        }
        field(5232653; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5232654; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(5232655; "BET FN Item Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Description';
            ToolTip = 'Specifies the Item Description.';
        }
        field(5232656; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(5232657; "BET FN Zone Description"; Text[100])
        {

            CalcFormula = lookup(Zone.Description where("Location Code" = field("Location Code"),
                                                         Code = field("Zone Code")));
            Caption = 'Zone Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Zone Description.';
        }
        field(5232658; "BET FN Bin Description"; Text[100])
        {

            CalcFormula = lookup(Bin.Description where("Location Code" = field("Location Code"),
                                                        Code = field("Bin Code")));
            Caption = 'Bin Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Bin Description.';
        }
        field(5232659; "BET FN First EAN"; Code[20])
        {

            CalcFormula = lookup("BET FN EAN".Code where("Item No." = field("Item No."),
                                                 "Variant Code" = field("Variant Code")));
            Caption = 'First EAN';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the First EAN.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN First GTIN. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5232660; "BET FN First GTIN"; Code[50])
        {

            CalcFormula = lookup("Item Reference"."Reference No." where(
                                                "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"),
                                                "Item No." = field("Item No."),
                                                 "Variant Code" = field("Variant Code")));
            Caption = 'First GTIN';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the First GTIN.';
        }
        field(5232670; "BET FN Last Physical Invt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Date';
            ToolTip = 'Specifies the Date of the Last Physical Inventory.';
        }
        field(5232671; "BET FN Last Physical Invt User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. User';
            TableRelation = "Warehouse Employee"."User ID";
            ToolTip = 'Specifies the User of the Last Physical Inventory.';
        }
        field(5232672; "BET FN Last Physical Invt Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Phys. Inv. Time';
            ToolTip = 'Specifies the Time of the Last Physical Inventory.';
        }
        field(5232680; "BET FN Registering Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Registering Date';
            ToolTip = 'Specifies the Registering Date.';
        }
    }

    fieldgroups
    {
        addlast(DropDown; "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Colour Description", "BET FN First GTIN", Quantity)
        {

        }
    }
}
