/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407574 "BET FN Item Properties Chk Buf"
{
    // [be-commerce]

    Caption = 'Item Properties Check Buffer';

    fields
    {
        field(1; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(50; "No. of Colours"; Integer)
        {

            CalcFormula = Count("BET FN WS Item Selection" WHERE("Webshop Channel Code" = FIELD("Webshop Channel Code"),
                                                                "Source Type" = CONST(5079216),
                                                                "Source Code 1" = FIELD("Item No.")));
            Caption = 'No. of Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "No. of Variants"; Integer)
        {

            CalcFormula = Count("BET FN WS Item Selection" WHERE("Webshop Channel Code" = FIELD("Webshop Channel Code"),
                                                                "Source Type" = CONST(5401),
                                                                "Source Code 1" = FIELD("Item No.")));
            Caption = 'No. of Variants';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "No. of Meta Titles"; Integer)
        {

            CalcFormula = Count("BET FN Table Translation" WHERE("Table ID" = CONST(27),
                                                           Code = FIELD("Webshop Channel Code"),
                                                           "Code 2" = FIELD("Item No."),
                                                           "Line Type" = CONST("Meta Title")));
            Caption = 'No. of Meta Titles';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "No. of Short Descriptions"; Integer)
        {

            CalcFormula = Count("BET FN Table Translation" WHERE("Table ID" = CONST(27),
                                                           Code = FIELD("Webshop Channel Code"),
                                                           "Code 2" = FIELD("Item No."),
                                                           "Line Type" = CONST("Short Description")));
            Caption = 'No. of Short Descriptions';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "No. of Long Descriptions"; Integer)
        {

            CalcFormula = Count("BET FN Table Translation" WHERE("Table ID" = CONST(27),
                                                           Code = FIELD("Webshop Channel Code"),
                                                           "Code 2" = FIELD("Item No."),
                                                           "Line Type" = CONST("Long Description")));
            Caption = 'No. of Long Descriptions';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "No. of Webshop Categories"; Integer)
        {

            CalcFormula = Count("BET FN WS Category Assigned" WHERE("Item No." = FIELD("Item No."),
                                                                   "Webshop Channel Code" = FIELD("Webshop Channel Code")));
            Caption = 'No. of Webshop Categories';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "No. of Free Text Attributes"; Integer)
        {

            CalcFormula = Count("BET FN Free Text Attr Assgd" WHERE("Item No." = FIELD("Item No."),
                                                                      "Webshop Channel Code" = FIELD("Webshop Channel Code")));
            Caption = 'No. of Free Text Attributes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "No. of Dynamic Attributes"; Integer)
        {

            CalcFormula = Count("BET FN Dynamic Attribute Assgd" WHERE("Item No." = FIELD("Item No."),
                                                                    "Webshop Channel Code" = FIELD("Webshop Channel Code")));
            Caption = 'No. of Dynamic Attributes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "No. of Item Cross Sellings"; Integer)
        {

            CalcFormula = Count("BET FN Cross Selling Item" WHERE("Item No." = FIELD("Item No."),
                                                            "Webshop Channel Code" = FIELD("Webshop Channel Code")));
            Caption = 'No. of Item Cross Sellings';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "No. of Item Prices"; Integer)
        {

            CalcFormula = Count("BET FN WS Daily Sales Price" WHERE("Webshop Channel Code" = FIELD("Webshop Channel Code"),
                                                                   "Item No." = FIELD("Item No.")));
            Caption = 'No. of Item Prices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(108; "No. of Attachments"; Integer)
        {

            CalcFormula = Count("BET FN Fashion Document" WHERE("Source Table" = CONST(5079216),
                                                          "Source Field 1" = FIELD("Item No.")));
            Caption = 'No. of Attachments';
            Editable = false;
            FieldClass = FlowField;
        }
        field(109; "No. of Released Item Variants"; Integer)
        {

            CalcFormula = Count("BET FN WS Item Selection" WHERE("Webshop Channel Code" = FIELD("Webshop Channel Code"),
                                                                "Source Type" = CONST(5401),
                                                                "Source Code 1" = FIELD("Item No."),
                                                                Released = CONST(true)));
            Caption = 'No. of Released Item Variants';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "No. of Webshop Variants"; Integer)
        {

            CalcFormula = Count("BET FN WS Item Selection" WHERE("Webshop Channel Code" = FIELD("Webshop Channel Code"),
                                                                "Source Type" = CONST(5401),
                                                                "Source Code 1" = FIELD("Item No."),
                                                                "Webshop Item" = CONST(true)));
            Caption = 'No. of Webshop Variants';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "No. of Errors"; Integer)
        {

            CalcFormula = Count("BET FN Item Event Journal" WHERE("Webshop Channel Code" = FIELD("Webshop Channel Code"),
                                                            "Item No." = FIELD("Item No."),
                                                            Checked = CONST(false),
                                                            Error = CONST(true)));
            Caption = 'No. of Errors';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Webshop Channel Code", "Item No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

