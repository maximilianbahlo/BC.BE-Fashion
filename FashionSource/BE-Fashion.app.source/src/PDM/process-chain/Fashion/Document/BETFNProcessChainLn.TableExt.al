tableextension 5079223 "BET FN Process Chain Ln" extends "Process Chain Ln"
{
    fields
    {
        modify("Quantity Type")
        {
            trigger OnAfterValidate()
            var
                ProcessChainQtyType: Enum "Process Chain Qty Type";
            begin
                case "Quantity Type" of
                    ProcessChainQtyType::"One Variant per Colour":
                        begin
                            "Variant Code" := '';
                            "BET FN Size Run Selection" := '';
                            "BET FN Size Selection" := '';
                        end;
                end;
            end;
        }

        field(5079200; "BET FN Sample Type"; Code[10])
        {
            Caption = 'Sample Type';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            TableRelation = if ("Receiver Type" = const("Vendor Purchase Order")) "BET FN Sample Type" where("Sample Order Type" = const(Purchase))
            else
            if ("Receiver Type" = const("Customer Sales Order")) "BET FN Sample Type" where("Sample Order Type" = const(Sale));
            ToolTip = 'Specifies the Sample Type.';
            trigger OnValidate()
            begin
                if ("BET FN Sample Type" <> '') and (Quantity = 0) then
                    Validate(Quantity, 1);
            end;
        }
        field(5079201; "BET FN Colour"; Code[35])
        {
            Caption = 'Colour';
            AllowInCustomizations = AsReadOnly;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Colour" where("Item No." = field("Item No."), Code = field("Variant Code")));
            Editable = false;
            ToolTip = 'Specifies the Colour from the Item Variant.';
        }
        field(5079202; "BET FN Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            AllowInCustomizations = AsReadOnly;
            FieldClass = FlowField;
            CalcFormula = lookup("BET FN Colour".Description where(Code = field("BET FN Colour")));
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079203; "BET FN Size Run"; Code[10])
        {
            Caption = 'Size Run';
            AllowInCustomizations = AsReadOnly;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size Run" where("Item No." = field("Item No."), Code = field("Variant Code")));
            Editable = false;
            ToolTip = 'Specifies the Size Run from the Item Variant.';
        }
        field(5079204; "BET FN Size"; Code[10])
        {
            Caption = 'Size';
            AllowInCustomizations = AsReadOnly;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Variant"."BET FN Size" where("Item No." = field("Item No."), Code = field("Variant Code")));
            Editable = false;
            ToolTip = 'Specifies the Size from the Item Variant.';
        }
        field(5079205; "BET FN Size Run Selection"; Code[10])
        {
            Caption = 'Size Run Selection';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run when Quantity Type is One Variant per Colour.';

            trigger OnValidate()
            begin
                TestField("Item No.");
                "BET FN Size Selection" := '';
            end;
        }
        field(5079206; "BET FN Size Selection"; Code[10])
        {
            Caption = 'Size Selection';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run Selection"));
            ToolTip = 'Specifies the Size when Quantity Type is One Variant per Colour. Only this size will be included for each colour.';

            trigger OnValidate()
            begin
                TestField("Item No.");
                TestField("BET FN Size Run Selection");
            end;
        }
    }


}
