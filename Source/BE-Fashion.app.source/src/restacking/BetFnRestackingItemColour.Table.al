/// <summary>
/// [restacking]
/// </summary>
table 5594112 "BET FN Restacking Item Colour"
{
    Caption = 'Restacking Item Colour';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "BET FN Restacking Header";
            ValidateTableRelation = false;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                    "Vendor No." := Item_LT."Vendor No.";
                end else begin
                    "Item No. 2" := '';
                    "Vendor No." := '';
                end;
            end;
        }
        field(3; Colour; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(10; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoNotUnique_Err: Label 'No. 2 is not unique!';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoNotUnique_Err);
                end;
            end;
        }
        field(11; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Colour Description"; Text[100])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
            ValidateTableRelation = true;
        }
        field(14; Season; Code[10])
        {
            CalcFormula = lookup("BET FN Season Colour"."Season Code" where("Item No." = field("Item No."),
                                                                      "Colour Code" = field(Colour)));
            Caption = 'Season';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Keep in Stock Qty. existing"; Boolean)
        {
            CalcFormula = exist("BET FN Keep In Stock Qties" where("Item No." = field("Item No."),
                                                                  Colour = field(Colour)));
            Caption = 'Keep in Stock Qty. existing';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "Keep in Stock Qty."; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Keep In Stock Qties"."Keep in Stock Quantity" where("Item No." = field("Item No."),
                                                                                         Colour = field(Colour)));
            Caption = 'Keep in Stock Qty.';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", Colour)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        RestackingColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
    begin
        if ("Item No." <> '') and (Colour <> '') then begin
            RestackingColourToLocation_LT.SetCurrentKey("Item No.", Colour);
            RestackingColourToLocation_LT.SetRange("Document No.", "Document No.");
            RestackingColourToLocation_LT.SetRange("Item No.", "Item No.");
            RestackingColourToLocation_LT.SetRange(Colour, Colour);
            if not RestackingColourToLocation_LT.IsEmpty() then
                RestackingColourToLocation_LT.DeleteAll();
        end;
    end;

    trigger OnInsert()
    var
        RestToLoc_LT: Record "BET FN Restacking To-Loc.";
        RestItemColour_LT: Record "BET FN Restacking Item Colour";
        RestackingHeader_LT: Record "BET FN Restacking Header";
        RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
    begin
        TestField("Document No.");
        TestField("Item No.");
        TestField(Colour);
        RestItemColour_LT := Rec;
        RestItemColour_LT.SetRecFilter();
        RestToLoc_LT.SetRange("Document No.", "Document No.");
        RestackingMgt_LC.UpdateColourToLocation(RestToLoc_LT, RestItemColour_LT, true, false);

        RestackingHeader_LT.Get("Document No.");
        if RestackingHeader_LT.Status = RestackingHeader_LT.Status::Open then
            if RestackingMgt_LC.SetStatus(RestackingHeader_LT) then
                RestackingHeader_LT.Modify();
    end;

    procedure CheckStatus(RestackingItemColour_PT: Record "BET FN Restacking Item Colour")
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
    begin
        RestackingHeader_LT.Get(RestackingItemColour_PT."Document No.");
        if not (RestackingHeader_LT.Status in [RestackingHeader_LT.Status::Open, RestackingHeader_LT.Status::Prepared])
        then
            Error(StatusNotOpenOrPrepared_Err);
    end;

    procedure SetStatusPrepared(RestackingItemColour_PT: Record "BET FN Restacking Item Colour")
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
    begin
        RestackingHeader_LT.Get(RestackingItemColour_PT."Document No.");
        if RestackingHeader_LT.Status = RestackingHeader_LT.Status::Open then begin
            RestackingHeader_LT.Validate(Status, RestackingHeader_LT.Status::Prepared);
            RestackingHeader_LT.Modify();
        end;
    end;
}

